<?php if ($sperre): ?>
<p class="meldung fehler" role="alert">
  Dein Account ist <?= $sperre['bis'] ? 'bis ' . e(zeitpunkt((int) $sperre['bis'])) : 'dauerhaft' ?> gesperrt.
  Grund: <?= e($sperre['Bangrund'] ?: 'nicht angegeben') ?>. Gesperrt von <?= e($sperre['Teammitglied'] ?: 'unbekannt') ?> am <?= e($sperre['Datum']) ?>.
</p>
<?php endif ?>
<h1>Hallo <?= e($konto['Name']) ?></h1>
<div class="vermoegen">
  <div><span>Vermögen</span><strong><?= geld($konto['Bargeld'] + $konto['Bankkonto'] + $konto['BankAngelegtMoney']) ?></strong></div>
  <dl>
    <div><dt>Bargeld</dt><dd><?= geld($konto['Bargeld']) ?></dd></div>
    <div><dt>Bankkonto</dt><dd><?= geld($konto['Bankkonto']) ?></dd></div>
    <div><dt>Angelegt</dt><dd><?= geld($konto['BankAngelegtMoney']) ?></dd></div>
  </dl>
</div>
<div class="spalten">
  <section>
    <h2>Level <?= zahl($konto['Level']) ?></h2>
    <progress max="<?= max(1, (int) $konto['EXPNeeded']) ?>" value="<?= max(0, (int) $konto['EXP']) ?>" aria-label="Erfahrung"></progress>
    <p class="klein"><?= zahl($konto['EXP']) ?> von <?= zahl($konto['EXPNeeded']) ?> EXP</p>
    <dl class="liste">
      <div><dt>Nächster Payday</dt><dd>in <?= max(0, 45 - (int) $konto['PayDay']) ?> Spielminuten</dd></div>
      <div><dt>Offener Gehaltsscheck</dt><dd><?= geld($konto['PayDayGeld']) ?></dd></div>
      <div><dt>Fraktion</dt><dd><?= e(fraktion_name((int) $konto['Fraktion'])) ?></dd></div>
      <?php if ($konto['Fraktion'] > 0): ?><div><dt>Rang</dt><dd><?= e($rang) ?></dd></div><?php endif ?>
      <div><dt>Nebenjob</dt><dd><?= e(job_name((int) $konto['Nebenjob'])) ?></dd></div>
      <div><dt>VIP</dt><dd><?= $vip ? 'bis ' . e(zeitpunkt($vip)) : 'Nein' ?></dd></div>
      <?php if ($konto['Wanteds'] > 0): ?><div><dt>Wanteds</dt><dd><?= zahl($konto['Wanteds']) ?></dd></div><?php endif ?>
      <?php if ($konto['Knastzeit'] > 0): ?><div><dt>Knastzeit</dt><dd><?= zahl($konto['Knastzeit']) ?></dd></div><?php endif ?>
    </dl>
    <p class="klein">Bist du gerade im Spiel, siehst du hier den Stand der letzten Speicherung.</p>
  </section>
  <section>
    <h2><?= count($online) ?> Spieler online</h2>
    <?php if (!$online): ?><p>Gerade ist niemand auf dem Server.</p><?php else: ?>
    <ul class="spieler">
      <?php foreach ($online as $s): ?>
      <li><b><?= e($s['Name']) ?></b> <span>Level <?= zahl($s['Level']) ?><?= $s['Admin'] > 0 ? ', ' . e(TEAMRAENGE[$s['Admin']] ?? 'Team') : '' ?></span></li>
      <?php endforeach ?>
    </ul>
    <?php endif ?>
  </section>
</div>
