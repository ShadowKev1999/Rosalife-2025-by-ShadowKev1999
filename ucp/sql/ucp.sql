-- Rosalife UCP: eine zusätzliche Tabelle für den Schutz vor Passwort-Raten.
-- Bestehende Tabellen werden nicht verändert. Kann mehrfach ausgeführt werden.
CREATE TABLE IF NOT EXISTS `ucp_login_versuche` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(24) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `zeit` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ip_zeit` (`ip`, `zeit`),
  KEY `zeit` (`zeit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
