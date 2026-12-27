<?php
declare(strict_types=1);

require dirname(__DIR__) . '/src/bootstrap.php';

/** Textfeld aus dem Formular; Arrays und Fehlendes werden zu ''. */
function feld(string $name): string
{
    $wert = $_POST[$name] ?? '';
    return is_string($wert) ? $wert : '';
}

try {
    start_anfrage();
    $seite = is_string($_GET['seite'] ?? null) ? $_GET['seite'] : 'uebersicht';
    $post = $_SERVER['REQUEST_METHOD'] === 'POST';

    if ($post && !hash_equals($_SESSION['csrf'], feld('csrf'))) {
        meldung('fehler', 'Das Formular war abgelaufen. Bitte versuche es noch einmal.');
        weiter($seite === 'sicherheit' ? 'sicherheit' : 'login');
    }

    $konto = angemeldet();

    if ($seite === 'login') {
        if ($konto) {
            weiter('uebersicht');
        }
        $fehler = null;
        if ($post) {
            $fehler = anmelden(trim(feld('name')), feld('passwort'));
            if ($fehler === null) {
                weiter('uebersicht');
            }
        }
        ansicht('login', ['konto' => null, 'seite' => $seite, 'fehler' => $fehler, 'name' => feld('name'), 'zahlen' => server_zahlen()], $fehler ? 422 : 200);
    }

    if (!$konto) {
        weiter('login');
    }

    $daten = ['konto' => $konto, 'seite' => $seite];

    switch ($seite) {
        case 'abmelden':
            if ($post) {
                abmelden();
                meldung('info', 'Du bist abgemeldet.');
                weiter('login');
            }
            weiter('uebersicht');

        case 'uebersicht':
            ansicht('uebersicht', $daten + [
                'sperre' => sperre($konto['Name']),
                'vip' => vip_bis($konto['Name']),
                'rang' => rangnamen('fraktion', (int) $konto['Fraktion'])[$konto['Rank']] ?? 'Kein Rang',
                'online' => spieler_online(),
            ]);

        case 'profil':
            ansicht('profil', $daten + [
                'titel' => titel((int) $konto['ID']),
                'verwarnungen' => verwarnungen($konto['Name']),
            ]);

        case 'fahrzeuge':
            ansicht('fahrzeuge', $daten + ['fahrzeuge' => fahrzeuge($konto['Name'])]);

        case 'besitz':
            ansicht('besitz', $daten + ['besitz' => besitz($konto)]);

        case 'fraktion':
            $id = (int) $konto['Fraktion'];
            $ansicht = ['titel' => fraktion_name($id), 'leer' => 'Du bist in keiner Fraktion.', 'mitglieder' => [], 'raenge' => [], 'kasse' => null];
            if ($id > 0) {
                $ansicht['mitglieder'] = mitglieder('Fraktion', 'Rank', 'Leader', $id);
                $ansicht['raenge'] = rangnamen('fraktion', $id);
                if ($konto['Leader'] == $id) {
                    $ansicht['kasse'] = eine('SELECT `Kasse` FROM `frakinfos` WHERE `FID` = ?', [$id])['Kasse'] ?? null;
                }
            }
            ansicht('mitglieder', $daten + $ansicht);

        case 'gruppe':
            $id = (int) $konto['Gruppe'];
            $gruppe = $id > 0 ? eine('SELECT `Name`, `Kasse` FROM `gruppen` WHERE `ID` = ?', [$id]) : null;
            ansicht('mitglieder', $daten + [
                'titel' => $gruppe['Name'] ?? 'Gruppe',
                'leer' => 'Du bist in keiner Gruppe.',
                'mitglieder' => $gruppe ? mitglieder('Gruppe', 'GRank', 'GLeader', $id) : [],
                'raenge' => $gruppe ? rangnamen('gruppe', $id) : [],
                'kasse' => $gruppe && $konto['GLeader'] > 0 ? $gruppe['Kasse'] : null,
            ]);

        case 'sicherheit':
            if ($post) {
                if (feld('aktion') === 'passwort') {
                    $fehler = passwort_aendern($konto, feld('aktuell'), feld('neu'), feld('wiederholt'));
                    $erfolg = 'Dein Passwort ist geändert. Es gilt ab sofort auch ingame.';
                } else {
                    $fehler = email_aendern($konto, feld('aktuell'), trim(feld('email')));
                    $erfolg = 'Deine E-Mail-Adresse ist geändert.';
                }
                meldung($fehler ? 'fehler' : 'erfolg', $fehler ?? $erfolg);
                weiter('sicherheit');
            }
            ansicht('sicherheit', $daten + ['anmeldungen' => anmeldungen((int) $konto['ID'])]);

        default:
            ansicht('fehler', $daten + ['titel' => 'Seite nicht gefunden', 'text' => 'Diese Seite gibt es nicht.'], 404);
    }
} catch (Throwable $fehler) {
    // Einzelheiten nur ins Server-Log, nie an Besucher.
    error_log('UCP: ' . $fehler);
    while (ob_get_level() > 0) {
        ob_end_clean();
    }
    http_response_code(500);
    header('Content-Type: text/html; charset=utf-8');
    echo '<!doctype html><html lang="de"><meta charset="utf-8"><title>Störung</title>'
        . '<link rel="stylesheet" href="assets/style.css"><main class="stoerung"><h1>Das UCP ist gerade nicht erreichbar</h1>'
        . '<p>Bitte versuche es in ein paar Minuten noch einmal.</p></main></html>';
}
