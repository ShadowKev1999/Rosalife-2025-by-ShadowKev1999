<h1>Mein Profil</h1>
<div class="spalten">
  <section>
    <h2>Person</h2>
    <dl class="liste">
      <div><dt>Name</dt><dd><?= e($konto['Name']) ?></dd></div>
      <div><dt>Geschlecht</dt><dd><?= [1 => 'Männlich', 2 => 'Weiblich'][$konto['Geschlecht']] ?? 'Keine Angabe' ?></dd></div>
      <div><dt>Alter</dt><dd><?= $konto['Alter'] ? zahl($konto['Alter']) : 'Keine Angabe' ?></dd></div>
      <div><dt>Registriert am</dt><dd><?= e($konto['Registerdatum'] ?: 'Unbekannt') ?></dd></div>
      <?php if ($konto['Admin'] > 0): ?><div><dt>Teamrang</dt><dd><?= e(TEAMRAENGE[$konto['Admin']] ?? 'Team') ?></dd></div><?php endif ?>
      <div><dt>Paintball</dt><dd><?= zahl($konto['PBKills']) ?> Kills, <?= zahl($konto['PBTode']) ?> Tode</dd></div>
    </dl>
  </section>
  <section>
    <h2>Lizenzen</h2>
    <dl class="liste">
      <?php foreach (LIZENZEN as $spalte => $text): ?>
      <div><dt><?= $text ?></dt><dd class="<?= $konto[$spalte] > 0 ? 'gut' : 'aus' ?>"><?= $konto[$spalte] > 0 ? 'Vorhanden' : 'Fehlt' ?></dd></div>
      <?php endforeach ?>
    </dl>
  </section>
  <section>
    <h2>Erfolge</h2>
    <dl class="liste">
      <?php foreach (ERFOLGE as $spalte => $text): ?>
      <div><dt><?= $text ?></dt><dd class="<?= $konto[$spalte] > 0 ? 'gut' : 'aus' ?>"><?= $konto[$spalte] > 0 ? 'Geschafft' : 'Offen' ?></dd></div>
      <?php endforeach ?>
    </dl>
  </section>
  <section>
    <h2>Berufserfahrung</h2>
    <dl class="liste">
      <?php foreach (['PilotenSkill' => 'Pilot', 'BusfahrerSkill' => 'Busfahrer', 'GeldlieferSkill' => 'Geldlieferant'] as $spalte => $text): ?>
      <div><dt><?= $text ?></dt><dd><?= zahl($konto[$spalte]) ?> EXP</dd></div>
      <?php endforeach ?>
    </dl>
    <h2>Titel</h2>
    <p><?= $titel ? e(implode(', ', $titel)) : 'Noch keinen Titel freigeschaltet.' ?></p>
  </section>
</div>
<section>
  <h2>Verwarnungen</h2>
  <p>Aktuell <?= zahl($konto['Verwarnungen']) ?> von 5. Bisher <?= zahl($konto['Kicks']) ?> Kicks, <?= zahl($konto['Timebans']) ?> Zeitsperren und <?= zahl($konto['Prisons']) ?> Prison-Strafen.</p>
  <?php if ($verwarnungen): ?>
  <div class="scroll"><table>
    <thead><tr><th>Datum</th><th>Grund</th><th>Von</th></tr></thead>
    <tbody><?php foreach ($verwarnungen as $w): ?>
      <tr><td><?= e($w['Datum']) ?>, <?= e($w['Uhrzeit']) ?></td><td><?= e($w['Warngrund']) ?></td><td><?= e($w['Teammitglied']) ?></td></tr>
    <?php endforeach ?></tbody>
  </table></div>
  <?php endif ?>
</section>
