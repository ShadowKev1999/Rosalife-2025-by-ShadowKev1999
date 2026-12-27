-- Empfohlen: eigener Datenbankbenutzer für das UCP. Er darf lesen, aber an den
-- Accounts nur Passwort und E-Mail ändern. Geld, Level usw. kann er nicht anfassen.
-- Vor dem Ausführen HIER_PASSWORT_EINSETZEN ersetzen und dasselbe Passwort in config.php eintragen.
-- Zuerst ucp.sql importieren. Heißt die Datenbank anders, s1_samp überall anpassen.
CREATE USER IF NOT EXISTS 'rosalife_ucp'@'%' IDENTIFIED BY 'HIER_PASSWORT_EINSETZEN';

GRANT SELECT ON `s1_samp`.* TO 'rosalife_ucp'@'%';
GRANT UPDATE (`Passwort`, `EMail`, `is_email_verified`) ON `s1_samp`.`accounts` TO 'rosalife_ucp'@'%';
GRANT INSERT, DELETE ON `s1_samp`.`ucp_login_versuche` TO 'rosalife_ucp'@'%';

