<?php
declare(strict_types=1);

function fraktion_name(int $id): string
{
    return FRAKTIONEN[$id] ?? 'Keine Fraktion';
}

function job_name(int $id): string
{
    return JOBS[$id] ?? 'Unbekannt';
}

function fahrzeug_name(int $modell): string
{
    static $namen;
    $namen ??= require __DIR__ . '/fahrzeugnamen.php';
    return $namen[$modell - 400] ?? "Modell $modell";
}

/** Rangnamen 1 bis 7 einer Fraktion oder Gruppe, mit "Rang n" als Ersatz. */
function rangnamen(string $tabelle, int $id): array
{
    [$tabelle, $spalte] = $tabelle === 'gruppe' ? ['grangnamen', 'gid'] : ['rangnamen', 'frakid'];
    $zeile = eine("SELECT * FROM `$tabelle` WHERE `$spalte` = ?", [$id]) ?? [];
    $namen = [0 => 'Kein Rang'];
    for ($i = 1; $i <= 7; $i++) {
        $namen[$i] = ($zeile[(string) $i] ?? '') !== '' ? $zeile[(string) $i] : "Rang $i";
    }
    return $namen;
}

/**
 * Der Gamemode setzt Online nach einem Absturz nicht zurück.
 * Deshalb zählt nur, wer in den letzten 24 Stunden verbunden war.
 */
const ONLINE_BEDINGUNG = '`Online` = 1 AND `Connected` > NOW() - INTERVAL 1 DAY';

function server_zahlen(): array
{
    return eine('SELECT COUNT(*) AS spieler, COALESCE(SUM(' . ONLINE_BEDINGUNG . '), 0) AS online FROM `accounts`');
}

function spieler_online(): array
{
    return alle('SELECT `Name`, `Level`, `Fraktion`, `Admin` FROM `accounts` WHERE ' . ONLINE_BEDINGUNG . ' ORDER BY `Name`');
}

function sperre(string $name): ?array
{
    $ban = eine('SELECT `Teammitglied`, `Bangrund`, `Datum`, `Uhrzeit` FROM `accbans` WHERE `Name` = ?', [$name]);
    if ($ban) {
        return $ban + ['bis' => null];
    }
    return eine(
        'SELECT `Teammitglied`, `Bangrund`, `Datum`, `Uhrzeit`, `serv_Data` AS bis
         FROM `timebans` WHERE `Name` = ? AND `serv_Data` > ?',
        [$name, time()]
    );
}

function verwarnungen(string $name): array
{
    return alle(
        'SELECT `Teammitglied`, `Warngrund`, `Datum`, `Uhrzeit` FROM `accwarns` WHERE `Name` = ? ORDER BY `id` DESC',
        [$name]
    );
}

function vip_bis(string $name): ?int
{
    $vip = eine('SELECT `serv_Data` FROM `vip` WHERE `Name` = ? AND `serv_Data` > ?', [$name, time()]);
    return $vip ? (int) $vip['serv_Data'] : null;
}

function titel(int $id): array
{
    $ids = array_column(
        alle('SELECT `titleId` FROM `player_titles` WHERE `user_id` = ? AND `status` = 1 ORDER BY `titleId`', [$id]),
        'titleId'
    );
    return array_values(array_intersect_key(TITEL, array_flip($ids)));
}

function fahrzeuge(string $name): array
{
    return alle(
        'SELECT `ID`, `ModelID`, `Kennzeichen`, `Kilometer`, `Preis`, `Garage`, `Abgeschleppt`, `Parkkralle`
         FROM `vehicles` WHERE `Besitzer` = ? ORDER BY `ID`',
        [$name]
    );
}

function fahrzeug_status(array $f): array
{
    return match (true) {
        $f['Abgeschleppt'] > 0 => ['schlecht', 'Abgeschleppt'],
        $f['Parkkralle'] > 0 => ['schlecht', 'Parkkralle'],
        $f['Garage'] > 0 => ['gut', 'In der Garage'],
        default => ['gut', 'Draußen geparkt'],
    };
}

/** Eigentum und Mietobjekte. Kassen gibt es nur, wenn der Spieler wirklich als Besitzer eingetragen ist. */
function besitz(array $konto): array
{
    $liste = [];
    $hinzu = function (string $tabelle, int $id, callable $eintrag) use (&$liste): void {
        if ($id > 0 && ($zeile = eine("SELECT * FROM `$tabelle` WHERE `ID` = ?", [$id]))) {
            $liste[] = $eintrag($zeile);
        }
    };
    $eigen = fn(array $z): bool => mb_strtolower($z['Besitzer']) === mb_strtolower($konto['Name']);
    $haustyp = fn(array $z): string => HAUSTYPEN[$z['Typ']] ?? 'Haus';
    $schloss = fn(array $z): string => $z['Locked'] ? 'Abgeschlossen' : 'Offen';

    $hinzu('hauser', (int) $konto['Haus'], fn($z) => [
        $haustyp($z) . " Nr. {$z['ID']}", 'Eigentum',
        ['Kaufpreis' => geld($z['Preis']), 'Tür' => $schloss($z), 'Miete' => $z['Mietbar'] ? geld($z['Miete']) : 'Nicht vermietet'],
    ]);
    $hinzu('hauser', (int) $konto['Mieter'], fn($z) => [
        $haustyp($z) . " Nr. {$z['ID']}", 'Gemietet',
        ['Vermieter' => $z['Besitzer'] ?: 'Staat', 'Miete' => geld($z['Miete'])],
    ]);
    $hinzu('hauser', (int) $konto['Gruppenhaus'], fn($z) => [
        $haustyp($z) . " Nr. {$z['ID']}", 'Gruppenhaus', ['Tür' => $schloss($z)],
    ]);
    $hinzu('garagen', (int) $konto['Garage'], fn($z) => [
        "Garage Nr. {$z['ID']}", 'Eigentum',
        ['Kaufpreis' => geld($z['Preis']), 'Tor' => $schloss($z), 'Miete' => $z['Mietbar'] ? geld($z['Miete']) : 'Nicht vermietet'],
    ]);
    $hinzu('garagen', (int) $konto['GMieter'], fn($z) => [
        "Garage Nr. {$z['ID']}", 'Gemietet',
        ['Vermieter' => $z['Besitzer'] ?: 'Staat', 'Miete' => geld($z['Miete'])],
    ]);
    foreach (['tankstellen' => ['Tankstelle', 'Tankstelle'], 'ammunation' => ['Ammunation', 'Ammu-Nation'], 'stores' => ['Store', '24/7-Shop']] as $tabelle => [$spalte, $bezeichnung]) {
        $hinzu($tabelle, (int) $konto[$spalte], fn($z) => [
            "$bezeichnung Nr. {$z['ID']}", 'Geschäft',
            ['Kaufpreis' => geld($z['Preis'])] + ($eigen($z) ? ['Kasse' => geld($z['Kasse'])] : []),
        ]);
    }
    return $liste;
}

function mitglieder(string $spalte, string $rangspalte, string $leiterspalte, int $id): array
{
    return alle(
        "SELECT `Name`, `Level`, `$rangspalte` AS rang, `$leiterspalte` AS leiter, `Connected`,
                (" . ONLINE_BEDINGUNG . ") AS online
         FROM `accounts` WHERE `$spalte` = ? ORDER BY online DESC, rang DESC, `Name`",
        [$id]
    );
}

function anmeldungen(int $id): array
{
    return alle(
        'SELECT `ip`, UNIX_TIMESTAMP(`timestamp`) AS zeit FROM `player_protocol`
         WHERE `userId` = ? ORDER BY `id` DESC LIMIT 20',
        [$id]
    );
}
