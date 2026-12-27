<h1>Sicherheit</h1>
<div class="spalten">
  <section>
    <h2>Passwort ändern</h2>
    <form method="post" action="index.php?seite=sicherheit">
      <?= csrf_feld() ?><input type="hidden" name="aktion" value="passwort">
      <label for="aktuell1">Aktuelles Passwort</label>
      <input id="aktuell1" name="aktuell" type="password" autocomplete="current-password" required>
      <label for="neu">Neues Passwort</label>
      <input id="neu" name="neu" type="password" minlength="8" maxlength="24" autocomplete="new-password" aria-describedby="regel" required>
      <p class="klein" id="regel">8 bis 24 Zeichen, ohne Umlaute. Es gilt sofort auch im Spiel.</p>
      <label for="wiederholt">Neues Passwort wiederholen</label>
      <input id="wiederholt" name="wiederholt" type="password" minlength="8" maxlength="24" autocomplete="new-password" required>
      <button>Passwort ändern</button>
    </form>
  </section>
  <section>
    <h2>E-Mail ändern</h2>
    <p>Hinterlegt: <b><?= e($konto['EMail'] ?: 'keine Adresse') ?></b></p>
    <form method="post" action="index.php?seite=sicherheit">
      <?= csrf_feld() ?><input type="hidden" name="aktion" value="email">
      <label for="email">Neue E-Mail-Adresse</label>
      <input id="email" name="email" type="email" maxlength="64" autocomplete="email" required>
      <label for="aktuell2">Aktuelles Passwort</label>
      <input id="aktuell2" name="aktuell" type="password" autocomplete="current-password" required>
      <button>E-Mail ändern</button>
    </form>
  </section>
</div>
<section>
  <h2>Letzte Anmeldungen im Spiel</h2>
  <?php if (!$anmeldungen): ?><p>Noch keine Anmeldungen aufgezeichnet.</p><?php else: ?>
  <p>Kennst du eine Adresse nicht, ändere sofort dein Passwort.</p>
  <div class="scroll"><table>
    <thead><tr><th>Zeitpunkt</th><th>IP-Adresse</th></tr></thead>
    <tbody><?php foreach ($anmeldungen as $a): ?><tr><td><?= e(zeitpunkt((int) $a['zeit'])) ?></td><td><?= e($a['ip']) ?></td></tr><?php endforeach ?></tbody>
  </table></div>
  <?php endif ?>
</section>
