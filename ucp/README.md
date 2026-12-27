# Rosalife UCP

Webseite, auf der sich Spieler mit Ingame-Name und Ingame-Passwort anmelden. Sie sehen Geld, Level, Fraktion,
Gruppe, Fahrzeuge, Besitz, Lizenzen, Verwarnungen und ihre letzten Anmeldungen und können Passwort und E-Mail ändern.
Das UCP nutzt dieselbe Datenbank wie der Server. Am Gamemode ist nichts zu ändern.

Es läuft im selben Pelican-Container wie der Spielserver. Ein Cloudflare-Tunnel verbindet es mit
https://ucp.rosalife.eu. Offene Ports und ein eigenes Zertifikat sind dafür nicht nötig.

## 1. Datenbank

1. Backup machen und `sql/ucp.sql` importieren. Das legt nur die Tabelle `ucp_login_versuche` an.
   Bei einer älteren Datenbank vorher `database/schema_fix.sql` importieren.
2. In `config.php` das Datenbank-Passwort aus dem Panel eintragen. Host, Port, Datenbank und Benutzer stehen schon drin.
   Fehlt die Datei, `config.example.php` nach `config.php` kopieren.

Das UCP nutzt damit denselben Datenbankbenutzer wie der Spielserver. Wer Admin-Zugriff auf MySQL hat, kann ihm mit
`sql/ucp_benutzer.sql` einen eigenen Benutzer geben, der an Accounts nur Passwort und E-Mail ändern darf.

## 2. Cloudflare-Tunnel

1. Im Cloudflare-Dashboard unter Zero Trust bei den Tunneln einen neuen Tunnel (Typ „Cloudflared“) anlegen.
2. Aus dem angezeigten Installationsbefehl nur das lange Token kopieren und in eine neue Datei `ucp/tunnel-token.txt`
   einfügen. Das Token ist geheim wie ein Passwort.
3. Beim Tunnel als öffentlichen Hostnamen `ucp.rosalife.eu` eintragen, Dienst: `http://127.0.0.1:8080`.
   Cloudflare legt den DNS-Eintrag selbst an. Ein vorhandener Eintrag `ucp` muss vorher gelöscht werden.

## 3. Auf den Server

1. Den Ordner `ucp` nach `/home/container/ucp` hochladen.
2. Im Panel den Startbefehl von `./omp-server` auf `bash ucp/start_linux.sh` ändern. Das kann je nach Panel nur dessen
   Admin.
3. Server neu starten. Beim ersten Start lädt das Skript FrankenPHP (Webserver mit PHP, 182 MB) und cloudflared (41 MB)
   von GitHub nach `ucp/laufzeit` und prüft die Prüfsummen. Dafür rund 250 MB Speicherplatz einplanen, für den
   Betrieb zusätzlichen Arbeitsspeicher.

Fehlt `config.php` oder scheitert etwas am UCP, startet der Spielserver trotzdem. In der Konsole stehen Zeilen mit `[UCP]`.

## Gut zu wissen

- Das Skript ist für x86_64-Server (Intel/AMD), nicht für ARM.
- Der Server speichert Spielstände beim Verlassen. Wer gerade spielt, sieht im UCP den letzten gespeicherten Stand.
- Nach 5 falschen Passwörtern ist der Account für diese IP-Adresse 15 Minuten gesperrt, nach 20 die ganze IP-Adresse.
- `cloudflare_tunnel` in `config.php` nur dann auf `true` lassen, wenn das UCP allein über den Tunnel erreichbar ist.
- Fehlermeldungen stehen in `webserver.log` und `tunnel.log` im Ordner `ucp`, nicht auf der Seite.
