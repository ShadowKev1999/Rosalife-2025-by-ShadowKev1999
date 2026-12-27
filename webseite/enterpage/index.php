<?php
require __DIR__ . '/status.php';
$c = require __DIR__ . '/config.php';

function e($text): string
{
    return htmlspecialchars((string) $text, ENT_QUOTES, 'UTF-8');
}

header('Content-Type: text/html; charset=utf-8');
$ziel = $c['adresse'] . ':' . $c['port'];
$status = server_status($c['status_adresse'] ?: $c['adresse'], (int) $c['port']);
$launcher = $c['launcher'] !== '' && is_file(__DIR__ . '/downloads/' . $c['launcher']) ? 'downloads/' . rawurlencode($c['launcher']) : '';
$oben = array_filter(['UCP' => $c['ucp'], 'Discord' => $c['discord']]);
$unten = array_filter(['Impressum' => $c['impressum'], 'Datenschutz' => $c['datenschutz']]);
?>
<!doctype html>
<html lang="de">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><?= e($c['server_name']) ?>: So kommst du auf den Server</title>
<meta name="description" content="Deutscher Reallife-Server für GTA San Andreas. Anleitung vom Download bis zum ersten Spawn. Adresse: <?= e($ziel) ?>">
<link rel="stylesheet" href="assets/style.css">
<link rel="icon" href="assets/icon.svg" type="image/svg+xml">
</head>
<body>
<div class="ankunft">
  <header>
    <nav aria-label="Hauptmenü">
      <a href="#anleitung">Anleitung</a>
      <a href="#hilfe">Hilfe</a>
      <?php foreach ($oben as $text => $url): ?><a href="<?= e($url) ?>" rel="noopener"><?= e($text) ?></a><?php endforeach ?>
    </nav>
    <div class="begruessung">
      <h1><?= e($c['server_name']) ?></h1>
      <p>Deutsches Reallife in San Andreas: Such dir einen Job, kauf dir ein Haus und schließ dich einer Fraktion an.</p>
      <div class="ortsschild">
        <span>Serveradresse</span>
        <strong id="adresse"><?= e($c['adresse']) ?><wbr>:<?= e($c['port']) ?></strong>
      </div>
      <div class="knoepfe">
        <a class="knopf" href="#anleitung">So kommst du drauf</a>
        <button class="knopf zweit" id="kopieren" type="button" hidden>Adresse kopieren</button>
      </div>
      <p class="status" role="status">
        <?php if ($status): ?><i class="an"></i>Server online, <?= (int) $status['spieler'] ?> von <?= (int) $status['plaetze'] ?> Plätzen belegt
        <?php else: ?><i></i>Der Serverstatus ist gerade nicht abrufbar<?php endif ?>
      </p>
    </div>
  </header>
  <img src="assets/stadt.svg" alt="">
</div>

<main>
  <section id="anleitung">
    <h2>In fünf Schritten auf den Server</h2>
    <ol class="schritte">
      <li>
        <h3>GTA San Andreas bereithalten</h3>
        <p>Du brauchst das originale GTA San Andreas für den PC in <b>Version 1.0</b>. Die Definitive Edition und die Handyversion funktionieren nicht.</p>
        <p>Die Fassungen von Steam und aus dem Rockstar Launcher sind neuer als 1.0 und müssen erst zurückgestuft werden. Wie das geht, steht <a href="https://open.mp/docs/client/CommonClientIssues" rel="noopener">auf der Hilfeseite von open.mp</a> (Englisch).</p>
      </li>
      <li>
        <h3>open.mp installieren</h3>
        <p>open.mp ist das kostenlose Programm, das GTA mit unserem Server verbindet. SA-MP musst du nicht zusätzlich installieren.</p>
        <p><a class="knopf" href="https://open.mp/downloads/launcher" rel="noopener">open.mp herunterladen</a></p>
        <p>Öffne danach open.mp und wähle in den Einstellungen den Ordner aus, in dem deine <code>gta_sa.exe</code> liegt.</p>
      </li>
      <li>
        <h3>Spielernamen festlegen</h3>
        <p>Trag deinen Namen in open.mp oben bei „Nickname“ ein. Er wird zu deinem Account, also nimm beim nächsten Mal wieder denselben.</p>
        <p>Erlaubt sind 3 bis 20 Zeichen: Buchstaben ohne Umlaute, Ziffern und der Unterstrich. Mit Clan-Tags in eckigen Klammern wirst du vom Server geworfen.</p>
      </li>
      <li>
        <h3>Verbinden</h3>
        <p><a class="knopf" href="omp://<?= e($ziel) ?>">Mit open.mp verbinden</a></p>
        <p>Der Knopf öffnet open.mp mit unserem Server. Passiert nichts, klick in open.mp auf „Server hinzufügen“, gib <code><?= e($ziel) ?></code> ein und starte den Server aus deinen Favoriten.</p>
        <?php if ($launcher): ?>
        <div class="launcher">
          <h4>Lieber mit unserem Launcher?</h4>
          <p>Der Rosalife-Launcher kennt die Adresse schon: Namen eintragen, „Spielen“ drücken. Er läuft ohne Installation unter Windows 10 und 11, open.mp brauchst du trotzdem.</p>
          <p><a href="<?= e($launcher) ?>" download>Rosalife-Launcher herunterladen</a></p>
        </div>
        <?php endif ?>
      </li>
      <li>
        <h3>Account anlegen</h3>
        <p>Beim ersten Besuch fragt dich der Server nach vier Dingen:</p>
        <ul>
          <li>ein Passwort mit 8 bis 24 Zeichen, das du sonst nirgends benutzt</li>
          <li>deine E-Mail-Adresse mit höchstens 31 Zeichen</li>
          <li>dein Geburtsdatum im Format TT.MM.JJJJ</li>
          <li>das Geschlecht deiner Spielfigur</li>
        </ul>
        <p>Danach geht es los.</p>
      </li>
    </ol>
  </section>

  <section class="befehle">
    <h2>Deine ersten Befehle</h2>
    <p>Mit der Taste <kbd>T</kbd> öffnest du den Chat. Dort gibst du Befehle ein.</p>
    <dl>
      <div><dt>/startbonus</dt><dd>schenkt dir 5.000 $ und Level 3, einmal pro Account</dd></div>
      <div><dt>/help</dt><dd>zeigt alle Befehle nach Themen</dd></div>
      <div><dt>/newb</dt><dd>stellt eine kurze Frage an das Team</dd></div>
      <div><dt>/support</dt><dd>öffnet ein Ticket, wenn du Hilfe brauchst</dd></div>
      <div><dt>/navi</dt><dd>führt dich zu Jobs, Läden und Autohäusern. Das Gerät dafür gibt es im 24/7</dd></div>
    </dl>
  </section>

  <section id="hilfe">
    <h2>Es klappt nicht?</h2>
    <details>
      <summary>open.mp findet GTA San Andreas nicht</summary>
      <p>Prüfe in den Einstellungen von open.mp, ob der gewählte Ordner die Datei <code>gta_sa.exe</code> enthält. Stimmt der Ordner, hast du vermutlich nicht Version 1.0.</p>
    </details>
    <details>
      <summary>Statt des Servers erscheint das normale Hauptmenü</summary>
      <p>Siehst du „Neues Spiel“, ist nur der Einzelspieler gestartet. Meist liegt das an der falschen GTA-Version oder am falschen Ordner. Manchmal hilft es schon, einen Menüpunkt zu öffnen und mit <kbd>Esc</kbd> wieder zu verlassen.</p>
    </details>
    <details>
      <summary>Das Spiel bleibt bei „Connecting“ stehen</summary>
      <p>Schau oben auf dieser Seite nach, ob der Server online ist. Wenn ja, erlaube open.mp und GTA den Zugriff in deiner Firewall und verbinde dich neu.</p>
    </details>
    <details>
      <summary>Mein Name wird abgelehnt</summary>
      <p>Kürze ihn auf höchstens 20 Zeichen und lass Umlaute, Leerzeichen und Klammern weg. Bist du gerade erst aus dem Spiel geflogen, warte kurz: Dein alter Platz ist dann noch belegt.</p>
    </details>
    <details>
      <summary>GTA startet nicht oder stürzt ab</summary>
      <p>Entferne alle Mods und versuche es noch einmal. Verlangt GTA Administratorrechte, starte open.mp als Administrator.</p>
    </details>
    <?php if ($launcher): ?>
    <details>
      <summary>Windows warnt vor dem Rosalife-Launcher</summary>
      <p>Der Launcher ist nicht signiert, darum kennt Windows ihn nicht. Hast du ihn von dieser Seite geladen, kommst du über „Weitere Informationen“ und „Trotzdem ausführen“ weiter. Du kannst ihn auch weglassen und dich direkt mit open.mp verbinden.</p>
    </details>
    <?php endif ?>
    <?php if ($c['discord']): ?><p>Nichts davon hilft? Frag uns <a href="<?= e($c['discord']) ?>" rel="noopener">im Discord</a>.</p><?php endif ?>
  </section>
</main>

<footer>
  <?php foreach ($unten as $text => $url): ?><a href="<?= e($url) ?>"><?= e($text) ?></a><?php endforeach ?>
  <span>Fanprojekt, nicht mit Rockstar Games oder Take-Two verbunden.</span>
</footer>
<script>
(function () {
  var knopf = document.getElementById('kopieren');
  if (!navigator.clipboard) return; // gibt es nur über https
  knopf.hidden = false;
  knopf.addEventListener('click', function () {
    navigator.clipboard.writeText(document.getElementById('adresse').textContent).then(function () {
      knopf.textContent = 'Adresse kopiert';
      setTimeout(function () { knopf.textContent = 'Adresse kopieren'; }, 2500);
    });
  });
})();
</script>
</body>
</html>
