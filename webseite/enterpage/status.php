<?php
/**
 * Fragt den Spielserver über das SA-MP-Query-Protokoll ab (Opcode "i").
 * Liefert ['spieler' => int, 'plaetze' => int] oder null, wenn keine Antwort kommt.
 */
function server_abfragen(string $adresse, int $port): ?array
{
    $ip = gethostbyname($adresse);
    if (!filter_var($ip, FILTER_VALIDATE_IP, FILTER_FLAG_IPV4) || !function_exists('stream_socket_client')) {
        return null;
    }
    $verbindung = @stream_socket_client("udp://$ip:$port", $nr, $text, 1);
    if (!$verbindung) {
        return null;
    }
    stream_set_timeout($verbindung, 1);
    $kopf = 'SAMP' . inet_pton($ip) . pack('v', $port) . 'i';
    $antwort = '';
    // UDP darf Pakete verlieren, darum ein zweiter Versuch.
    for ($versuch = 0; $versuch < 2 && $antwort === ''; $versuch++) {
        @fwrite($verbindung, $kopf);
        $antwort = (string) @fread($verbindung, 2048);
    }
    fclose($verbindung);
    // Aufbau: 11 Byte Kopf, 1 Byte Passwort ja/nein, je 2 Byte Spieler und Plätze.
    if (strlen($antwort) < 16 || strncmp($antwort, $kopf, 11) !== 0) {
        return null;
    }
    return unpack('vspieler/vplaetze', substr($antwort, 12, 4));
}

/** Wie server_abfragen, merkt sich das Ergebnis aber 30 Sekunden, damit viele Besucher den Server nicht belasten. */
function server_status(string $adresse, int $port): ?array
{
    $datei = sys_get_temp_dir() . '/rosalife-status-' . md5("$adresse:$port") . '.json';
    if (@filemtime($datei) > time() - 30) {
        $gemerkt = json_decode((string) @file_get_contents($datei), true);
        return isset($gemerkt['spieler'], $gemerkt['plaetze']) ? $gemerkt : null;
    }
    $status = server_abfragen($adresse, $port);
    @file_put_contents($datei, json_encode($status), LOCK_EX);
    return $status;
}
