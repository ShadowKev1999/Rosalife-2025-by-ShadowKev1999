<h1>Besitz</h1>
<?php if (!$besitz): ?><p>Du besitzt oder mietest gerade nichts. Häuser, Garagen und Geschäfte kaufst du im Spiel mit /kaufen.</p><?php else: ?>
<div class="spalten">
  <?php foreach ($besitz as [$name, $art, $werte]): ?>
  <section>
    <h2><?= e($name) ?></h2>
    <p class="klein"><?= e($art) ?></p>
    <dl class="liste"><?php foreach ($werte as $k => $w): ?><div><dt><?= e($k) ?></dt><dd><?= e($w) ?></dd></div><?php endforeach ?></dl>
  </section>
  <?php endforeach ?>
</div>
<?php endif ?>
