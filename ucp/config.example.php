<?php
// Diese Datei nach config.php kopieren und anpassen. config.php niemals veröffentlichen.
return [
    'db' => [
        'host' => 'samp-db', // aus dem Panel unter „Datenbanken“
        'port' => 3306,
        'name' => 's1_samp',
        'user' => '', // Benutzer aus dem Panel
        'pass' => '',
    ],
    'server_name' => 'RosaLife Reloaded',
    'zeitzone' => 'Europe/Berlin',
    'discord' => 'https://discord.gg/jYSXFctfTT',
    // true, wenn das UCP nur über den Cloudflare-Tunnel erreichbar ist (Pelican). Sonst false.
    'cloudflare_tunnel' => true,
    // Wenn die Seite öffentlich ist, hier die eigenen Seiten verlinken (leer = kein Link).
    'impressum' => '',
    'datenschutz' => '',
];
