# Rosalife-Launcher

`Rosalife-Launcher.exe` ist die einzige Datei, die die Spieler brauchen. Sie läuft ohne Installation unter Windows 10 und 11.

## Was die Spieler brauchen
- GTA San Andreas (PC-Version mit `gta_sa.exe`)
- open.mp (https://open.mp) oder SA-MP 0.3.7. Fehlt beides, bietet der Launcher die Seite von open.mp an.

## Adresse oder UCP ändern
1. `src/Einstellungen.cs` öffnen und den Wert ändern. Für den UCP-Knopf bei `UcpAdresse` die Adresse eintragen, sobald das UCP online ist.
2. `bauen.cmd` doppelklicken.
3. Die neue `Rosalife-Launcher.exe` an die Spieler geben.

Trag hier niemals Passwörter ein, denn der Launcher geht an alle Spieler.

## Warnung von Windows
Die Datei ist nicht signiert. Windows kann beim ersten Start „Der Computer wurde durch Windows geschützt“ anzeigen.
Weiter geht es über „Weitere Informationen“ und „Trotzdem ausführen“.
