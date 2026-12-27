<?php
declare(strict_types=1);

require __DIR__ . '/namen.php';
require __DIR__ . '/auth.php';
require __DIR__ . '/daten.php';

ini_set('display_errors', '0');
ini_set('log_errors', '1');

function config(): array
{
    static $config;
    if ($config === null) {
        $datei = dirname(__DIR__) . '/config.php';
        if (!is_file($datei)) {
            throw new RuntimeException('config.php fehlt. Kopiere config.example.php nach config.php.');
        }
        $config = require $datei;
    }
    return $config;
}

function db(): PDO
{
    static $pdo;
    if ($pdo === null) {
        $c = config()['db'];
        $pdo = new PDO(
            "mysql:host={$c['host']};port={$c['port']};dbname={$c['name']};charset=utf8mb4",
            $c['user'],
            $c['pass'],
            [
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                PDO::ATTR_EMULATE_PREPARES => false,
            ]
        );
    }
    return $pdo;
}

function alle(string $sql, array $werte = []): array
{
    $stmt = db()->prepare($sql);
    $stmt->execute($werte);
    return $stmt->fetchAll();
}

function eine(string $sql, array $werte = []): ?array
{
    return alle($sql, $werte)[0] ?? null;
}

function ausfuehren(string $sql, array $werte = []): void
{
    db()->prepare($sql)->execute($werte);
}

function e(mixed $wert): string
{
    return htmlspecialchars((string) $wert, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

function zahl(mixed $wert): string
{
    return number_format((float) $wert, 0, ',', '.');
}

function geld(mixed $wert): string
{
    return zahl($wert) . ' $';
}

function zeitpunkt(int $unix): string
{
    return date('d.m.Y, H:i', $unix) . ' Uhr';
}

function csrf_feld(): string
{
    return '<input type="hidden" name="csrf" value="' . e($_SESSION['csrf']) . '">';
}

function weiter(string $seite): never
{
    header('Location: index.php?seite=' . $seite, true, 303);
    exit;
}

function meldung(string $art, string $text): void
{
    $_SESSION['meldung'] = [$art, $text];
}

function ansicht(string $vorlage, array $daten = [], int $status = 200): never
{
    http_response_code($status);
    $meldung = $_SESSION['meldung'] ?? null;
    unset($_SESSION['meldung']);
    extract($daten);
    ob_start();
    require dirname(__DIR__) . "/views/$vorlage.php";
    $inhalt = ob_get_clean();
    require dirname(__DIR__) . '/views/layout.php';
    exit;
}

function start_anfrage(): void
{
    header("Content-Security-Policy: default-src 'self'; frame-ancestors 'none'; base-uri 'none'; form-action 'self'");
    header('X-Content-Type-Options: nosniff');
    header('Referrer-Policy: same-origin');
    header('Cache-Control: no-store');

    date_default_timezone_set(config()['zeitzone'] ?? 'Europe/Berlin');

    $https = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off')
        || (ueber_tunnel() && ($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '') === 'https');
    ini_set('session.use_strict_mode', '1');
    ini_set('session.gc_maxlifetime', (string) SITZUNG_SEKUNDEN);
    session_name('rosalife_ucp');
    session_set_cookie_params(['path' => '/', 'httponly' => true, 'samesite' => 'Lax', 'secure' => $https]);
    session_start();
    $_SESSION['csrf'] ??= bin2hex(random_bytes(32));
}
