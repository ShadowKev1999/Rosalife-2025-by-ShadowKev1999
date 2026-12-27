# Enterpage

Öffentliche Startseite mit der Anleitung, wie Spieler auf den Server kommen. Sie braucht PHP ab 7.4 und keine Datenbank.

## Hochladen
Den Inhalt dieses Ordners in das Web-Verzeichnis der Domain laden, bei vielen Anbietern heißt es `htdocs` oder `public_html`.

## Auf dem eigenen PC ansehen
Im Hauptordner des Projekts ausführen und dann http://localhost:8099 öffnen:

    C:\xampp\php\php.exe -S localhost:8099 -t enterpage

## Ändern
- Adresse, Port, UCP, Discord, Impressum und Datenschutz stehen in `config.php`. Leere Links erscheinen nicht auf der Seite.
- Nach einem neuen Build des Launchers die `Rosalife-Launcher.exe` erneut nach `downloads/` kopieren.
- Zeigt die Seite keinen Status, obwohl der Server läuft, sperrt der Webspace vermutlich ausgehendes UDP. Der Rest der Seite funktioniert trotzdem.
