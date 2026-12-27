/*
 * Rosalife-2025 Anti-Cheat System
 * Umfassender Schutz gegen gängige Cheats und Hacks
 */

// Forward-Deklarationen
forward OnPlayerCheatDetected(playerid, cheat_type[], details[]);
forward OnPlayerPunished(playerid, reason[], punishment_type);
forward AntiCheat_Initialize();
forward AntiCheat_PlayerConnect(playerid);
forward AntiCheat_PlayerUpdate(playerid);
forward AntiCheat_PlayerDisconnect(playerid);
forward AntiCheat_UpdateAll();
forward CheckHealthHack(playerid, Float:health, currentTime);
forward CheckArmorHack(playerid, Float:armour, currentTime);
forward CheckMoneyHack(playerid, money);
forward CheckSpeedHack(playerid, Float:posX, Float:posY, Float:posZ, currentTime);
forward CheckTeleportHack(playerid, Float:posX, Float:posY, Float:posZ, currentTime);
forward CheckWeaponHack(playerid, weapon);
forward CheckVehicleHack(playerid);
forward CheckChatSpam(playerid);
forward IsValidWeapon(weaponid);
forward bool:AntiCheat_WeaponAllowed(playerid, weapon);
forward PunishPlayer(playerid, reason[], punishment_type);
forward DelayedKick(playerid);
forward DelayedBan(playerid);
forward LogCheatIncident(playerid, reason[], action[]);
forward OnAntiCheatLogsLoaded(playerid);

// Cheat-Typen
enum CHEAT_TYPES {
    CHEAT_WEAPON_HACK = 1,
    CHEAT_MONEY_HACK = 2,
    CHEAT_HEALTH_HACK = 3,
    CHEAT_ARMOR_HACK = 4,
    CHEAT_SPEED_HACK = 5,
    CHEAT_FLY_HACK = 6,
    CHEAT_TELEPORT_HACK = 7,
    CHEAT_AIMBOT = 8,
    CHEAT_CAR_HACK = 9,
    CHEAT_ADMIN_ABUSE = 10,
    CHEAT_SPAM_HACK = 11,
    CHEAT_BUG_ABUSE = 12
}

// Straf-Typen
#define PUNISHMENT_WARNING 1
#define PUNISHMENT_KICK 2
#define PUNISHMENT_BAN 3
#define PUNISHMENT_JAIL 4
#define PUNISHMENT_MONEY_RESET 5

// Anti-Cheat Variablen
new Float:PlayerLastPos[MAX_PLAYERS][3];
new Float:PlayerLastHealth[MAX_PLAYERS];
new Float:PlayerLastArmour[MAX_PLAYERS];
new PlayerLastMoney[MAX_PLAYERS];
new PlayerLastWeapon[MAX_PLAYERS];
new PlayerLastUpdate[MAX_PLAYERS];
new PlayerSpeedWarnings[MAX_PLAYERS];
new PlayerTeleportWarnings[MAX_PLAYERS];
new PlayerWeaponShots[MAX_PLAYERS];
new PlayerChatMessages[MAX_PLAYERS];
new PlayerLastChatTime[MAX_PLAYERS];
new PlayerJoinTime[MAX_PLAYERS];
new bool:PlayerSpectating[MAX_PLAYERS];
new PlayerVehicleEnterTime[MAX_PLAYERS];
new PlayerLastVehicle[MAX_PLAYERS];
new PlayerGraceUntil[MAX_PLAYERS];
new PlayerLastWarnTime[MAX_PLAYERS];
new bool:PlayerPunished[MAX_PLAYERS];
new bool:PlayerWeaponAllowed[MAX_PLAYERS][47]; // vom Server vergebene Waffen
new PlayerWeaponExcused[MAX_PLAYERS]; // abgenommene Waffe, die der Client evtl. noch anzeigt
new PlayerWeaponResetTime[MAX_PLAYERS];
new AntiCheatTimer;
new AntiCheatLastRun;
new AntiCheatDetections;

// Konfiguration
#define MAX_SPEED_WARNINGS 3
#define MAX_TELEPORT_WARNINGS 2
#define MAX_CHAT_MESSAGES_PER_MINUTE 10
#define MAX_WEAPON_SHOTS_PER_SECOND 5
#define TELEPORT_DISTANCE_THRESHOLD 100.0
#define SPEED_LIMIT_THRESHOLD 250.0
#define HEALTH_REGEN_THRESHOLD 50.0
#define ARMOR_REGEN_THRESHOLD 30.0
#define MONEY_CHANGE_THRESHOLD 50000
#define GRACE_SECONDS 4 // Pause nach Spawn, Teleport, Heilung oder Geld durch den Server
#define WARNING_RESET_SECONDS 60

// Der Server hat Position, Leben, Weste oder Geld selbst geaendert: kurz nicht pruefen
stock AntiCheat_Grace(playerid)
{
    if(0 <= playerid < MAX_PLAYERS) PlayerGraceUntil[playerid] = gettime() + GRACE_SECONDS;
    return 1;
}

// Verwarnungen verfallen, wenn laenger nichts war
stock AntiCheat_WarningDecay(playerid)
{
    if(gettime() - PlayerLastWarnTime[playerid] > WARNING_RESET_SECONDS)
    {
        PlayerSpeedWarnings[playerid] = 0;
        PlayerTeleportWarnings[playerid] = 0;
    }
    PlayerLastWarnTime[playerid] = gettime();
    return 1;
}

// Nur eingeloggte, gespawnte Spieler pruefen (nicht im Login, beim Zuschauen oder tot)
stock bool:AntiCheat_IsCheckable(playerid)
{
    if(GetPVarInt(playerid, "LoggedIn") != 1) return false;
    new PLAYER_STATE:pstate = GetPlayerState(playerid);
    return (pstate == PLAYER_STATE_ONFOOT || pstate == PLAYER_STATE_DRIVER || pstate == PLAYER_STATE_PASSENGER);
}

// Anti-Cheat Initialisierung
stock AntiCheat_Initialize()
{
    print("[ANTI-CHEAT] Anti-Cheat System wird initialisiert...");
    
    // Timer für regelmäßige Überprüfungen
    KillTimer(AntiCheatTimer);
    AntiCheatTimer = SetTimer("AntiCheat_UpdateAll", 1000, true);
    AntiCheatLastRun = gettime();
    
    print("[ANTI-CHEAT] Anti-Cheat System aktiv");
    return 1;
}

// Spieler verbindet
stock AntiCheat_PlayerConnect(playerid)
{
    // Variablen zurücksetzen
    ResetAntiCheatVars(playerid);
    
    // Nur hier loeschen, nicht beim Disconnect: SavePlayerWeapons braucht die Liste dort noch
    AntiCheat_ClearWeapons(playerid);
    PlayerWeaponExcused[playerid] = 0;
    PlayerWeaponResetTime[playerid] = 0;
    
    // Join-Zeit speichern
    PlayerJoinTime[playerid] = gettime();
    
    // Anfangsposition speichern
    GetPlayerPos(playerid, PlayerLastPos[playerid][0], PlayerLastPos[playerid][1], PlayerLastPos[playerid][2]);
    GetPlayerHealth(playerid, PlayerLastHealth[playerid]);
    GetPlayerArmour(playerid, PlayerLastArmour[playerid]);
    PlayerLastMoney[playerid] = GetPlayerMoney(playerid);
    PlayerLastWeapon[playerid] = GetPlayerWeapon(playerid);
    PlayerLastUpdate[playerid] = gettime();
    
    printf("[ANTI-CHEAT] Spieler %s verbunden - Anti-Cheat aktiviert", SpielerInfo[playerid][sName]);
    return 1;
}

// Spieler trennt sich
stock AntiCheat_PlayerDisconnect(playerid)
{
    // Anti-Cheat-Status zurücksetzen
    ResetAntiCheatVars(playerid);
    
    printf("[ANTI-CHEAT] Spieler %s getrennt - Anti-Cheat deaktiviert", SpielerInfo[playerid][sName]);
    return 1;
}

// Anti-Cheat Variablen zurücksetzen
stock ResetAntiCheatVars(playerid)
{
    PlayerLastPos[playerid][0] = 0.0;
    PlayerLastPos[playerid][1] = 0.0;
    PlayerLastPos[playerid][2] = 0.0;
    PlayerLastHealth[playerid] = 0.0;
    PlayerLastArmour[playerid] = 0.0;
    PlayerLastMoney[playerid] = 0;
    PlayerLastWeapon[playerid] = 0;
    PlayerLastUpdate[playerid] = 0;
    PlayerSpeedWarnings[playerid] = 0;
    PlayerTeleportWarnings[playerid] = 0;
    PlayerWeaponShots[playerid] = 0;
    PlayerChatMessages[playerid] = 0;
    PlayerLastChatTime[playerid] = 0;
    PlayerSpectating[playerid] = false;
    PlayerVehicleEnterTime[playerid] = 0;
    PlayerLastVehicle[playerid] = 0;
    PlayerGraceUntil[playerid] = 0;
    PlayerLastWarnTime[playerid] = 0;
    PlayerPunished[playerid] = false;
    
    return 1;
}

// Regelmäßige Überprüfung aller Spieler
public AntiCheat_UpdateAll()
{
    AntiCheatLastRun = gettime();
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && !IsPlayerNPC(i))
        {
            AntiCheat_PlayerUpdate(i);
        }
    }
    return 1;
}

stock CountConnectedPlayers()
{
    new count = 0;
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i)) count++;
    }
    return count;
}

// Spieler-Update (wird jede Sekunde aufgerufen)
stock AntiCheat_PlayerUpdate(playerid)
{
    if(!IsPlayerConnected(playerid) || IsPlayerNPC(playerid)) return 0;
    
    new currentTime = gettime();
    new Float:posX, Float:posY, Float:posZ;
    new Float:health, Float:armour;
    new money, weapon;
    
    // Aktuelle Werte holen
    GetPlayerPos(playerid, posX, posY, posZ);
    GetPlayerHealth(playerid, health);
    GetPlayerArmour(playerid, armour);
    money = GetPlayerMoney(playerid);
    weapon = GetPlayerWeapon(playerid);
    
    // Waffen immer pruefen, auch waehrend der Pause nach Teleport, Heilung oder Geld
    if(!PlayerPunished[playerid] && AntiCheat_IsCheckable(playerid)) CheckWeaponHack(playerid, weapon);
    
    if(!AntiCheat_IsCheckable(playerid)) AntiCheat_Grace(playerid);
    else if(!PlayerPunished[playerid] && currentTime > PlayerGraceUntil[playerid])
    {
        // Health Hack prüfen
        CheckHealthHack(playerid, health, currentTime);

        // Armor Hack prüfen
        CheckArmorHack(playerid, armour, currentTime);

        // Money Hack prüfen
        CheckMoneyHack(playerid, money);

        // Speed Hack prüfen
        CheckSpeedHack(playerid, posX, posY, posZ, currentTime);

        // Teleport Hack prüfen
        CheckTeleportHack(playerid, posX, posY, posZ, currentTime);

        // Fahrzeug-Hack prüfen
        if(IsPlayerInAnyVehicle(playerid))
        {
            CheckVehicleHack(playerid);
        }
    }
    
    // Werte für nächste Überprüfung speichern
    PlayerLastPos[playerid][0] = posX;
    PlayerLastPos[playerid][1] = posY;
    PlayerLastPos[playerid][2] = posZ;
    PlayerLastHealth[playerid] = health;
    PlayerLastArmour[playerid] = armour;
    PlayerLastMoney[playerid] = money;
    PlayerLastWeapon[playerid] = weapon;
    PlayerLastUpdate[playerid] = currentTime;
    
    return 1;
}

// Health Hack prüfen
stock CheckHealthHack(playerid, Float:health, currentTime)
{
    // Admins ausschließen
    if(SpielerInfo[playerid][sAdmin] > 0) return 0;
    
    // Health-Regeneration prüfen
    if(health > PlayerLastHealth[playerid] + HEALTH_REGEN_THRESHOLD)
    {
        if(currentTime - PlayerLastUpdate[playerid] < 2)
        {
            new details[128];
            format(details, sizeof(details), "Health: %.1f -> %.1f (Regen: %.1f)", 
                PlayerLastHealth[playerid], health, health - PlayerLastHealth[playerid]);
            
            OnPlayerCheatDetected(playerid, "Health Hack", details);
            PunishPlayer(playerid, "Health Hack", PUNISHMENT_KICK);
            return 1;
        }
    }
    
    return 0;
}

// Armor Hack prüfen
stock CheckArmorHack(playerid, Float:armour, currentTime)
{
    // Admins ausschließen
    if(SpielerInfo[playerid][sAdmin] > 0) return 0;
    
    // Armor-Regeneration prüfen
    if(armour > PlayerLastArmour[playerid] + ARMOR_REGEN_THRESHOLD)
    {
        if(currentTime - PlayerLastUpdate[playerid] < 2)
        {
            new details[128];
            format(details, sizeof(details), "Armor: %.1f -> %.1f (Regen: %.1f)", 
                PlayerLastArmour[playerid], armour, armour - PlayerLastArmour[playerid]);
            
            OnPlayerCheatDetected(playerid, "Armor Hack", details);
            PunishPlayer(playerid, "Armor Hack", PUNISHMENT_KICK);
            return 1;
        }
    }
    
    return 0;
}

// Money Hack prüfen
stock CheckMoneyHack(playerid, money)
{
    // Admins ausschließen
    if(SpielerInfo[playerid][sAdmin] > 0) return 0;
    
    // Große Geldänderungen prüfen
    new moneyDiff = money - PlayerLastMoney[playerid];
    
    // Nur Geldzuwachs ist verdaechtig, Geldverlust nicht
    if(moneyDiff > MONEY_CHANGE_THRESHOLD)
    {
        new details[128];
        format(details, sizeof(details), "Money: %d -> %d (Differenz: %d)", 
                PlayerLastMoney[playerid], money, moneyDiff);
        
        OnPlayerCheatDetected(playerid, "Money Hack", details);
        PunishPlayer(playerid, "Money Hack", PUNISHMENT_BAN);
        return 1;
    }
    
    return 0;
}

// Speed Hack prüfen
stock CheckSpeedHack(playerid, Float:posX, Float:posY, Float:posZ, currentTime)
{
    // Admins ausschließen
    if(SpielerInfo[playerid][sAdmin] > 0) return 0;
    
    // Im Fahrzeug oder als Beifahrer ignorieren
    if(IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return 0;
    
    // Distanz berechnen
    new Float:distance = GetDistanceBetweenPoints(
        PlayerLastPos[playerid][0], PlayerLastPos[playerid][1], PlayerLastPos[playerid][2],
        posX, posY, posZ
    );
    
    // Zeitdifferenz
    new timeDiff = currentTime - PlayerLastUpdate[playerid];
    if(timeDiff <= 0) timeDiff = 1;
    
    // Geschwindigkeit berechnen
    new Float:speed = distance / float(timeDiff); // Einheiten (Meter) pro Sekunde
    
    // Geschwindigkeitslimit prüfen
    if(speed > SPEED_LIMIT_THRESHOLD)
    {
        AntiCheat_WarningDecay(playerid);
        PlayerSpeedWarnings[playerid]++;
        
        new details[128];
        format(details, sizeof(details), "Speed: %.1f m/s (Limit: %.1f)", speed, SPEED_LIMIT_THRESHOLD);
        
        OnPlayerCheatDetected(playerid, "Speed Hack", details);
        
        if(PlayerSpeedWarnings[playerid] >= MAX_SPEED_WARNINGS)
        {
            PunishPlayer(playerid, "Speed Hack", PUNISHMENT_KICK);
        }
        else
        {
            new msg[128];
            format(msg, sizeof(msg), "[ANTI-CHEAT] Warnung: Geschwindigkeit zu hoch! (%d/%d)", 
                    PlayerSpeedWarnings[playerid], MAX_SPEED_WARNINGS);
            SendClientMessage(playerid, COLOR_RED, msg);
        }
        
        return 1;
    }
    
    return 0;
}

// Teleport Hack prüfen
stock CheckTeleportHack(playerid, Float:posX, Float:posY, Float:posZ, currentTime)
{
    // Admins ausschließen
    if(SpielerInfo[playerid][sAdmin] > 0) return 0;
    
    // Im Fahrzeug ignorieren
    if(IsPlayerInAnyVehicle(playerid)) return 0;
    
    // Distanz berechnen
    new Float:distance = GetDistanceBetweenPoints(
        PlayerLastPos[playerid][0], PlayerLastPos[playerid][1], PlayerLastPos[playerid][2],
        posX, posY, posZ
    );
    
    // Zeitdifferenz
    new timeDiff = currentTime - PlayerLastUpdate[playerid];
    if(timeDiff <= 0) timeDiff = 1;
    
    // Unmögliche Geschwindigkeit prüfen
    if(distance > TELEPORT_DISTANCE_THRESHOLD && timeDiff < 2)
    {
        AntiCheat_WarningDecay(playerid);
        PlayerTeleportWarnings[playerid]++;
        
        new details[128];
        format(details, sizeof(details), "Teleport: %.1f Einheiten in %d Sekunden", distance, timeDiff);
        
        OnPlayerCheatDetected(playerid, "Teleport Hack", details);
        
        if(PlayerTeleportWarnings[playerid] >= MAX_TELEPORT_WARNINGS)
        {
            PunishPlayer(playerid, "Teleport Hack", PUNISHMENT_KICK);
        }
        else
        {
            new msg[128];
            format(msg, sizeof(msg), "[ANTI-CHEAT] Warnung: Verdacht auf Teleport-Hack! (%d/%d)", 
                    PlayerTeleportWarnings[playerid], MAX_TELEPORT_WARNINGS);
            SendClientMessage(playerid, COLOR_RED, msg);
        }
        
        return 1;
    }
    
    return 0;
}

// Weapon Hack prüfen
stock CheckWeaponHack(playerid, weapon)
{
    // Admins ausschliessen
    if(SpielerInfo[playerid][sAdmin] > 0) return 0;
    
    // Diese Fahrzeuge geben dem Spieler selbst eine Waffe
    if(IsPlayerInAnyVehicle(playerid))
    {
        switch(GetVehicleModel(GetPlayerVehicleID(playerid)))
        {
            case 457: PlayerWeaponAllowed[playerid][2] = true; // Caddy: Golfschlaeger
            case 596..599: PlayerWeaponAllowed[playerid][25] = true; // Polizeiwagen: Schrotflinte
        }
    }
    
    if(AntiCheat_WeaponAllowed(playerid, weapon))
    {
        PlayerWeaponExcused[playerid] = 0;
        return 0;
    }
    
    // Gerade abgenommen: der Client (Lag, AFK) meldet die alte Waffe evtl. noch
    if(gettime() - PlayerWeaponResetTime[playerid] <= GRACE_SECONDS) PlayerWeaponExcused[playerid] = weapon;
    if(weapon == PlayerWeaponExcused[playerid]) return 0;
    
    new details[128];
    format(details, sizeof(details), "Waffe nicht vom Server vergeben: %s (ID %d)", WaffenName(weapon), weapon);
    
    OnPlayerCheatDetected(playerid, "Weapon Hack", details);
    PunishPlayer(playerid, "Weapon Hack", PUNISHMENT_KICK);
    return 1;
}

// Erlaubt ist nur, was der Server vergeben hat (Faust und Fallschirm immer)
stock bool:AntiCheat_WeaponAllowed(playerid, weapon)
{
    if(weapon <= 0 || weapon == 46) return true;
    if(weapon > 46) return false;
    if(weapon == 40 && PlayerWeaponAllowed[playerid][39]) return true; // Zuender gehoert zur Haftbombe
    return PlayerWeaponAllowed[playerid][weapon];
}

stock AntiCheat_ClearWeapons(playerid)
{
    for(new i = 0; i < 47; i++) PlayerWeaponAllowed[playerid][i] = false;
    return 1;
}

// Fahrzeug-Hack prüfen
stock CheckVehicleHack(playerid)
{
    // Admins ausschließen
    if(SpielerInfo[playerid][sAdmin] > 0) return 0;
    
    new vehicleid = GetPlayerVehicleID(playerid);
    
    // Fahrzeugwechsel prüfen
    if(vehicleid != PlayerLastVehicle[playerid])
    {
        // Prüfen ob Spieler im Fahrzeug ist
        if(!IsPlayerInVehicle(playerid, vehicleid))
        {
            new details[128];
            format(details, sizeof(details), "Vehicle ID: %d (Nicht im Fahrzeug)", vehicleid);
            
            OnPlayerCheatDetected(playerid, "Vehicle Hack", details);
            PunishPlayer(playerid, "Vehicle Hack", PUNISHMENT_KICK);
            return 1;
        }
    }
    
    PlayerLastVehicle[playerid] = vehicleid;
    return 0;
}

// Chat-Spam prüfen
stock CheckChatSpam(playerid)
{
    // Admins ausschließen
    if(SpielerInfo[playerid][sAdmin] > 0) return 0;
    
    new currentTime = gettime();
    
    // Nachrichten pro Minute prüfen
    if(currentTime - PlayerLastChatTime[playerid] < 60)
    {
        PlayerChatMessages[playerid]++;
        
        if(PlayerChatMessages[playerid] > MAX_CHAT_MESSAGES_PER_MINUTE)
        {
            new details[128];
            format(details, sizeof(details), "Messages: %d in %d Sekunden", 
                    PlayerChatMessages[playerid], currentTime - PlayerLastChatTime[playerid]);
            
            OnPlayerCheatDetected(playerid, "Chat Spam", details);
            PunishPlayer(playerid, "Chat Spam", PUNISHMENT_KICK);
            return 1;
        }
    }
    else
    {
        PlayerChatMessages[playerid] = 0;
    }
    
    PlayerLastChatTime[playerid] = currentTime;
    return 0;
}

// Waffe auf Gültigkeit prüfen
stock IsValidWeapon(weaponid)
{
    // Erlaubte Waffen-IDs
    switch(weaponid)
    {
        case 0..46: return true; // Gültige Waffen
        default: return false;
    }
}

// Spieler bestrafen
stock PunishPlayer(playerid, reason[], punishment_type)
{
    if(PlayerPunished[playerid]) return 0; // Kick oder Bann laeuft schon
    if(punishment_type == PUNISHMENT_KICK || punishment_type == PUNISHMENT_BAN) PlayerPunished[playerid] = true;
    
    new msg[256];
    new details[256];
    
    if(punishment_type == PUNISHMENT_WARNING)
    {
        format(msg, sizeof(msg), "[ANTI-CHEAT] Warnung: %s", reason);
        SendClientMessage(playerid, COLOR_YELLOW, msg);
        
        // Loggen
        format(details, sizeof(details), "WARNING: %s - Spieler: %s", reason, SpielerInfo[playerid][sName]);
        LogCheatIncident(playerid, reason, "WARNING");
    }
    else if(punishment_type == PUNISHMENT_KICK)
    {
        format(msg, sizeof(msg), "[ANTI-CHEAT] Gekickt wegen: %s", reason);
        SendClientMessage(playerid, COLOR_RED, msg);
        SendClientMessageToAll(COLOR_RED, sprintf("[ANTI-CHEAT] %s wurde gekickt (Grund: %s)", SpielerInfo[playerid][sName], reason));
        
        // Loggen
        format(details, sizeof(details), "KICK: %s - Spieler: %s", reason, SpielerInfo[playerid][sName]);
        LogCheatIncident(playerid, reason, "KICK");
        
        // Spieler kicken
        SetTimerEx("DelayedKick", 1000, false, "i", playerid);
    }
    else if(punishment_type == PUNISHMENT_BAN)
    {
        format(msg, sizeof(msg), "[ANTI-CHEAT] Gebannt wegen: %s", reason);
        SendClientMessage(playerid, COLOR_RED, msg);
        SendClientMessageToAll(COLOR_RED, sprintf("[ANTI-CHEAT] %s wurde gebannt (Grund: %s)", SpielerInfo[playerid][sName], reason));
        
        // Loggen
        format(details, sizeof(details), "BAN: %s - Spieler: %s", reason, SpielerInfo[playerid][sName]);
        LogCheatIncident(playerid, reason, "BAN");
        
        // Spieler bannen (verzoegert, damit die Meldung noch ankommt)
        SetTimerEx("DelayedBan", 1000, false, "i", playerid);
    }
    else if(punishment_type == PUNISHMENT_JAIL)
    {
        format(msg, sizeof(msg), "[ANTI-CHEAT] In den Knast gesteckt wegen: %s", reason);
        SendClientMessage(playerid, COLOR_RED, msg);
        
        // Loggen
        format(details, sizeof(details), "JAIL: %s - Spieler: %s", reason, SpielerInfo[playerid][sName]);
        LogCheatIncident(playerid, reason, "JAIL");
        
        // Spieler ins Gefängnis
        SpielerInfo[playerid][sKnast] = 300; // 5 Minuten
    }
    else if(punishment_type == PUNISHMENT_MONEY_RESET)
    {
        ResetPlayerMoney(playerid);
        format(msg, sizeof(msg), "[ANTI-CHEAT] Geld zurückgesetzt wegen: %s", reason);
        SendClientMessage(playerid, COLOR_RED, msg);
        
        // Loggen
        format(details, sizeof(details), "MONEY_RESET: %s - Spieler: %s", reason, SpielerInfo[playerid][sName]);
        LogCheatIncident(playerid, reason, "MONEY_RESET");
    }
    
    // Callback aufrufen
    OnPlayerPunished(playerid, reason, punishment_type);
    
    return 1;
}

// Verzögerter Kick
public DelayedKick(playerid)
{
    // Hat der Spieler schon verlassen, darf nicht der Nachfolger mit derselben ID gekickt werden
    if(PlayerPunished[playerid]) Kick(playerid);
    return 1;
}

public DelayedBan(playerid)
{
    if(PlayerPunished[playerid]) Ban(playerid);
    return 1;
}

// Cheat-Vorfall loggen
stock LogCheatIncident(playerid, reason[], action[])
{
    new query[512];
    mysql_format(sqlHandle, query, sizeof(query), 
        "INSERT INTO `anti_cheat_logs` (`player_name`, `reason`, `action`, `ip`, `timestamp`) \
         VALUES ('%e', '%e', '%e', '%e', NOW())",
        SpielerInfo[playerid][sName], reason, action, SpielerInfo[playerid][sIPAdresse]);
    
    mysql_tquery(sqlHandle, query);
    return 1;
}

// Public Callbacks
public OnPlayerCheatDetected(playerid, cheat_type[], details[])
{
    AntiCheatDetections++;
    printf("[ANTI-CHEAT] Cheat erkannt: %s - Spieler: %s - Details: %s", 
            cheat_type, SpielerInfo[playerid][sName], details);
    return 1;
}

public OnPlayerPunished(playerid, reason[], punishment_type)
{
    printf("[ANTI-CHEAT] Spieler bestraft: %s - Grund: %s - Typ: %d", 
            SpielerInfo[playerid][sName], reason, punishment_type);
    return 1;
}

// Admin-Befehle für Anti-Cheat
CMD:anticheat(playerid, params[])
{
    if(SpielerInfo[playerid][sAdmin] < 3)
    {
        SendClientMessage(playerid, COLOR_RED, "[ERROR] Admin Level 3 erforderlich!");
        return 1;
    }
    
    SendClientMessage(playerid, COLOR_BLUE, "=== ANTI-CHEAT SYSTEM ===");
    SendClientMessage(playerid, COLOR_WHITE, "/ac_status - Zeigt Anti-Cheat Status");
    SendClientMessage(playerid, COLOR_WHITE, "/ac_logs - Zeigt Cheat-Logs");
    SendClientMessage(playerid, COLOR_WHITE, "/ac_reload - Lädt Anti-Cheat neu");
    SendClientMessage(playerid, COLOR_WHITE, "/ac_ban [player] - Bannt Spieler wegen Cheat");
    return 1;
}

CMD:ac_status(playerid, params[])
{
    if(SpielerInfo[playerid][sAdmin] < 3) return 0;
    
    new msg[144], lastRun = gettime() - AntiCheatLastRun;
    format(msg, sizeof(msg), "[ANTI-CHEAT] Status: %s | Letzte Prüfung: vor %d Sek. | Spieler: %d | Treffer seit Start: %d",
            (lastRun <= 5) ? ("Aktiv") : ("TIMER STEHT"), lastRun, CountConnectedPlayers(), AntiCheatDetections);
    SendClientMessage(playerid, (lastRun <= 5) ? COLOR_GREEN : COLOR_RED, msg);
    return 1;
}

CMD:ac_logs(playerid, params[])
{
    if(SpielerInfo[playerid][sAdmin] < 4) return 0;
    
    mysql_tquery(sqlHandle, "SELECT `player_name`, `reason`, `action`, DATE_FORMAT(`timestamp`, '%d.%m.%Y %H:%i') AS `zeit` FROM `anti_cheat_logs` ORDER BY `id` DESC LIMIT 10", "OnAntiCheatLogsLoaded", "i", playerid);
    return 1;
}

public OnAntiCheatLogsLoaded(playerid)
{
    new rows, msg[144], name[MAX_PLAYER_NAME + 1], reason[48], action[16], zeit[20];
    cache_get_row_count(rows);
    if(!rows) return SendClientMessage(playerid, COLOR_WHITE, "[ANTI-CHEAT] Keine Einträge vorhanden.");
    
    SendClientMessage(playerid, COLOR_BLUE, "=== ANTI-CHEAT LOGS (letzte 10) ===");
    for(new i = 0; i < rows; i++)
    {
        cache_get_value_name(i, "player_name", name, sizeof(name));
        cache_get_value_name(i, "reason", reason, sizeof(reason));
        cache_get_value_name(i, "action", action, sizeof(action));
        cache_get_value_name(i, "zeit", zeit, sizeof(zeit));
        format(msg, sizeof(msg), "%s | %s | %s | %s", zeit, name, action, reason);
        SendClientMessage(playerid, COLOR_WHITE, msg);
    }
    return 1;
}

CMD:ac_reload(playerid, params[])
{
    if(SpielerInfo[playerid][sAdmin] < 4) return 0;
    
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        PlayerSpeedWarnings[i] = 0;
        PlayerTeleportWarnings[i] = 0;
        AntiCheat_Grace(i);
    }
    AntiCheat_Initialize();
    SendClientMessage(playerid, COLOR_GREEN, "[ANTI-CHEAT] Timer neu gestartet, Verwarnungen zurückgesetzt.");
    return 1;
}

CMD:ac_ban(playerid, params[])
{
    if(SpielerInfo[playerid][sAdmin] < 5) return 0;
    
    new targetid, reason[64];
    if(sscanf(params, "us[64]", targetid, reason))
    {
        SendClientMessage(playerid, COLOR_WHITE, "NUTZE: /ac_ban [playerid] [grund]");
        return 1;
    }
    
    if(!IsPlayerConnected(targetid))
    {
        SendClientMessage(playerid, COLOR_RED, "[ERROR] Spieler nicht online!");
        return 1;
    }
    
    // Spieler bannen
    new msg[256];
    format(msg, sizeof(msg), "[ANTI-CHEAT] %s wurde von Admin %s wegen Cheat gebannt: %s", 
            SpielerInfo[targetid][sName], SpielerInfo[playerid][sName], reason);
    SendClientMessageToAll(COLOR_RED, msg);
    
    // Loggen
    LogCheatIncident(targetid, reason, "ADMIN_BAN");
    
    Ban(targetid);
    return 1;
}

// Geld des Spielers auf den Serverwert zuruecksetzen, ohne die Pruefung zu pausieren.
// Sonst wuerde ein Geld-Cheat den Anti-Cheat jede Sekunde selbst abschalten.
stock AntiCheat_SyncMoney(playerid, money)
{
    PlayerLastMoney[playerid] = money;
    ResetPlayerMoney(playerid);
    return GivePlayerMoney(playerid, money);
}

// Ab hier melden sich alle Server-Funktionen, die Werte aendern, beim Anti-Cheat
stock AC_SetPlayerPos(playerid, Float:x, Float:y, Float:z)
{
    AntiCheat_Grace(playerid);
    return SetPlayerPos(playerid, x, y, z);
}
#define SetPlayerPos AC_SetPlayerPos

stock AC_SetPlayerHealth(playerid, Float:health)
{
    AntiCheat_Grace(playerid);
    return SetPlayerHealth(playerid, health);
}
#define SetPlayerHealth AC_SetPlayerHealth

stock AC_SetPlayerArmour(playerid, Float:armour)
{
    AntiCheat_Grace(playerid);
    return SetPlayerArmour(playerid, armour);
}
#define SetPlayerArmour AC_SetPlayerArmour

stock AC_GivePlayerMoney(playerid, money)
{
    AntiCheat_Grace(playerid);
    return GivePlayerMoney(playerid, money);
}
#define GivePlayerMoney AC_GivePlayerMoney

stock AC_ResetPlayerMoney(playerid)
{
    AntiCheat_Grace(playerid);
    return ResetPlayerMoney(playerid);
}
#define ResetPlayerMoney AC_ResetPlayerMoney

stock AC_PutPlayerInVehicle(playerid, vehicleid, seatid)
{
    AntiCheat_Grace(playerid);
    return PutPlayerInVehicle(playerid, vehicleid, seatid);
}
#define PutPlayerInVehicle AC_PutPlayerInVehicle

stock AC_SetVehiclePos(vehicleid, Float:x, Float:y, Float:z)
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && IsPlayerInVehicle(i, vehicleid)) AntiCheat_Grace(i);
    }
    return SetVehiclePos(vehicleid, x, y, z);
}
#define SetVehiclePos AC_SetVehiclePos

stock AC_GivePlayerWeapon(playerid, WEAPON:weaponid, ammo)
{
    if(0 <= playerid < MAX_PLAYERS && 0 < _:weaponid < 47) PlayerWeaponAllowed[playerid][_:weaponid] = true;
    return GivePlayerWeapon(playerid, weaponid, ammo);
}
#define GivePlayerWeapon AC_GivePlayerWeapon

stock AC_ResetPlayerWeapons(playerid)
{
    if(0 <= playerid < MAX_PLAYERS)
    {
        AntiCheat_ClearWeapons(playerid);
        PlayerWeaponExcused[playerid] = _:GetPlayerWeapon(playerid);
        PlayerWeaponResetTime[playerid] = gettime();
    }
    return ResetPlayerWeapons(playerid);
}
#define ResetPlayerWeapons AC_ResetPlayerWeapons

stock AC_RemovePlayerWeapon(playerid, WEAPON:weaponid)
{
    if(0 <= playerid < MAX_PLAYERS && 0 < _:weaponid < 47)
    {
        PlayerWeaponAllowed[playerid][_:weaponid] = false;
        PlayerWeaponExcused[playerid] = _:GetPlayerWeapon(playerid);
        PlayerWeaponResetTime[playerid] = gettime();
    }
    return RemovePlayerWeapon(playerid, weaponid);
}
#define RemovePlayerWeapon AC_RemovePlayerWeapon
