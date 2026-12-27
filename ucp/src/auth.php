<?php
declare(strict_types=1);

const SITZUNG_SEKUNDEN = 1800;
const SPERRE_SEKUNDEN = 900;
const MAX_VERSUCHE_ACCOUNT = 5;
const MAX_VERSUCHE_IP = 20;
const BCRYPT_KOSTEN = 12; // wie BCRYPT_COST im Gamemode

function passwort_stimmt(string $eingabe, string $hash): bool
{
    // $2b$ und $2y$ sind dasselbe Verfahren, PHP kennt aber nicht überall $2b$.
    if (str_starts_with($hash, '$2b$')) {
        $hash = '$2y$' . substr($hash, 4);
    }
    if (password_verify($eingabe, $hash)) {
        return true;
    }
    // Der SA-MP-Client schickt Umlaute als Windows-1252, der Browser als UTF-8.
    if (preg_match('/[^\x00-\x7F]/', $eingabe)) {
        $ansi = @iconv('UTF-8', 'Windows-1252', $eingabe);
        return $ansi !== false && password_verify($ansi, $hash);
    }
    return false;
}

function passwort_fingerabdruck(string $hash): string
{
    return hash('sha256', $hash);
}

/** Kommt die Anfrage vom Cloudflare-Tunnel im selben Container? */
function ueber_tunnel(): bool
{
    return (config()['cloudflare_tunnel'] ?? false) && in_array($_SERVER['REMOTE_ADDR'] ?? '', ['127.0.0.1', '::1'], true);
}

function client_ip(): string
{
    if (ueber_tunnel() && filter_var($_SERVER['HTTP_CF_CONNECTING_IP'] ?? '', FILTER_VALIDATE_IP)) {
        return $_SERVER['HTTP_CF_CONNECTING_IP'];
    }
    return $_SERVER['REMOTE_ADDR'] ?? '';
}

function login_gesperrt(string $name): bool
{
    $seit = time() - SPERRE_SEKUNDEN;
    $z = eine(
        'SELECT COUNT(*) AS gesamt, COALESCE(SUM(`name` = ?), 0) AS account
         FROM `ucp_login_versuche` WHERE `ip` = ? AND `zeit` > ?',
        [$name, client_ip(), $seit]
    );
    return $z['gesamt'] >= MAX_VERSUCHE_IP || $z['account'] >= MAX_VERSUCHE_ACCOUNT;
}

function fehlversuch_merken(string $name): void
{
    ausfuehren('DELETE FROM `ucp_login_versuche` WHERE `zeit` < ?', [time() - 86400]);
    ausfuehren(
        'INSERT INTO `ucp_login_versuche` (`name`, `ip`, `zeit`) VALUES (?, ?, ?)',
        [$name, client_ip(), time()]
    );
}

/** Meldet an und gibt null zurück, sonst eine Fehlermeldung. */
function anmelden(string $name, string $passwort): ?string
{
    if (!preg_match('/^.{1,24}$/us', $name) || $passwort === '') {
        return 'Bitte gib deinen Ingame-Namen und dein Passwort ein.';
    }
    if (login_gesperrt($name)) {
        return 'Zu viele Fehlversuche. Bitte warte 15 Minuten und versuche es dann noch einmal.';
    }

    $konto = eine('SELECT `ID`, `Passwort` FROM `accounts` WHERE `Name` = ?', [$name]);
    // Auch ohne Account rechnen, damit die Antwortzeit nicht verrät, ob es den Namen gibt.
    $hash = $konto['Passwort'] ?? '$2y$12$lSzxFYNULh7weMGb8tf0beY1Lkb429nF.umuO/n0O.Q3U6wb1h5x.';
    $richtig = passwort_stimmt($passwort, $hash);

    if (!$konto || !$richtig) {
        fehlversuch_merken($name);
        return 'Name oder Passwort ist falsch.';
    }

    ausfuehren('DELETE FROM `ucp_login_versuche` WHERE `name` = ? AND `ip` = ?', [$name, client_ip()]);
    session_regenerate_id(true);
    $_SESSION['konto'] = (int) $konto['ID'];
    $_SESSION['abdruck'] = passwort_fingerabdruck($konto['Passwort']);
    $_SESSION['zuletzt'] = time();
    $_SESSION['csrf'] = bin2hex(random_bytes(32));
    return null;
}

function abmelden(): void
{
    $_SESSION = ['csrf' => bin2hex(random_bytes(32))];
    session_regenerate_id(true);
}

/** Account der laufenden Sitzung oder null. */
function angemeldet(): ?array
{
    if (!isset($_SESSION['konto'])) {
        return null;
    }
    $konto = eine('SELECT * FROM `accounts` WHERE `ID` = ?', [$_SESSION['konto']]);
    $gueltig = $konto
        && time() - $_SESSION['zuletzt'] <= SITZUNG_SEKUNDEN
        // Nach einer Passwortänderung enden alle anderen Sitzungen.
        && hash_equals($_SESSION['abdruck'], passwort_fingerabdruck($konto['Passwort']));
    if (!$gueltig) {
        abmelden();
        meldung('info', 'Deine Sitzung ist abgelaufen. Bitte melde dich neu an.');
        return null;
    }
    $_SESSION['zuletzt'] = time();
    return $konto;
}

/** Prüft das aktuelle Passwort, mit derselben Sperre wie beim Anmelden. */
function aktuelles_passwort_pruefen(array $konto, string $eingabe): ?string
{
    if (login_gesperrt($konto['Name'])) {
        return 'Zu viele Fehlversuche. Bitte warte 15 Minuten.';
    }
    if (!passwort_stimmt($eingabe, $konto['Passwort'])) {
        fehlversuch_merken($konto['Name']);
        return 'Dein aktuelles Passwort ist falsch.';
    }
    return null;
}

function passwort_aendern(array $konto, string $aktuell, string $neu, string $wiederholt): ?string
{
    if ($fehler = aktuelles_passwort_pruefen($konto, $aktuell)) {
        return $fehler;
    }
    if (!preg_match('/^[\x20-\x7E]{8,24}$/D', $neu)) {
        return 'Das neue Passwort braucht 8 bis 24 Zeichen, ohne Umlaute, damit es auch ingame funktioniert.';
    }
    if ($neu !== $wiederholt) {
        return 'Die beiden neuen Passwörter stimmen nicht überein.';
    }
    $hash = password_hash($neu, PASSWORD_BCRYPT, ['cost' => BCRYPT_KOSTEN]);
    ausfuehren('UPDATE `accounts` SET `Passwort` = ? WHERE `ID` = ?', [$hash, $konto['ID']]);
    session_regenerate_id(true);
    $_SESSION['abdruck'] = passwort_fingerabdruck($hash);
    return null;
}

function email_aendern(array $konto, string $aktuell, string $email): ?string
{
    if ($fehler = aktuelles_passwort_pruefen($konto, $aktuell)) {
        return $fehler;
    }
    if (strlen($email) > 64 || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        return 'Bitte gib eine gültige E-Mail-Adresse mit höchstens 64 Zeichen ein.';
    }
    $domain = substr(strrchr($email, '@'), 1);
    if (eine('SELECT 1 FROM `email_blacklist` WHERE `name` = ?', [$domain])) {
        return 'Dieser E-Mail-Anbieter ist auf dem Server gesperrt.';
    }
    ausfuehren(
        'UPDATE `accounts` SET `EMail` = ?, `is_email_verified` = 0 WHERE `ID` = ?',
        [$email, $konto['ID']]
    );
    return null;
}
