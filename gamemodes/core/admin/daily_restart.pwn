/*
 * Rosalife 2025 - Täglicher automatischer Neustart um 5 Uhr
 * Erstellt von ShadowKev1999
 *
 * Um 05:00 Uhr beginnt der Countdown (DAILY_RESTART_WARNUNG Minuten), danach speichert
 * RestartServerTimer (core/admin/server_restart.pwn) alles und startet den Server neu.
 */

#define DAILY_RESTART_WARNUNG 2 // Minuten Vorwarnzeit

// Globale Variablen
new bool:DailyRestartActive = false;
new DailyRestartHour = 5; // 5 Uhr morgens
new DailyRestartLastDay = 0; // Tag des Jahres der letzten Auslösung, damit ein Abbruch bis morgen gilt

// Prüfung alle 30 Sekunden, damit die Minute xx:00 sicher getroffen wird
task DailyRestartCheck[30000]()
{
    new hour, minute, second;
    gettime(hour, minute, second);
    if(hour != DailyRestartHour || minute != 0) return 1;

    new year, month, day;
    new today = getdate(year, month, day);
    if(today == DailyRestartLastDay) return 1;
    DailyRestartLastDay = today;

    if(!TriggerDailyRestart()) printf("[DAILY-RESTART] Übersprungen, es läuft bereits ein Neustart.");
    return 1;
}

// Startet den Countdown. Gibt 0 zurück, wenn bereits ein Neustart läuft.
stock TriggerDailyRestart()
{
    if(GMX_Data[restartActive]) return 0;

    DailyRestartActive = true;
    printf("[DAILY-RESTART] Täglicher Neustart wird in %d Minuten ausgeführt.", DAILY_RESTART_WARNUNG);

    SendClientMessageToAll(-1, "{FFFF00}TÄGLICHER RESTART: {FFFFFF}Der Server wird in %i Minuten neugestartet!", DAILY_RESTART_WARNUNG);
    SendClientMessageToAll(-1, "{FFFF00}TÄGLICHER RESTART: {FFFFFF}Alle Daten werden gespeichert. Beende bitte sämtliche Tätigkeiten.");

    GMX_Data[restartActive] = true;
    GMX_Data[restartTime] = DAILY_RESTART_WARNUNG;
    GMX_Data[pendingRestartTime] = DAILY_RESTART_WARNUNG;
    format(GMX_Data[restartAdmin], MAX_PLAYER_NAME, "System");
    GMX_Data[restartTimer] = Timer:SetTimer("RestartServerTimer", 60000, true);
    return 1;
}

// Status des täglichen Neustarts abfragen (auch nach /cancelrestart korrekt)
stock bool:IsDailyRestartActive()
{
    return DailyRestartActive && GMX_Data[restartActive];
}

// Zeit des täglichen Neustarts setzen (gilt bis zum nächsten Serverstart)
stock SetDailyRestartHour(hour)
{
    if(hour < 0 || hour > 23) return 0;

    DailyRestartHour = hour;
    DailyRestartLastDay = 0;
    printf("[DAILY-RESTART] Täglicher Neustart wurde auf %02d:00 Uhr gesetzt.", hour);
    return 1;
}

DailyRestart_OnDialogResponse(playerid, dialogid, response)
{
    if(dialogid != DIALOG_ADMIN_DAILY_RESTART || !response) return 1;
    if(SpielerInfo[playerid][sAdmin] < 5) return 1;

    if(!TriggerDailyRestart()) SendClientMessage(playerid, COLOR_ERRORTEXT, "Der Server wird aktuell bereits neugestartet (Zum Abbruch /cancelrestart).");
    return 1;
}
