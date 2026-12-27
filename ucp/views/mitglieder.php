<?php if (!$mitglieder): ?>
<h1><?= $seite === 'gruppe' ? 'Gruppe' : 'Fraktion' ?></h1><p><?= e($leer) ?></p>
<?php else: ?>
<h1><?= e($titel) ?></h1>
<p><?= count($mitglieder) ?> Mitglieder, davon <?= count(array_filter($mitglieder, fn($m) => $m['online'])) ?> online.<?= $kasse !== null ? ' In der Kasse sind <b>' . geld($kasse) . '</b>.' : '' ?></p>
<div class="scroll"><table>
  <thead><tr><th>Name</th><th>Rang</th><th>Level</th><th>Zuletzt da</th></tr></thead>
  <tbody><?php foreach ($mitglieder as $m): ?>
    <tr>
      <td><b><?= e($m['Name']) ?></b><?= $m['leiter'] > 0 ? ' <span class="marker">Leader</span>' : '' ?></td>
      <td><?= e($raenge[$m['rang']] ?? 'Rang ' . $m['rang']) ?></td>
      <td><?= zahl($m['Level']) ?></td>
      <td><?= $m['online'] ? '<span class="gut">Online</span>' : e(date('d.m.Y', strtotime($m['Connected']))) ?></td>
    </tr>
  <?php endforeach ?></tbody>
</table></div>
<?php endif ?>
