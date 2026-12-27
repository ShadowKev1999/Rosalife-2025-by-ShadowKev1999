<h1>Fahrzeuge</h1>
<?php if (!$fahrzeuge): ?><p>Du besitzt noch kein Fahrzeug.</p><?php else: ?>
<ul class="fuhrpark">
  <?php foreach ($fahrzeuge as $f): [$art, $status] = fahrzeug_status($f); ?>
  <li>
    <div class="schild"><small>San Andreas</small><b><?= e($f['Kennzeichen'] ?: 'Ohne') ?></b></div>
    <h2><?= e(fahrzeug_name((int) $f['ModelID'])) ?></h2>
    <p class="<?= $art ?>"><?= $status ?></p>
    <p class="klein"><?= zahl($f['Kilometer']) ?> km gefahren<?= $f['Preis'] > 0 ? ', Kaufpreis ' . geld($f['Preis']) : '' ?></p>
  </li>
  <?php endforeach ?>
</ul>
<?php endif ?>
