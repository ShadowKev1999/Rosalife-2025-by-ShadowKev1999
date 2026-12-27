<?php
$c = config();
$menue = [
    'uebersicht' => 'Übersicht', 'profil' => 'Mein Profil', 'fahrzeuge' => 'Fahrzeuge', 'besitz' => 'Besitz',
    'fraktion' => 'Fraktion', 'gruppe' => 'Gruppe', 'sicherheit' => 'Sicherheit',
];
$links = array_filter(['Discord' => $c['discord'] ?? '', 'Impressum' => $c['impressum'] ?? '', 'Datenschutz' => $c['datenschutz'] ?? '']);
?>
<!doctype html>
<html lang="de">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><?= e($konto ? ($menue[$seite] ?? 'UCP') : 'Anmelden') ?> · <?= e($c['server_name']) ?></title>
<link rel="stylesheet" href="assets/style.css">
<link rel="icon" href="assets/icon.svg" type="image/svg+xml">
</head>
<body class="<?= $konto ? 'innen' : 'aussen' ?>">
<?php if ($konto): ?>
<header>
  <div class="kopf">
    <a class="marke" href="index.php"><?= e($c['server_name']) ?></a>
    <form method="post" action="index.php?seite=abmelden"><?= csrf_feld() ?><span><?= e($konto['Name']) ?></span><button class="leise">Abmelden</button></form>
  </div>
  <nav aria-label="Hauptmenü">
    <?php foreach ($menue as $ziel => $text): ?>
    <a href="index.php?seite=<?= $ziel ?>"<?= $ziel === $seite ? ' aria-current="page"' : '' ?>><?= $text ?></a>
    <?php endforeach ?>
  </nav>
</header>
<?php endif ?>
<main>
<?php if ($meldung): ?><p class="meldung <?= e($meldung[0]) ?>" role="status"><?= e($meldung[1]) ?></p><?php endif ?>
<?= $inhalt ?>
</main>
<?php if ($links): ?>
<footer><?php foreach ($links as $text => $url): ?><a href="<?= e($url) ?>" rel="noopener"><?= $text ?></a><?php endforeach ?></footer>
<?php endif ?>
</body>
</html>
