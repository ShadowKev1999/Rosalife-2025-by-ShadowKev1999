/*
 * UCP-Brücke: führt Aufträge aus dem UCP live auf dem Server aus.
 *
 * Das UCP trägt einen Auftrag in `ucp_auftraege` ein (status 'offen'). Dieses Modul holt die
 * Aufträge der Reihe nach ab, führt sie aus und schreibt status ('erledigt' oder 'fehler')
 * und ergebnis zurück. Die Tabellen legt es beim ersten Start selbst an.
 *
 * Einbau in skg.pwn, direkt nach  #include "pending/gamemode.pwn":
 *     #include "core/server/ucp_bruecke.pwn"
 *
 * Neue Aktion: Funktion UCPB_Aktion... schreiben, in UCPB_Ausfuehren eintragen. Jede Aktion
 * muss am Ende genau einmal UCPB_Fertig aufrufen, direkt oder in ihrem MySQL-Callback.
 */

// Diese Datei ist nur ein Teil von skg.pwn und laesst sich nicht einzeln kompilieren.
#if !defined MAX_PLAYER_NAME
	#error ucp_bruecke.pwn nicht einzeln kompilieren, sondern gamemodes/skg.pwn bauen.
#endif
#if !defined sqlHandle || !defined SpielerInfo || !defined COLOR_RED
	#error ucp_bruecke.pwn ist zu frueh eingebunden. Sie gehoert in skg.pwn nur einmal, direkt nach pending/gamemode.pwn.
#endif

#define UCPB_ABFRAGE_MS     2000        // Abstand der Abfragen
#define UCPB_KICK_MAX_ALTER 300         // Sekunden, danach verfällt ein Kick
#define UCPB_MAX_BETRAG     10000000    // Höchstbetrag je Auftrag, positiv wie negativ
#define UCPB_MAX_ZEITSPERRE 43200       // Minuten (30 Tage) ab Rang 3, darunter gilt wie bei /tban 1440
#define UCPB_MAX_WARTEN     15          // so viele Abfragen auf einen gerade ladenden Account warten
#define UCPB_HAENGT_NACH    20          // Sekunden ohne Antwort der Datenbank

enum UCPB_Daten
{
	ubID,
	ubAktion[25],
	ubZiel[MAX_PLAYER_NAME + 1],
	ubWert,
	ubGrund[64],
	ubTeam[MAX_PLAYER_NAME + 1],
	ubTeamRang,
	ubZielDBID,
	ubZielRang,
	ubZielIP[46],
	ubAlter,
	ubGesperrt,
	ubZeitGesperrt
}
static UCPB_Auftrag[UCPB_Daten];
static bool:UCPB_Bereit;
static bool:UCPB_Beschaeftigt;
static UCPB_Seit;       // gettime() beim Beginn des laufenden Schritts
static UCPB_Gewartet;   // Abfragen, die der vorderste Auftrag schon wartet

forward UCPB_OnGelesen();
forward UCPB_OnReserviert();
forward UCPB_OnOfflineGebucht();
forward UCPB_OnGesperrt(playerid, dauer);
forward UCPB_OnEntsperrt();

// ---------------------------------------------------------------- Hilfsfunktionen

static stock UCPB_Fertig(bool:erfolg, const ergebnis[])
{
	new query[512];
	mysql_format(sqlHandle, query, sizeof(query), "UPDATE `ucp_auftraege` SET `status` = '%s', `ergebnis` = '%e', `bearbeitet` = NOW() WHERE `id` = '%d'",
	erfolg ? "erledigt" : "fehler", ergebnis, UCPB_Auftrag[ubID]);
	mysql_tquery(sqlHandle, query);
	UCPB_NaechsterAuftrag();
	return 1;
}

static stock bool:UCPB_Ist(const aktion[])
{
	return strlen(UCPB_Auftrag[ubAktion]) == strlen(aktion) && strcmp(UCPB_Auftrag[ubAktion], aktion) == 0;
}

// Auch Spieler, die noch im Login-Fenster stehen.
static stock UCPB_SpielerID(const name[])
{
	new len = strlen(name);
	if(len < 1) return INVALID_PLAYER_ID;
	foreach(new i : Player)
	{
		if(IsPlayerConnectedEx(i) && strlen(SpielerInfo[i][sName]) == len && strcmp(SpielerInfo[i][sName], name, true) == 0) return i;
	}
	return INVALID_PLAYER_ID;
}

// Eingeloggt, aber onLoadAccount ist noch nicht durch.
static stock bool:UCPB_LaedtGerade(playerid)
{
	return GetPVarInt(playerid, "LoggedIn") == 1 && SpielerInfo[playerid][sDBID] == 0;
}

// Nur dann gelten die Werte im Speicher. Mit /acc_lock eingefrorene Accounts lädt das Spiel später neu aus der Datenbank.
static stock bool:UCPB_Geladen(playerid)
{
	return GetPVarInt(playerid, "LoggedIn") == 1 && SpielerInfo[playerid][sDBID] > 0;
}

static stock UCPB_Rang()
{
	new rang[22];
	switch(UCPB_Auftrag[ubTeamRang])
	{
		case 1: rang = "Supporter";
		case 2: rang = "Moderator";
		case 3: rang = "Administrator";
		case 4: rang = "Server Management";
		default: rang = "Projektleitung";
	}
	return rang;
}

static stock bool:UCPB_IstIPv4(const ip[])
{
	new punkte;
	for(new i = 0; ip[i] != EOS; i++)
	{
		if(ip[i] == '.') punkte++;
		else if(ip[i] < '0' || ip[i] > '9') return false;
	}
	return punkte == 3;
}

// ---------------------------------------------------------------- Ablauf

task UCPB_Abfrage[UCPB_ABFRAGE_MS]()
{
	if(sqlHandle == MYSQL_INVALID_HANDLE) return;
	if(!UCPB_Bereit) UCPB_Start();
	mysql_tquery(sqlHandle, "INSERT INTO `ucp_bruecke` (`id`, `gesehen`) VALUES (1, NOW()) ON DUPLICATE KEY UPDATE `gesehen` = NOW()");

	if(UCPB_Beschaeftigt)
	{
		if(gettime() - UCPB_Seit < UCPB_HAENGT_NACH) return;
		// Eine Abfrage ist fehlgeschlagen, ihr Callback kommt nicht mehr (Ursache: OnQueryError im Log).
		new query[256];
		mysql_format(sqlHandle, query, sizeof(query), "UPDATE `ucp_auftraege` SET `status` = 'fehler', `ergebnis` = 'Datenbankfehler, siehe Serverlog.', `bearbeitet` = NOW() WHERE `id` = '%d' AND `status` = 'laeuft'", UCPB_Auftrag[ubID]);
		mysql_tquery(sqlHandle, query);
	}
	UCPB_NaechsterAuftrag();
}

static stock UCPB_Start()
{
	UCPB_Bereit = true;
	mysql_tquery(sqlHandle, "CREATE TABLE IF NOT EXISTS `ucp_auftraege` (\
		`id` int unsigned NOT NULL AUTO_INCREMENT,\
		`aktion` varchar(24) NOT NULL,\
		`ziel` varchar(24) NOT NULL,\
		`wert` int NOT NULL DEFAULT 0,\
		`grund` varchar(63) NOT NULL DEFAULT '',\
		`teammitglied` varchar(24) NOT NULL,\
		`status` enum('offen','laeuft','erledigt','fehler') NOT NULL DEFAULT 'offen',\
		`ergebnis` varchar(128) NOT NULL DEFAULT '',\
		`erstellt` timestamp NOT NULL DEFAULT current_timestamp(),\
		`bearbeitet` timestamp NULL DEFAULT NULL,\
		PRIMARY KEY (`id`), KEY `status_id` (`status`, `id`)\
		) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci");
	mysql_tquery(sqlHandle, "CREATE TABLE IF NOT EXISTS `ucp_bruecke` (\
		`id` tinyint unsigned NOT NULL,\
		`gesehen` timestamp NOT NULL DEFAULT current_timestamp(),\
		PRIMARY KEY (`id`)\
		) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci");
	// Beim Absturz mitten in der Ausführung ist offen, ob die Aktion gewirkt hat. Nicht wiederholen, sonst gäbe es Geld doppelt.
	mysql_tquery(sqlHandle, "UPDATE `ucp_auftraege` SET `status` = 'fehler', `ergebnis` = 'Server wurde währenddessen neu gestartet. Bitte prüfen, ob es gewirkt hat.', `bearbeitet` = NOW() WHERE `status` = 'laeuft'");
	print("[UCP-Brücke] gestartet.");
}

static stock UCPB_NaechsterAuftrag()
{
	UCPB_Beschaeftigt = true;
	UCPB_Seit = gettime();
	mysql_tquery(sqlHandle, "SELECT a.`id`, a.`aktion`, a.`wert`, a.`grund`, TIMESTAMPDIFF(SECOND, a.`erstellt`, NOW()) AS `sekunden`,\
		COALESCE(t.`Name`, a.`teammitglied`) AS `team`, COALESCE(t.`Admin`, 0) AS `teamrang`,\
		COALESCE(z.`Name`, a.`ziel`) AS `zielname`, COALESCE(z.`ID`, 0) AS `zielid`, COALESCE(z.`Admin`, 0) AS `zielrang`,\
		COALESCE(z.`IP-Adresse`, '') AS `zielip`,\
		EXISTS(SELECT 1 FROM `accbans` b WHERE b.`Name` = a.`ziel`) AS `gesperrt`,\
		EXISTS(SELECT 1 FROM `timebans` b WHERE b.`Name` = a.`ziel` AND b.`serv_Data` > UNIX_TIMESTAMP()) AS `zeitgesperrt` \
		FROM `ucp_auftraege` a \
		LEFT JOIN `accounts` t ON t.`Name` = a.`teammitglied` \
		LEFT JOIN `accounts` z ON z.`Name` = a.`ziel` \
		WHERE a.`status` = 'offen' ORDER BY a.`id` LIMIT 1", "UCPB_OnGelesen");
}

public UCPB_OnGelesen()
{
	new rows, id;
	cache_get_row_count(rows);
	if(!rows)
	{
		UCPB_Beschaeftigt = false;
		return 1;
	}
	cache_get_value_name_int(0, "id", id);
	if(id != UCPB_Auftrag[ubID]) UCPB_Gewartet = 0;
	UCPB_Auftrag[ubID] = id;
	cache_get_value_name(0, "aktion", UCPB_Auftrag[ubAktion], 25);
	cache_get_value_name(0, "zielname", UCPB_Auftrag[ubZiel], MAX_PLAYER_NAME + 1);
	cache_get_value_name_int(0, "wert", UCPB_Auftrag[ubWert]);
	cache_get_value_name(0, "grund", UCPB_Auftrag[ubGrund], 64);
	cache_get_value_name(0, "team", UCPB_Auftrag[ubTeam], MAX_PLAYER_NAME + 1);
	cache_get_value_name_int(0, "teamrang", UCPB_Auftrag[ubTeamRang]);
	cache_get_value_name_int(0, "zielid", UCPB_Auftrag[ubZielDBID]);
	cache_get_value_name_int(0, "zielrang", UCPB_Auftrag[ubZielRang]);
	cache_get_value_name(0, "zielip", UCPB_Auftrag[ubZielIP], 46);
	cache_get_value_name_int(0, "sekunden", UCPB_Auftrag[ubAlter]);
	cache_get_value_name_int(0, "gesperrt", UCPB_Auftrag[ubGesperrt]);
	cache_get_value_name_int(0, "zeitgesperrt", UCPB_Auftrag[ubZeitGesperrt]);

	// Der Account wird gerade geladen: jetzt weder im Speicher noch in der Datenbank sicher änderbar.
	new pID = UCPB_SpielerID(UCPB_Auftrag[ubZiel]);
	if(pID != INVALID_PLAYER_ID && UCPB_LaedtGerade(pID) && ++UCPB_Gewartet < UCPB_MAX_WARTEN)
	{
		UCPB_Beschaeftigt = false;
		return 1;
	}

	new query[128];
	mysql_format(sqlHandle, query, sizeof(query), "UPDATE `ucp_auftraege` SET `status` = 'laeuft' WHERE `id` = '%d' AND `status` = 'offen'", id);
	mysql_tquery(sqlHandle, query, "UCPB_OnReserviert");
	return 1;
}

public UCPB_OnReserviert()
{
	if(cache_affected_rows() != 1)
	{
		UCPB_Beschaeftigt = false; // inzwischen zurückgezogen
		return 1;
	}
	UCPB_Ausfuehren();
	return 1;
}

static stock UCPB_Ausfuehren()
{
	// Wer online ist, dessen Rang steht aktueller im Speicher als in der Datenbank.
	new teamID = UCPB_SpielerID(UCPB_Auftrag[ubTeam]), pID = UCPB_SpielerID(UCPB_Auftrag[ubZiel]);
	if(teamID != INVALID_PLAYER_ID && UCPB_Geladen(teamID)) UCPB_Auftrag[ubTeamRang] = SpielerInfo[teamID][sAdmin];
	if(pID != INVALID_PLAYER_ID && UCPB_Geladen(pID)) UCPB_Auftrag[ubZielRang] = SpielerInfo[pID][sAdmin];

	if(UCPB_Auftrag[ubTeamRang] < 1) return UCPB_Fertig(false, "Kein Teammitglied.");
	if(UCPB_Auftrag[ubZielDBID] == 0) return UCPB_Fertig(false, "Diesen Account gibt es nicht.");
	if(pID != INVALID_PLAYER_ID && UCPB_LaedtGerade(pID)) return UCPB_Fertig(false, "Der Account wird gerade geladen. Bitte noch einmal versuchen.");

	if(UCPB_Ist("kick")) return UCPB_AktionKick(pID);
	if(UCPB_Ist("sperren")) return UCPB_AktionSperren(pID, 0);
	if(UCPB_Ist("zeitsperre")) return UCPB_AktionSperren(pID, UCPB_Auftrag[ubWert]);
	if(UCPB_Ist("entsperren")) return UCPB_AktionEntsperren();
	if(UCPB_Ist("geld")) return UCPB_AktionGeld(pID, false);
	if(UCPB_Ist("bank")) return UCPB_AktionGeld(pID, true);
	return UCPB_Fertig(false, "Unbekannte Aktion.");
}

// ---------------------------------------------------------------- Aktionen

static stock UCPB_AktionKick(pID)
{
	new string[144];
	if(UCPB_Auftrag[ubTeamRang] < UCPB_Auftrag[ubZielRang]) return UCPB_Fertig(false, "Der Spieler hat einen höheren Teamrang.");
	if(strlen(UCPB_Auftrag[ubGrund]) < 1) return UCPB_Fertig(false, "Bitte einen Grund angeben.");
	if(UCPB_Auftrag[ubAlter] > UCPB_KICK_MAX_ALTER) return UCPB_Fertig(false, "Der Auftrag war zu alt und ist verfallen.");
	if(pID == INVALID_PLAYER_ID) return UCPB_Fertig(false, "Der Spieler ist nicht online.");

	format(string, sizeof(string), "%s %s hat dich vom Server gekickt. Grund: %s", UCPB_Rang(), UCPB_Auftrag[ubTeam], UCPB_Auftrag[ubGrund]);
	SendClientMessage(pID, COLOR_RED, "%s", string);
	format(string, sizeof(string), "%s wurde von %s %s gekickt. Grund: %s", UCPB_Auftrag[ubZiel], UCPB_Rang(), UCPB_Auftrag[ubTeam], UCPB_Auftrag[ubGrund]);
	SendClientMessageToAll(COLOR_RED, "%s", string);
	SpielerInfo[pID][sKicks]++;
	KickPlayer(pID, string);
	return UCPB_Fertig(true, "Der Spieler wurde gekickt.");
}

// dauer in Minuten, 0 = dauerhaft
static stock UCPB_AktionSperren(pID, dauer)
{
	new query[512], Uhrzeit[16], Datum[16];
	if(UCPB_Auftrag[ubTeamRang] < (pID == INVALID_PLAYER_ID ? 3 : 2)) return UCPB_Fertig(false, "Dafür reicht dein Teamrang nicht.");
	if(UCPB_Auftrag[ubTeamRang] < UCPB_Auftrag[ubZielRang]) return UCPB_Fertig(false, "Der Spieler hat einen höheren Teamrang.");
	if(strlen(UCPB_Auftrag[ubGrund]) < 1) return UCPB_Fertig(false, "Bitte einen Grund angeben.");
	if(UCPB_Auftrag[ubGesperrt]) return UCPB_Fertig(false, "Der Account ist bereits dauerhaft gesperrt.");
	if(UCPB_Ist("zeitsperre") && (dauer < 5 || dauer > (UCPB_Auftrag[ubTeamRang] < 3 ? 1440 : UCPB_MAX_ZEITSPERRE))) return UCPB_Fertig(false, "Diese Dauer ist nicht erlaubt.");

	gettime(Hour, Minute, Second);
	getdate(Year, Month, Day);
	format(Uhrzeit, sizeof(Uhrzeit), "%02d:%02d:%02d", Hour, Minute, Second);
	format(Datum, sizeof(Datum), "%d/%02d/%02d", Day, Month, Year);
	if(dauer == 0)
	{
		mysql_format(sqlHandle, query, sizeof(query), "INSERT INTO `accbans` (`Name`, `Teammitglied`, `Bangrund`, `Uhrzeit`, `Datum`) VALUES ('%e', '%e', '%e', '%e', '%e')",
		UCPB_Auftrag[ubZiel], UCPB_Auftrag[ubTeam], UCPB_Auftrag[ubGrund], Uhrzeit, Datum);
	}
	else
	{
		// `Name` ist eindeutig: Eine abgelaufene, noch nicht aufgeräumte Sperre würde den neuen Eintrag verhindern.
		mysql_format(sqlHandle, query, sizeof(query), "DELETE FROM `timebans` WHERE `Name` = '%e'", UCPB_Auftrag[ubZiel]);
		mysql_tquery(sqlHandle, query);
		mysql_format(sqlHandle, query, sizeof(query), "INSERT INTO `timebans` (`Name`, `Teammitglied`, `Bangrund`, `Uhrzeit`, `Datum`, `serv_Data`) VALUES ('%e', '%e', '%e', '%e', '%e', '%d')",
		UCPB_Auftrag[ubZiel], UCPB_Auftrag[ubTeam], UCPB_Auftrag[ubGrund], Uhrzeit, Datum, gettime() + dauer * 60);
	}
	mysql_tquery(sqlHandle, query, "UCPB_OnGesperrt", "ii", pID, dauer);
	return 1;
}

public UCPB_OnGesperrt(playerid, dauer)
{
	new string[144], art[32];
	if(dauer == 0) art = "permanent";
	else format(art, sizeof(art), "für %d Minuten", dauer);

	format(string, sizeof(string), "%s wurde von %s %s %s gebannt. Grund: %s", UCPB_Auftrag[ubZiel], UCPB_Rang(), UCPB_Auftrag[ubTeam], art, UCPB_Auftrag[ubGrund]);
	SendClientMessageToAll(COLOR_RED, "%s", string);
	CreateServerLogEntry(dauer == 0 ? "BAN_LOG" : "TBAN_LOG", string);

	// Der Spieler kann seit dem Auftrag gegangen oder dazugekommen sein.
	playerid = UCPB_SpielerID(UCPB_Auftrag[ubZiel]);
	if(playerid != INVALID_PLAYER_ID)
	{
		format(string, sizeof(string), "%s %s hat dich %s gebannt. Grund: %s", UCPB_Rang(), UCPB_Auftrag[ubTeam], art, UCPB_Auftrag[ubGrund]);
		SendClientMessage(playerid, COLOR_RED, "%s", string);
		if(dauer == 0) SetTimerEx("EndIPBan", 100, false, "i", playerid); // wie /ban: sperrt auch die IP
		else
		{
			SpielerInfo[playerid][sTimebans]++;
			KickPlayer(playerid, "");
		}
	}
	return UCPB_Fertig(true, "Der Account wurde gesperrt.");
}

static stock UCPB_AktionEntsperren()
{
	new query[128];
	if(!UCPB_Auftrag[ubGesperrt] && !UCPB_Auftrag[ubZeitGesperrt]) return UCPB_Fertig(false, "Der Account ist nicht gesperrt.");
	if(UCPB_Auftrag[ubTeamRang] < (UCPB_Auftrag[ubGesperrt] ? 3 : 2)) return UCPB_Fertig(false, "Dafür reicht dein Teamrang nicht.");

	mysql_format(sqlHandle, query, sizeof(query), "DELETE FROM `accbans` WHERE `Name` = '%e'", UCPB_Auftrag[ubZiel]);
	mysql_tquery(sqlHandle, query);
	mysql_format(sqlHandle, query, sizeof(query), "DELETE FROM `timebans` WHERE `Name` = '%e'", UCPB_Auftrag[ubZiel]);
	mysql_tquery(sqlHandle, query, "UCPB_OnEntsperrt");
	return 1;
}

public UCPB_OnEntsperrt()
{
	new string[144];
	// /ban sperrt zusätzlich die IP. Ohne das hier käme der Spieler trotz Entsperrung nicht auf den Server.
	if(UCPB_IstIPv4(UCPB_Auftrag[ubZielIP]))
	{
		format(string, sizeof(string), "unbanip %s", UCPB_Auftrag[ubZielIP]);
		SendRconCommand(string);
	}
	format(string, sizeof(string), "Der Account '%s' wurde von %s %s entbannt. Grund: %s", UCPB_Auftrag[ubZiel], UCPB_Rang(), UCPB_Auftrag[ubTeam], UCPB_Auftrag[ubGrund]);
	SendAdminMessage(COLOR_SUPER, string);
	CreateServerLogEntry("UNBAN_LOG", string);
	return UCPB_Fertig(true, "Der Account wurde entsperrt.");
}

static stock UCPB_AktionGeld(pID, bool:bank)
{
	new query[256], string[144], spalte[10], betrag = UCPB_Auftrag[ubWert];
	spalte = bank ? "Bankkonto" : "Bargeld";
	if(UCPB_Auftrag[ubTeamRang] < (bank ? 3 : 2)) return UCPB_Fertig(false, "Dafür reicht dein Teamrang nicht.");
	if(betrag == 0 || betrag > UCPB_MAX_BETRAG || betrag < -UCPB_MAX_BETRAG) return UCPB_Fertig(false, "Der Betrag ist nicht erlaubt.");

	if(pID == INVALID_PLAYER_ID || !UCPB_Geladen(pID))
	{
		mysql_format(sqlHandle, query, sizeof(query), "UPDATE `accounts` SET `%s` = `%s` + '%d' WHERE `Name` = '%e' AND `%s` + '%d' BETWEEN 0 AND 2147483647",
		spalte, spalte, betrag, UCPB_Auftrag[ubZiel], spalte, betrag);
		mysql_tquery(sqlHandle, query, "UCPB_OnOfflineGebucht");
		return 1;
	}

	new stand = bank ? SpielerInfo[pID][sBankkonto] : GetPlayerMoneyEx(pID);
	if(betrag < 0 && stand + betrag < 0) return UCPB_Fertig(false, "So viel Geld hat der Spieler nicht.");
	if(betrag > 0 && stand > cellmax - betrag) return UCPB_Fertig(false, "Der Kontostand würde zu groß.");
	if(bank) SpielerInfo[pID][sBankkonto] += betrag;
	else
	{
		if(SpielerInfo[pID][sPayBackCard] > 0 && betrag < 0) SetPVarInt(pID, "NoPAYBACK", 1); // keine Punkte für Abzüge
		GivePlayerMoneyEx(pID, betrag);
	}
	mysql_format(sqlHandle, query, sizeof(query), "UPDATE `accounts` SET `%s` = '%d' WHERE `Name` = '%e'", spalte, stand + betrag, UCPB_Auftrag[ubZiel]);
	mysql_tquery(sqlHandle, query);

	format(string, sizeof(string), "[Info]: {FFFFFF}%s %s hat dir $%d %s%s.", UCPB_Rang(), UCPB_Auftrag[ubTeam], betrag < 0 ? -betrag : betrag,
	bank ? "auf dem Bankkonto " : "", betrag < 0 ? "abgezogen" : "gutgeschrieben");
	SendClientMessage(pID, COLOR_SUPER, "%s", string);
	return UCPB_GeldFertig(spalte);
}

public UCPB_OnOfflineGebucht()
{
	if(cache_affected_rows() != 1) return UCPB_Fertig(false, "Nicht gebucht: Der Kontostand läge außerhalb des erlaubten Bereichs.");
	return UCPB_GeldFertig(UCPB_Ist("bank") ? "Bankkonto" : "Bargeld");
}

static stock UCPB_GeldFertig(const spalte[])
{
	new string[200];
	format(string, sizeof(string), "%s %s hat im UCP %s von %s um $%d geändert. Grund: %s", UCPB_Rang(), UCPB_Auftrag[ubTeam], spalte, UCPB_Auftrag[ubZiel], UCPB_Auftrag[ubWert], UCPB_Auftrag[ubGrund]);
	CreateServerLogEntry("ADMIN_LOG", string);
	return UCPB_Fertig(true, "Der Betrag wurde gebucht.");
}
