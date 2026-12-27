<?php
// Alles, was sich ändern kann, steht nur hier. Die Seite ist öffentlich: keine Passwörter eintragen.
// Leere Links ('') werden auf der Seite nicht angezeigt.
return [
    'server_name' => 'RosaLife Reloaded',
    'adresse' => 'samp.rosalife.eu',
    'port' => 7777,

    // Nur ändern, wenn die Seite den Status nicht anzeigt, obwohl der Server läuft.
    // Läuft sie auf demselben Rechner wie der Spielserver, hilft oft '127.0.0.1'.
    'status_adresse' => '',

    // Datei im Ordner downloads/. Leer lassen, um den Launcher nicht anzubieten.
    'launcher' => 'Rosalife-Launcher.exe',

    'ucp' => '',         // z. B. 'https://ucp.rosalife.eu', sobald es online ist
    'discord' => '',     // Einladung ohne Ablaufdatum, z. B. 'https://discord.gg/...'
    'impressum' => '',
    'datenschutz' => '',
];
