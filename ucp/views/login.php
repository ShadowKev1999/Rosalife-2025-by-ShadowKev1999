<div class="tuer">
  <section class="anmeldung">
    <h1><?= e(config()['server_name']) ?></h1>
    <p>Melde dich mit deinem Ingame-Namen und deinem Ingame-Passwort an.</p>
    <?php if ($fehler): ?><p class="meldung fehler" role="alert"><?= e($fehler) ?></p><?php endif ?>
    <form method="post" action="index.php?seite=login">
      <?= csrf_feld() ?>
      <label for="name">Ingame-Name</label>
      <input id="name" name="name" maxlength="24" autocomplete="username" autocapitalize="none" spellcheck="false" required value="<?= e($name) ?>">
      <label for="passwort">Passwort</label>
      <input id="passwort" name="passwort" type="password" autocomplete="current-password" required>
      <button>Anmelden</button>
    </form>
    <p class="klein">Noch kein Account? Den legst du beim ersten Verbinden im Spiel an.</p>
    <p class="klein"><b><?= zahl($zahlen['online']) ?></b> online, <b><?= zahl($zahlen['spieler']) ?></b> registriert</p>
  </section>
  <img class="stadt" src="assets/stadt.svg" alt="">
</div>
