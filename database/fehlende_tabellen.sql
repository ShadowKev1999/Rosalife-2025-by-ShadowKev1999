-- Rosalife: legt jede Tabelle an, die der Gamemode braucht und die in der Datenbank fehlt.
-- Vorhandene Tabellen und ihre Daten bleiben unveraendert (CREATE TABLE IF NOT EXISTS).
-- Kann mehrfach ausgefuehrt werden (getestet mit MariaDB 10.11). Vorher ein Backup der Datenbank machen!
--
-- Reihenfolge fuer eine bestehende Datenbank (in phpMyAdmin die Datenbank rosalife2025 auswaehlen):
--   1. diese Datei importieren
--   2. schema_fix.sql importieren (fehlende Spalten und Grunddatensaetze)
-- Fuer eine neue, leere Datenbank stattdessen nur rosalife2025.sql importieren,
-- denn hier neu angelegte Tabellen sind leer (z. B. carinfos ohne Fahrzeugdaten).

SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `accbans` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Grund` varchar(256) DEFAULT NULL,
  `Admin` varchar(24) DEFAULT NULL,
  `Datum` varchar(32) DEFAULT NULL,
  `Dauer` int(11) NOT NULL DEFAULT 0,
  `Teammitglied` varchar(24) NOT NULL DEFAULT '',
  `Bangrund` varchar(128) NOT NULL DEFAULT '',
  `Uhrzeit` varchar(32) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `accounts` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Passwort` varchar(255) NOT NULL,
  `Connected` timestamp NOT NULL DEFAULT current_timestamp(),
  `ConnectIP` varchar(45) DEFAULT NULL,
  `ConnectGMX` int(11) NOT NULL DEFAULT 0,
  `Registerdatum` varchar(32) DEFAULT NULL,
  `EMail` varchar(128) DEFAULT NULL,
  `IP-Adresse` varchar(45) DEFAULT NULL,
  `Sicherheitscode` varchar(64) DEFAULT NULL,
  `Alter` int(11) DEFAULT NULL,
  `Geschlecht` int(11) NOT NULL DEFAULT 0,
  `Geburtsdatum` varchar(18) DEFAULT NULL,
  `Online` int(11) NOT NULL DEFAULT 0,
  `Admin` int(11) NOT NULL DEFAULT 0,
  `FV` int(11) NOT NULL DEFAULT 0,
  `PositionX` double NOT NULL DEFAULT 0,
  `PositionY` double NOT NULL DEFAULT 0,
  `PositionZ` double NOT NULL DEFAULT 0,
  `PositionA` double NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `Tot_Y` double NOT NULL DEFAULT 0,
  `Tot_Z` double NOT NULL DEFAULT 0,
  `SkinID` int(11) NOT NULL DEFAULT 26,
  `KnastSkin` int(11) NOT NULL DEFAULT 62,
  `Stadt` int(11) NOT NULL DEFAULT 1,
  `Spawn` int(11) NOT NULL DEFAULT 0,
  `Fraktion` int(11) NOT NULL DEFAULT 0,
  `Leader` int(11) NOT NULL DEFAULT 0,
  `Rank` int(11) NOT NULL DEFAULT 0,
  `lVerbrechen` text DEFAULT NULL,
  `Wanteds` int(11) NOT NULL DEFAULT 0,
  `Knastzeit` int(11) NOT NULL DEFAULT 0,
  `Prison` int(11) NOT NULL DEFAULT 0,
  `PrisonCP` int(11) NOT NULL DEFAULT 0,
  `Zelle` int(11) NOT NULL DEFAULT 0,
  `EXP` int(11) NOT NULL DEFAULT 0,
  `EXPNeeded` int(11) NOT NULL DEFAULT 400,
  `Level` int(11) NOT NULL DEFAULT 1,
  `Verwarnungen` int(11) NOT NULL DEFAULT 0,
  `Mutezeit` int(11) NOT NULL DEFAULT 0,
  `Badword` int(11) NOT NULL DEFAULT 0,
  `Bargeld` bigint(20) NOT NULL DEFAULT 3000,
  `AntiCheatGMX` int(11) NOT NULL DEFAULT 0,
  `Perso` int(11) NOT NULL DEFAULT 0,
  `Mission` int(11) NOT NULL DEFAULT 0,
  `MissionComplete` int(11) NOT NULL DEFAULT 0,
  `Startbonus` int(11) NOT NULL DEFAULT 0,
  `BankPIN` int(11) NOT NULL DEFAULT 0,
  `Bankkonto` bigint(20) NOT NULL DEFAULT 0,
  `Tankstelle` int(11) NOT NULL DEFAULT 0,
  `Ammunation` int(11) NOT NULL DEFAULT 0,
  `Store` int(11) NOT NULL DEFAULT 0,
  `Haus` int(11) NOT NULL DEFAULT 0,
  `Gruppenhaus` int(11) NOT NULL DEFAULT 0,
  `Mieter` int(11) NOT NULL DEFAULT 0,
  `Nebenjob` int(11) NOT NULL DEFAULT 0,
  `JobDuty` int(11) NOT NULL DEFAULT 0,
  `Stadtplan` int(11) NOT NULL DEFAULT 0,
  `Navi` int(11) NOT NULL DEFAULT 0,
  `Handy` int(11) NOT NULL DEFAULT 0,
  `HandyNummer` int(11) NOT NULL DEFAULT 0,
  `HandyGuthaben` int(11) NOT NULL DEFAULT 0,
  `Tutorial` int(11) NOT NULL DEFAULT 0,
  `ZweitKey` int(11) NOT NULL DEFAULT 0,
  `FischGewicht` int(11) NOT NULL DEFAULT 0,
  `VIP` int(11) NOT NULL DEFAULT 0,
  `VIPExpire` int(11) NOT NULL DEFAULT 0,
  `PlayTime` int(11) NOT NULL DEFAULT 0,
  `LastLogin` varchar(32) DEFAULT NULL,
  `ID_old` int(11) DEFAULT NULL,
  `Datum` varchar(32) DEFAULT NULL,
  `Uhrzeit` varchar(32) DEFAULT NULL,
  `Team` int(11) NOT NULL DEFAULT 0,
  `QuitJob` int(11) NOT NULL DEFAULT 0,
  `Guthaben` int(11) NOT NULL DEFAULT 0,
  `Lotto1` int(11) NOT NULL DEFAULT 0,
  `Lotto2` int(11) NOT NULL DEFAULT 0,
  `Lotto3` int(11) NOT NULL DEFAULT 0,
  `Tagesbelohnung` int(11) NOT NULL DEFAULT 0,
  `LastTagesbelohnung` int(11) NOT NULL DEFAULT 0,
  `Mission1` int(11) NOT NULL DEFAULT 0,
  `Mission2` int(11) NOT NULL DEFAULT 0,
  `Mission3` int(11) NOT NULL DEFAULT 0,
  `Mission4` int(11) NOT NULL DEFAULT 0,
  `Mission5` int(11) NOT NULL DEFAULT 0,
  `Mission6` int(11) NOT NULL DEFAULT 0,
  `VictimBrille` int(11) NOT NULL DEFAULT 0,
  `VictimBrilleF` int(11) NOT NULL DEFAULT 0,
  `VictimCap` int(11) NOT NULL DEFAULT 0,
  `VictimCapF` int(11) NOT NULL DEFAULT 0,
  `VictimBandana` int(11) NOT NULL DEFAULT 0,
  `VictimBandanaF` int(11) NOT NULL DEFAULT 0,
  `PDSwat` int(11) NOT NULL DEFAULT 0,
  `BankAngelegt` int(11) NOT NULL DEFAULT 0,
  `BankAngelegtMoney` bigint(20) NOT NULL DEFAULT 0,
  `ICPCarlock` int(11) NOT NULL DEFAULT 0,
  `ICPFlock` int(11) NOT NULL DEFAULT 0,
  `ICPMotor` int(11) NOT NULL DEFAULT 0,
  `ICPLicht` int(11) NOT NULL DEFAULT 0,
  `AchivLeader` int(11) NOT NULL DEFAULT 0,
  `AchivMillion` int(11) NOT NULL DEFAULT 0,
  `AchivAuto` int(11) NOT NULL DEFAULT 0,
  `AchivJobGehalt` int(11) NOT NULL DEFAULT 0,
  `AchivFlugLic` int(11) NOT NULL DEFAULT 0,
  `AchivPfand` int(11) NOT NULL DEFAULT 0,
  `AchivVIP` int(11) NOT NULL DEFAULT 0,
  `AchivPaintball` int(11) NOT NULL DEFAULT 0,
  `AchivPerso` int(11) NOT NULL DEFAULT 0,
  `PlayerObjects` int(11) NOT NULL DEFAULT 0,
  `healthInsurance` int(11) NOT NULL DEFAULT -1,
  `healthInsuranceTime` int(11) NOT NULL DEFAULT 0,
  `Kampfstyle` int(11) NOT NULL DEFAULT 1,
  `Kongress` int(11) NOT NULL DEFAULT 0,
  `Senator` int(11) NOT NULL DEFAULT 0,
  `Kanister` int(11) NOT NULL DEFAULT 0,
  `PayBackCard` int(11) NOT NULL DEFAULT 0,
  `PayBackPunkte` int(11) NOT NULL DEFAULT 0,
  `LegBroken` int(11) NOT NULL DEFAULT 0,
  `Tot_X` double NOT NULL DEFAULT 0,
  `Tot_Int` int(11) NOT NULL DEFAULT 0,
  `Tot_World` int(11) NOT NULL DEFAULT 0,
  `Paket` int(11) NOT NULL DEFAULT 0,
  `PayDay` int(11) NOT NULL DEFAULT 0,
  `Handschellen` int(11) NOT NULL DEFAULT 0,
  `Fraksperre` int(11) NOT NULL DEFAULT 0,
  `icpNachrichten` int(11) NOT NULL DEFAULT 0,
  `icpHitsound` int(11) NOT NULL DEFAULT 0,
  `icpOChat` int(11) NOT NULL DEFAULT 0,
  `icpHandy` int(11) NOT NULL DEFAULT 1,
  `icpBlinker` int(11) NOT NULL DEFAULT 0,
  `stvoAutoschein` int(11) NOT NULL DEFAULT 0,
  `stvoMotorradschein` int(11) NOT NULL DEFAULT 0,
  `stvoFlugschein` int(11) NOT NULL DEFAULT 0,
  `stvoTruckschein` int(11) NOT NULL DEFAULT 0,
  `stvoBootschein` int(11) NOT NULL DEFAULT 0,
  `TicketsBearbeitet` int(11) NOT NULL DEFAULT 0,
  `PayDayGeld` bigint(20) NOT NULL DEFAULT 0,
  `TruckerSkill` int(11) NOT NULL DEFAULT 0,
  `PizzaboteSkill` int(11) NOT NULL DEFAULT 0,
  `KehrmaschinenSkill` int(11) NOT NULL DEFAULT 0,
  `PilotenSkill` int(11) NOT NULL DEFAULT 0,
  `BusfahrerSkill` int(11) NOT NULL DEFAULT 0,
  `MullmannSkill` int(11) NOT NULL DEFAULT 0,
  `GeldlieferSkill` int(11) NOT NULL DEFAULT 0,
  `Drogen` int(11) NOT NULL DEFAULT 0,
  `Contract` int(11) NOT NULL DEFAULT 0,
  `Gruppe` int(11) NOT NULL DEFAULT 0,
  `GLeader` int(11) NOT NULL DEFAULT 0,
  `GRank` int(11) NOT NULL DEFAULT 0,
  `Garage` int(11) NOT NULL DEFAULT 0,
  `GMieter` int(11) NOT NULL DEFAULT 0,
  `Materialien` int(11) NOT NULL DEFAULT 0,
  `Kurrier` int(11) NOT NULL DEFAULT 0,
  `Bombe` int(11) NOT NULL DEFAULT 0,
  `Pfandflaschen` int(11) NOT NULL DEFAULT 0,
  `Beutel` int(11) NOT NULL DEFAULT 0,
  `Helm` int(11) NOT NULL DEFAULT 0,
  `Kicks` int(11) NOT NULL DEFAULT 0,
  `Timebans` int(11) NOT NULL DEFAULT 0,
  `Prisons` int(11) NOT NULL DEFAULT 0,
  `Feuerzeug` int(11) NOT NULL DEFAULT 0,
  `Obstkorb` int(11) NOT NULL DEFAULT 0,
  `Orangen` int(11) NOT NULL DEFAULT 0,
  `Wiederbeleben` int(11) NOT NULL DEFAULT 0,
  `wpSlot1` int(11) NOT NULL DEFAULT 0,
  `wpSlot2` int(11) NOT NULL DEFAULT 0,
  `wpSlot3` int(11) NOT NULL DEFAULT 0,
  `wpSlot4` int(11) NOT NULL DEFAULT 0,
  `wpSlot5` int(11) NOT NULL DEFAULT 0,
  `wpSlot6` int(11) NOT NULL DEFAULT 0,
  `wpSlot7` int(11) NOT NULL DEFAULT 0,
  `wpSlot8` int(11) NOT NULL DEFAULT 0,
  `wpSlot9` int(11) NOT NULL DEFAULT 0,
  `wpSlot10` int(11) NOT NULL DEFAULT 0,
  `wpSlot11` int(11) NOT NULL DEFAULT 0,
  `wpSlot12` int(11) NOT NULL DEFAULT 0,
  `wpSlot1Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot2Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot3Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot4Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot5Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot6Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot7Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot8Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot9Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot10Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot11Ammu` int(11) NOT NULL DEFAULT 0,
  `wpSlot12Ammu` int(11) NOT NULL DEFAULT 0,
  `WerbungSperre` int(11) NOT NULL DEFAULT 0,
  `Autoschein` int(11) NOT NULL DEFAULT 0,
  `Bootschein` int(11) NOT NULL DEFAULT 0,
  `Waffenschein` int(11) NOT NULL DEFAULT 0,
  `Flugschein` int(11) NOT NULL DEFAULT 0,
  `LKWschein` int(11) NOT NULL DEFAULT 0,
  `Motorradschein` int(11) NOT NULL DEFAULT 0,
  `Telefonbuch` int(11) NOT NULL DEFAULT 0,
  `Krankenhaus` int(11) NOT NULL DEFAULT 0,
  `Repairkit` int(11) NOT NULL DEFAULT 0,
  `PBKills` int(11) NOT NULL DEFAULT 0,
  `PBTode` int(11) NOT NULL DEFAULT 0,
  `icpCamera` int(11) NOT NULL DEFAULT 0,
  `Akte` varchar(512) NOT NULL DEFAULT 'Keine Einträge vorhanden.',
  `Kontakt1` varchar(32) NOT NULL DEFAULT 'Niemand',
  `Kontakt2` varchar(32) NOT NULL DEFAULT 'Niemand',
  `Kontakt3` varchar(32) NOT NULL DEFAULT 'Niemand',
  `Kontakt4` varchar(32) NOT NULL DEFAULT 'Niemand',
  `Kontakt5` varchar(32) NOT NULL DEFAULT 'Niemand',
  `eastereggsfound` int(11) NOT NULL DEFAULT 0,
  `is_email_verified` int(11) NOT NULL DEFAULT 0,
  `VPNOK` int(11) NOT NULL DEFAULT 0,
  `ACEnable` int(11) NOT NULL DEFAULT 0,
  `sVictimBrilleOffX` float NOT NULL DEFAULT 0,
  `sVictimBrilleOffY` float NOT NULL DEFAULT 0,
  `sVictimBrilleOffZ` float NOT NULL DEFAULT 0,
  `sVictimBrilleRotX` float NOT NULL DEFAULT 0,
  `sVictimBrilleRotY` float NOT NULL DEFAULT 0,
  `sVictimBrilleRotZ` float NOT NULL DEFAULT 0,
  `sVictimBrilleScaX` float NOT NULL DEFAULT 1,
  `sVictimBrilleScaY` float NOT NULL DEFAULT 1,
  `sVictimBrilleScaZ` float NOT NULL DEFAULT 1,
  `sVictimCapOffX` float NOT NULL DEFAULT 0,
  `sVictimCapOffY` float NOT NULL DEFAULT 0,
  `sVictimCapOffZ` float NOT NULL DEFAULT 0,
  `sVictimCapRotX` float NOT NULL DEFAULT 0,
  `sVictimCapRotY` float NOT NULL DEFAULT 0,
  `sVictimCapRotZ` float NOT NULL DEFAULT 0,
  `sVictimCapScaX` float NOT NULL DEFAULT 1,
  `sVictimCapScaY` float NOT NULL DEFAULT 1,
  `sVictimCapScaZ` float NOT NULL DEFAULT 1,
  `sVictimBandanaOffX` float NOT NULL DEFAULT 0,
  `sVictimBandanaOffY` float NOT NULL DEFAULT 0,
  `sVictimBandanaOffZ` float NOT NULL DEFAULT 0,
  `sVictimBandanaRotX` float NOT NULL DEFAULT 0,
  `sVictimBandanaRotY` float NOT NULL DEFAULT 0,
  `sVictimBandanaRotZ` float NOT NULL DEFAULT 0,
  `sVictimBandanaScaX` float NOT NULL DEFAULT 1,
  `sVictimBandanaScaY` float NOT NULL DEFAULT 1,
  `sVictimBandanaScaZ` float NOT NULL DEFAULT 1,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Name` (`Name`),
  KEY `Online` (`Online`),
  KEY `Fraktion` (`Fraktion`),
  KEY `Admin` (`Admin`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `accplaytime` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `PlayedTime` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `accwarns` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Teammitglied` varchar(24) NOT NULL,
  `Warngrund` varchar(128) NOT NULL,
  `Uhrzeit` varchar(32) NOT NULL,
  `Datum` varchar(32) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `achievements` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `AchievementID` varchar(64) NOT NULL,
  `Description` varchar(128) NOT NULL,
  `EXP` int(11) NOT NULL DEFAULT 0,
  `Completed` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Name_AchievementID` (`Name`,`AchievementID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `admin_logs` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Admin` varchar(24) NOT NULL,
  `Action` varchar(64) NOT NULL,
  `Target` varchar(24) DEFAULT NULL,
  `Reason` varchar(128) DEFAULT NULL,
  `Timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `IP` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `Admin` (`Admin`),
  KEY `Action` (`Action`),
  KEY `Timestamp` (`Timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `airdroppos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `posX` float NOT NULL DEFAULT 0,
  `posY` float NOT NULL DEFAULT 0,
  `posZ` float NOT NULL DEFAULT 0,
  `lastPick` timestamp NOT NULL DEFAULT current_timestamp(),
  `x` float NOT NULL DEFAULT 0,
  `y` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `allgemein` (
  `ServerID` int(11) NOT NULL DEFAULT 1,
  `Rekord` int(11) NOT NULL DEFAULT 0,
  `WinterMode` int(11) NOT NULL DEFAULT 0,
  `DoubleEXP` int(11) NOT NULL DEFAULT 0,
  `EasterEvent` int(11) NOT NULL DEFAULT 0,
  `HalloweenEvent` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ServerID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `ammunation` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `X` float NOT NULL DEFAULT 0,
  `Y` float NOT NULL DEFAULT 0,
  `Z` float NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `Besitzer` varchar(24) NOT NULL DEFAULT '',
  `Pos_X` float NOT NULL DEFAULT 0,
  `Pos_Y` float NOT NULL DEFAULT 0,
  `Pos_Z` float NOT NULL DEFAULT 0,
  `Preis` int(11) NOT NULL DEFAULT 0,
  `Kasse` int(11) NOT NULL DEFAULT 0,
  `Armour` int(11) NOT NULL DEFAULT 0,
  `Schlagring` int(11) NOT NULL DEFAULT 0,
  `Messer` int(11) NOT NULL DEFAULT 0,
  `Baseball` int(11) NOT NULL DEFAULT 0,
  `Deagle` int(11) NOT NULL DEFAULT 0,
  `MP5` int(11) NOT NULL DEFAULT 0,
  `AK` int(11) NOT NULL DEFAULT 0,
  `M4` int(11) NOT NULL DEFAULT 0,
  `Sniper` int(11) NOT NULL DEFAULT 0,
  `Fallschirm` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `anti_cheat_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_name` varchar(24) NOT NULL,
  `reason` varchar(128) NOT NULL,
  `action` varchar(64) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `timestamp` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `atm_machines` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `PosX` double NOT NULL DEFAULT 0,
  `PosY` double NOT NULL DEFAULT 0,
  `PosZ` double NOT NULL DEFAULT 0,
  `Health` int(11) NOT NULL DEFAULT 100,
  `Defekt` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `atms` (
  `id` int(12) NOT NULL,
  `x` float NOT NULL,
  `y` float NOT NULL,
  `z` float NOT NULL,
  `rx` float NOT NULL,
  `ry` float NOT NULL,
  `rz` float NOT NULL,
  `money` int(12) NOT NULL,
  `state` int(12) NOT NULL,
  `interior` int(12) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `beta` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Key` varchar(128) NOT NULL DEFAULT '',
  `Aktiviert` varchar(16) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `blitzer` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `X` float NOT NULL DEFAULT 0,
  `Y` float NOT NULL DEFAULT 0,
  `Z` float NOT NULL DEFAULT 0,
  `SpeedLimit` int(11) NOT NULL DEFAULT 50,
  `Fine` int(11) NOT NULL DEFAULT 100,
  `Ersteller` varchar(24) NOT NULL DEFAULT '',
  `Ort` varchar(32) NOT NULL DEFAULT '',
  `Geschwindigkeit` int(11) NOT NULL DEFAULT 0,
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `PosA` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `businesses` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Besitzer` varchar(24) NOT NULL DEFAULT 'Server',
  `Name` varchar(64) NOT NULL DEFAULT 'Business',
  `PosX` double NOT NULL DEFAULT 0,
  `PosY` double NOT NULL DEFAULT 0,
  `PosZ` double NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `Preis` int(11) NOT NULL DEFAULT 100000,
  `Kasse` int(11) NOT NULL DEFAULT 0,
  `Level` int(11) NOT NULL DEFAULT 1,
  `Typ` int(11) NOT NULL DEFAULT 0,
  `Products` int(11) NOT NULL DEFAULT 100,
  `MaxProducts` int(11) NOT NULL DEFAULT 500,
  `Storage` text DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `Besitzer` (`Besitzer`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `carinfos` (
  `ModelID` int(11) NOT NULL,
  `Name` varchar(64) NOT NULL,
  `Preis` int(11) NOT NULL DEFAULT 0,
  `Tank` int(11) NOT NULL DEFAULT 100,
  `TankArt` int(11) NOT NULL DEFAULT 1,
  `Verbrauch` float NOT NULL DEFAULT 8.5,
  `Liter` int(11) NOT NULL DEFAULT 50,
  `Freikaufpreis` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ModelID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `casino_pools` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pool_type` varchar(32) NOT NULL,
  `amount` bigint(20) NOT NULL DEFAULT 0,
  `last_winner` varchar(24) DEFAULT NULL,
  `POOL` int(11) NOT NULL DEFAULT 0,
  `TOTAL_WINNINGS` int(11) NOT NULL DEFAULT 0,
  `TOTAL_GAMBLED` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `config` (
  `Config` varchar(64) NOT NULL,
  `ValueInt` int(11) NOT NULL DEFAULT 0,
  `ValueString` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`Config`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `contracts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Contract` varchar(24) NOT NULL,
  `Preis` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `Contract` (`Contract`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `drogenpflanzen` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `X` float NOT NULL DEFAULT 0,
  `Y` float NOT NULL DEFAULT 0,
  `Z` float NOT NULL DEFAULT 0,
  `Growth` int(11) NOT NULL DEFAULT 0,
  `Owner` varchar(24) DEFAULT NULL,
  `Besitzer` varchar(24) NOT NULL DEFAULT '',
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `Reife` int(11) NOT NULL DEFAULT 0,
  `FrakID` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `eastereggs` (
  `id` int(12) NOT NULL AUTO_INCREMENT,
  `model` int(12) NOT NULL,
  `x` float NOT NULL,
  `y` float NOT NULL,
  `z` float NOT NULL,
  `rx` float NOT NULL DEFAULT 0,
  `ry` float NOT NULL DEFAULT 0,
  `rz` float NOT NULL DEFAULT 0,
  `lastPick` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `email_blacklist` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `eventboxen` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Text` varchar(256) NOT NULL DEFAULT '',
  `X` float NOT NULL DEFAULT 0,
  `Y` float NOT NULL DEFAULT 0,
  `Z` float NOT NULL DEFAULT 0,
  `ObjectID` int(11) NOT NULL DEFAULT 0,
  `Gift` int(11) NOT NULL DEFAULT 0,
  `Pos_X` float NOT NULL DEFAULT 0,
  `Pos_Y` float NOT NULL DEFAULT 0,
  `Pos_Z` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `faction_ranks` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Fraktion` int(11) NOT NULL,
  `Rank` int(11) NOT NULL,
  `RankName` varchar(64) NOT NULL,
  `Pay` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Fraktion_Rank` (`Fraktion`,`Rank`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `faction_vehicles` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Fraktion` int(11) NOT NULL,
  `Model` int(11) NOT NULL,
  `PosX` double NOT NULL DEFAULT 0,
  `PosY` double NOT NULL DEFAULT 0,
  `PosZ` double NOT NULL DEFAULT 0,
  `PosA` double NOT NULL DEFAULT 0,
  `Color1` int(11) NOT NULL DEFAULT 0,
  `Color2` int(11) NOT NULL DEFAULT 0,
  `Plate` varchar(12) NOT NULL DEFAULT '',
  `Health` float NOT NULL DEFAULT 1000,
  `Fuel` float NOT NULL DEFAULT 100,
  PRIMARY KEY (`ID`),
  KEY `Fraktion` (`Fraktion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `foodstood` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL DEFAULT '',
  `x` float NOT NULL DEFAULT 0,
  `y` float NOT NULL DEFAULT 0,
  `z` float NOT NULL DEFAULT 0,
  `interior` int(11) NOT NULL DEFAULT 0,
  `virtualworld` int(11) NOT NULL DEFAULT 0,
  `modelid` int(11) NOT NULL DEFAULT 0,
  `Actorskin` int(11) NOT NULL DEFAULT 0,
  `text` varchar(128) NOT NULL DEFAULT '',
  `rotx` float NOT NULL DEFAULT 0,
  `roty` float NOT NULL DEFAULT 0,
  `rotz` float NOT NULL DEFAULT 0,
  `ActorX` float NOT NULL DEFAULT 0,
  `ActorY` float NOT NULL DEFAULT 0,
  `ActorZ` float NOT NULL DEFAULT 0,
  `ActorRot` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `frakequip` (
  `frakid` int(11) NOT NULL,
  `Equip1Name` varchar(32) NOT NULL DEFAULT 'Equip 1',
  `Equip1Rang` int(11) NOT NULL DEFAULT 1,
  `Equip1Waffe1` int(11) NOT NULL DEFAULT 0,
  `Equip1Waffe2` int(11) NOT NULL DEFAULT 0,
  `Equip1Waffe3` int(11) NOT NULL DEFAULT 0,
  `Equip1Waffe4` int(11) NOT NULL DEFAULT 0,
  `Equip1Waffe5` int(11) NOT NULL DEFAULT 0,
  `Equip2Name` varchar(32) NOT NULL DEFAULT 'Equip 2',
  `Equip2Rang` int(11) NOT NULL DEFAULT 1,
  `Equip2Waffe1` int(11) NOT NULL DEFAULT 0,
  `Equip2Waffe2` int(11) NOT NULL DEFAULT 0,
  `Equip2Waffe3` int(11) NOT NULL DEFAULT 0,
  `Equip2Waffe4` int(11) NOT NULL DEFAULT 0,
  `Equip2Waffe5` int(11) NOT NULL DEFAULT 0,
  `Equip3Name` varchar(32) NOT NULL DEFAULT 'Equip 3',
  `Equip3Rang` int(11) NOT NULL DEFAULT 1,
  `Equip3Waffe1` int(11) NOT NULL DEFAULT 0,
  `Equip3Waffe2` int(11) NOT NULL DEFAULT 0,
  `Equip3Waffe3` int(11) NOT NULL DEFAULT 0,
  `Equip3Waffe4` int(11) NOT NULL DEFAULT 0,
  `Equip3Waffe5` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`frakid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `frakinfos` (
  `FID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(64) NOT NULL,
  `Kasse` bigint(20) NOT NULL DEFAULT 0,
  `Rang1` varchar(32) DEFAULT NULL,
  `Rang2` varchar(32) DEFAULT NULL,
  `Rang3` varchar(32) DEFAULT NULL,
  `Rang4` varchar(32) DEFAULT NULL,
  `Rang5` varchar(32) DEFAULT NULL,
  `Rang6` varchar(32) DEFAULT NULL,
  `Members` int(11) NOT NULL DEFAULT 0,
  `Mats` int(11) NOT NULL DEFAULT 0,
  `Drogen` int(11) NOT NULL DEFAULT 0,
  `Bomben` int(11) NOT NULL DEFAULT 0,
  `GVerbrecher` int(11) NOT NULL DEFAULT 0,
  `WarGegner` int(11) NOT NULL DEFAULT 0,
  `WarPoints` int(11) NOT NULL DEFAULT 0,
  `Skinordnung` int(11) NOT NULL DEFAULT 0,
  `BaseZugang` int(11) NOT NULL DEFAULT 0,
  `Baseheal` int(11) NOT NULL DEFAULT 0,
  `BND9` int(11) NOT NULL DEFAULT 0,
  `BND10` int(11) NOT NULL DEFAULT 0,
  `BND11` int(11) NOT NULL DEFAULT 0,
  `BND12` int(11) NOT NULL DEFAULT 0,
  `BND13` int(11) NOT NULL DEFAULT 0,
  `BND14` int(11) NOT NULL DEFAULT 0,
  `BND15` int(11) NOT NULL DEFAULT 0,
  `BND16` int(11) NOT NULL DEFAULT 0,
  `BND17` int(11) NOT NULL DEFAULT 0,
  `BND18` int(11) NOT NULL DEFAULT 0,
  `Gangpunkte` int(11) NOT NULL DEFAULT 0,
  `DrogenUpgrade` int(11) NOT NULL DEFAULT 0,
  `AmmunationUpgrade` int(11) NOT NULL DEFAULT 0,
  `BasehealUpgrade` int(11) NOT NULL DEFAULT 0,
  `GangzonenUpgrade` int(11) NOT NULL DEFAULT 0,
  `MatsUpgrade` int(11) NOT NULL DEFAULT 0,
  `Masken` int(11) NOT NULL DEFAULT 0,
  `KidnapCMD` int(11) NOT NULL DEFAULT 0,
  `SelldrugsCMD` int(11) NOT NULL DEFAULT 0,
  `GangfightCMD` int(11) NOT NULL DEFAULT 0,
  `BasehealCMD` int(11) NOT NULL DEFAULT 0,
  `MaskeCMD` int(11) NOT NULL DEFAULT 0,
  `Undercover1` varchar(24) NOT NULL DEFAULT 'Niemand',
  `Undercover2` varchar(24) NOT NULL DEFAULT 'Niemand',
  `Undercover3` varchar(24) NOT NULL DEFAULT 'Niemand',
  `Undercover4` varchar(24) NOT NULL DEFAULT 'Niemand',
  `Undercover5` varchar(24) NOT NULL DEFAULT 'Niemand',
  `Undercover6` varchar(24) NOT NULL DEFAULT 'Niemand',
  `Undercover7` varchar(24) NOT NULL DEFAULT 'Niemand',
  `Undercover8` varchar(24) NOT NULL DEFAULT 'Niemand',
  `Undercover9` varchar(24) NOT NULL DEFAULT 'Niemand',
  `Undercover10` varchar(24) NOT NULL DEFAULT 'Niemand',
  `Gehalt_Rang1` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang2` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang3` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang4` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang5` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang6` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang7` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`FID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `furniture_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `furniture_model` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `model` int(11) NOT NULL DEFAULT 0,
  `price` int(11) NOT NULL DEFAULT 0,
  `catalogid` int(11) NOT NULL DEFAULT 0,
  `modelid` int(11) NOT NULL DEFAULT 0,
  `weight` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `furniture_orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `furniture_id` int(11) NOT NULL,
  `delivery` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `delivered_at` timestamp NULL DEFAULT NULL,
  `userId` int(11) NOT NULL DEFAULT 0,
  `house_id` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `gangzones` (
  `GID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(64) NOT NULL,
  `MinX` float NOT NULL DEFAULT 0,
  `MinY` float NOT NULL DEFAULT 0,
  `MaxX` float NOT NULL DEFAULT 0,
  `MaxY` float NOT NULL DEFAULT 0,
  `Owner` int(11) NOT NULL DEFAULT 0,
  `GangzoneX1` float NOT NULL DEFAULT 0,
  `GangzoneY1` float NOT NULL DEFAULT 0,
  `GangzoneX2` float NOT NULL DEFAULT 0,
  `GangzoneY2` float NOT NULL DEFAULT 0,
  `CTFX` float NOT NULL DEFAULT 0,
  `CTFY` float NOT NULL DEFAULT 0,
  `CTFZ` float NOT NULL DEFAULT 0,
  `Attacker` int(11) NOT NULL DEFAULT 0,
  `Type` int(11) NOT NULL DEFAULT 0,
  `Value` int(11) NOT NULL DEFAULT 0,
  `OwnerPunkte` int(11) NOT NULL DEFAULT 0,
  `AttackerPunkte` int(11) NOT NULL DEFAULT 0,
  `LastFight` int(11) NOT NULL DEFAULT 0,
  `FightTime` int(11) NOT NULL DEFAULT 0,
  `Gebiet` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`GID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `garagen` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Besitzer` varchar(24) NOT NULL DEFAULT '',
  `Preis` int(11) NOT NULL DEFAULT 0,
  `Ort` int(11) NOT NULL DEFAULT 0,
  `Locked` int(11) NOT NULL DEFAULT 0,
  `Mietbar` int(11) NOT NULL DEFAULT 0,
  `Miete` int(11) NOT NULL DEFAULT 0,
  `Pos_X` float NOT NULL DEFAULT 0,
  `Pos_Y` float NOT NULL DEFAULT 0,
  `Pos_Z` float NOT NULL DEFAULT 0,
  `OPos_X` float NOT NULL DEFAULT 0,
  `OPos_Y` float NOT NULL DEFAULT 0,
  `OPos_Z` float NOT NULL DEFAULT 0,
  `OPos_A` float NOT NULL DEFAULT 0,
  `Fahrzeug1` int(11) NOT NULL DEFAULT 0,
  `Fahrzeug2` int(11) NOT NULL DEFAULT 0,
  `Fahrzeug3` int(11) NOT NULL DEFAULT 0,
  `Fahrzeug4` int(11) NOT NULL DEFAULT 0,
  `Fahrzeug5` int(11) NOT NULL DEFAULT 0,
  `Fahrzeug6` int(11) NOT NULL DEFAULT 0,
  `Fahrzeug7` int(11) NOT NULL DEFAULT 0,
  `Fahrzeug8` int(11) NOT NULL DEFAULT 0,
  `Fahrzeug9` int(11) NOT NULL DEFAULT 0,
  `Fahrzeug10` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `garages` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Besitzer` varchar(24) NOT NULL DEFAULT 'Server',
  `PosX` double NOT NULL DEFAULT 0,
  `PosY` double NOT NULL DEFAULT 0,
  `PosZ` double NOT NULL DEFAULT 0,
  `Preis` int(11) NOT NULL DEFAULT 25000,
  `Level` int(11) NOT NULL DEFAULT 1,
  `MaxVehicles` int(11) NOT NULL DEFAULT 2,
  `Locked` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`ID`),
  KEY `Besitzer` (`Besitzer`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `grangnamen` (
  `gid` int(11) NOT NULL,
  `1` varchar(24) NOT NULL DEFAULT 'Rang 1',
  `2` varchar(24) NOT NULL DEFAULT 'Rang 2',
  `3` varchar(24) NOT NULL DEFAULT 'Rang 3',
  `4` varchar(24) NOT NULL DEFAULT 'Rang 4',
  `5` varchar(24) NOT NULL DEFAULT 'Rang 5',
  `6` varchar(24) NOT NULL DEFAULT 'Rang 6',
  `7` varchar(24) NOT NULL DEFAULT 'Rang 7',
  PRIMARY KEY (`gid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `group_members` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `GroupID` int(11) NOT NULL,
  `Member` varchar(24) NOT NULL,
  `Rank` int(11) NOT NULL DEFAULT 1,
  `Joined` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`),
  KEY `GroupID` (`GroupID`),
  KEY `Member` (`Member`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `groups` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(64) NOT NULL,
  `Leader` varchar(24) NOT NULL,
  `Kasse` bigint(20) NOT NULL DEFAULT 0,
  `Level` int(11) NOT NULL DEFAULT 1,
  `MaxMembers` int(11) NOT NULL DEFAULT 10,
  `Created` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`),
  KEY `Leader` (`Leader`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `gruppen` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(32) NOT NULL,
  `Kennzeichen` varchar(32) NOT NULL,
  `Kasse` int(11) NOT NULL DEFAULT 0,
  `GehaltUpgrade` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang1` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang2` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang3` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang4` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang5` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang6` int(11) NOT NULL DEFAULT 0,
  `Gehalt_Rang7` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `hauser` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Besitzer` varchar(24) NOT NULL DEFAULT '',
  `Preis` int(11) NOT NULL DEFAULT 0,
  `Ort` int(11) NOT NULL DEFAULT 0,
  `Typ` int(11) NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `Locked` int(11) NOT NULL DEFAULT 0,
  `Mietbar` int(11) NOT NULL DEFAULT 0,
  `Miete` int(11) NOT NULL DEFAULT 0,
  `Health` int(11) NOT NULL DEFAULT 0,
  `Pos_X` float NOT NULL DEFAULT 0,
  `Pos_Y` float NOT NULL DEFAULT 0,
  `Pos_Z` float NOT NULL DEFAULT 0,
  `IPos_X` float NOT NULL DEFAULT 0,
  `IPos_Y` float NOT NULL DEFAULT 0,
  `IPos_Z` float NOT NULL DEFAULT 0,
  `Gruppe` int(11) NOT NULL DEFAULT 0,
  `GruppenAnzeige` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `housefurnitures` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `HouseID` int(11) NOT NULL,
  `FurnitureID` tinyint(11) NOT NULL,
  `FurnitureX` float NOT NULL,
  `FurnitureY` float NOT NULL,
  `FurnitureZ` float NOT NULL,
  `FurnitureRX` float NOT NULL,
  `FurnitureRY` float NOT NULL,
  `FurnitureRZ` float NOT NULL,
  `FurnitureVW` int(11) NOT NULL,
  `FurnitureInt` int(11) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `houses` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Besitzer` varchar(24) NOT NULL DEFAULT 'Server',
  `PosX` double NOT NULL DEFAULT 0,
  `PosY` double NOT NULL DEFAULT 0,
  `PosZ` double NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `Preis` int(11) NOT NULL DEFAULT 50000,
  `Kasse` int(11) NOT NULL DEFAULT 0,
  `Level` int(11) NOT NULL DEFAULT 1,
  `Miete` int(11) NOT NULL DEFAULT 0,
  `Mieter` varchar(24) DEFAULT NULL,
  `Mietzeit` int(11) NOT NULL DEFAULT 0,
  `Locked` int(11) NOT NULL DEFAULT 1,
  `Storage` text DEFAULT NULL,
  `Upgrade` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  KEY `Besitzer` (`Besitzer`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `items` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Owner` varchar(24) NOT NULL,
  `ItemName` varchar(64) NOT NULL,
  `ItemType` varchar(32) NOT NULL,
  `Amount` int(11) NOT NULL DEFAULT 1,
  `Value` int(11) NOT NULL DEFAULT 0,
  `Data` text DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `Owner` (`Owner`),
  KEY `ItemType` (`ItemType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `job_stats` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Job` int(11) NOT NULL,
  `Level` int(11) NOT NULL DEFAULT 1,
  `EXP` int(11) NOT NULL DEFAULT 0,
  `TotalEarned` bigint(20) NOT NULL DEFAULT 0,
  `JobsCompleted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Name_Job` (`Name`,`Job`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `jobinfos` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(64) NOT NULL,
  `Beschreibung` text DEFAULT NULL,
  `Lohn` int(11) NOT NULL DEFAULT 0,
  `Level` int(11) NOT NULL DEFAULT 1,
  `Gehalt` int(11) NOT NULL DEFAULT 0,
  `EXP` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `licenses` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Auto` int(11) NOT NULL DEFAULT 0,
  `Flug` int(11) NOT NULL DEFAULT 0,
  `LKW` int(11) NOT NULL DEFAULT 0,
  `Motorrad` int(11) NOT NULL DEFAULT 0,
  `Boot` int(11) NOT NULL DEFAULT 0,
  `Waffe` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `mapping_objects` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `modelid` int(11) DEFAULT NULL,
  `X` decimal(10,5) NOT NULL,
  `Y` decimal(10,5) NOT NULL,
  `Z` decimal(10,5) NOT NULL,
  `RX` decimal(10,5) NOT NULL,
  `RY` decimal(10,5) NOT NULL,
  `RZ` decimal(10,5) NOT NULL,
  `worldid` int(11) NOT NULL,
  `interiorid` int(11) NOT NULL,
  `streamdistance` decimal(10,5) NOT NULL,
  `drawdistance` decimal(10,5) NOT NULL,
  `Material1` varchar(256) DEFAULT '|',
  `Material2` varchar(256) DEFAULT '|',
  `Material3` varchar(256) DEFAULT '|',
  `MaterialText` varchar(256) DEFAULT NULL,
  `kommentar` varchar(30) DEFAULT NULL,
  `MaterialText0` varchar(256) DEFAULT NULL,
  `MaterialText1` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `mapping_removes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `modelid` int(11) DEFAULT NULL,
  `centerX` decimal(10,5) NOT NULL,
  `centerY` decimal(10,5) NOT NULL,
  `centerZ` decimal(10,5) NOT NULL,
  `radius` decimal(10,5) NOT NULL,
  `kommentar` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `networktowers` (
  `id` int(11) NOT NULL,
  `X` float NOT NULL,
  `Y` float NOT NULL,
  `Z` float NOT NULL,
  `HP` int(11) NOT NULL DEFAULT 100,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `newskiosk` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `X` float NOT NULL DEFAULT 0,
  `Y` float NOT NULL DEFAULT 0,
  `Z` float NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `VirtualWorld` int(11) NOT NULL DEFAULT 0,
  `nkX` float NOT NULL DEFAULT 0,
  `nkY` float NOT NULL DEFAULT 0,
  `nkZ` float NOT NULL DEFAULT 0,
  `ZeitungAmount` int(11) NOT NULL DEFAULT 0,
  `Ersteller` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `newspaper` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(64) NOT NULL,
  `lines` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `newspaper_lines` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `text` varchar(128) NOT NULL,
  `newspaperid` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `newspaperid` (`newspaperid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `oldtickets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Text` varchar(256) NOT NULL,
  `Uhrzeit` varchar(16) NOT NULL,
  `Datum` varchar(16) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `parties` (
  `id` int(11) NOT NULL,
  `name` varchar(32) NOT NULL,
  `memberlimit` int(11) NOT NULL,
  `vehiclelimit` int(11) NOT NULL,
  `founder` varchar(24) NOT NULL,
  `upgrades` varchar(24) NOT NULL,
  `rankName1` varchar(24) NOT NULL,
  `rankName2` varchar(24) NOT NULL,
  `rankName3` varchar(24) NOT NULL,
  `centralconfirmed` int(11) NOT NULL,
  `centralpos` varchar(24) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `phone_contacts` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Owner` varchar(24) NOT NULL,
  `Name` varchar(32) NOT NULL,
  `Number` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `Owner` (`Owner`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `phone_messages` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Sender` varchar(24) NOT NULL,
  `Receiver` varchar(24) NOT NULL,
  `Message` text NOT NULL,
  `Timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `Read` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  KEY `Sender` (`Sender`),
  KEY `Receiver` (`Receiver`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `player_coupons` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `couponId` int(11) NOT NULL,
  `servertime` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `player_jobskills` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `jobId` int(11) NOT NULL,
  `skill` int(11) NOT NULL DEFAULT 0,
  `level` int(11) NOT NULL DEFAULT 0,
  `amount` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_job` (`user_id`,`jobId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `player_objects` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` varchar(24) NOT NULL DEFAULT '',
  `model` int(11) NOT NULL DEFAULT 0,
  `x` float NOT NULL DEFAULT 0,
  `y` float NOT NULL DEFAULT 0,
  `z` float NOT NULL DEFAULT 0,
  `rx` float NOT NULL DEFAULT 0,
  `ry` float NOT NULL DEFAULT 0,
  `rz` float NOT NULL DEFAULT 0,
  `interior` int(11) NOT NULL DEFAULT 0,
  `virtualworld` int(11) NOT NULL DEFAULT 0,
  `modelid` int(11) NOT NULL DEFAULT 0,
  `user_id` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `player_protocol` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(11) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `player_titles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `titleId` int(11) NOT NULL,
  `unlocked` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0,
  `amount` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_title` (`user_id`,`titleId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `races` (
  `race` varchar(32) NOT NULL,
  `X1` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y1` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z1` float(10,4) NOT NULL DEFAULT 0.0000,
  `X2` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y2` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z2` float(10,4) NOT NULL DEFAULT 0.0000,
  `X3` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y3` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z3` float(10,4) NOT NULL DEFAULT 0.0000,
  `X4` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y4` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z4` float(10,4) NOT NULL DEFAULT 0.0000,
  `X5` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y5` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z5` float(10,4) NOT NULL DEFAULT 0.0000,
  `X6` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y6` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z6` float(10,4) NOT NULL DEFAULT 0.0000,
  `X7` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y7` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z7` float(10,4) NOT NULL DEFAULT 0.0000,
  `X8` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y8` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z8` float(10,4) NOT NULL DEFAULT 0.0000,
  `X9` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y9` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z9` float(10,4) NOT NULL DEFAULT 0.0000,
  `X10` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y10` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z10` float(10,4) NOT NULL DEFAULT 0.0000,
  `X11` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y11` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z11` float(10,4) NOT NULL DEFAULT 0.0000,
  `X12` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y12` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z12` float(10,4) NOT NULL DEFAULT 0.0000,
  `X13` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y13` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z13` float(10,4) NOT NULL DEFAULT 0.0000,
  `X14` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y14` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z14` float(10,4) NOT NULL DEFAULT 0.0000,
  `X15` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y15` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z15` float(10,4) NOT NULL DEFAULT 0.0000,
  `X16` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y16` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z16` float(10,4) NOT NULL DEFAULT 0.0000,
  `X17` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y17` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z17` float(10,4) NOT NULL DEFAULT 0.0000,
  `X18` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y18` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z18` float(10,4) NOT NULL DEFAULT 0.0000,
  `X19` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y19` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z19` float(10,4) NOT NULL DEFAULT 0.0000,
  `X20` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y20` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z20` float(10,4) NOT NULL DEFAULT 0.0000,
  `X21` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y21` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z21` float(10,4) NOT NULL DEFAULT 0.0000,
  `X22` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y22` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z22` float(10,4) NOT NULL DEFAULT 0.0000,
  `X23` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y23` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z23` float(10,4) NOT NULL DEFAULT 0.0000,
  `X24` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y24` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z24` float(10,4) NOT NULL DEFAULT 0.0000,
  `X25` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y25` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z25` float(10,4) NOT NULL DEFAULT 0.0000,
  `X26` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y26` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z26` float(10,4) NOT NULL DEFAULT 0.0000,
  `X27` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y27` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z27` float(10,4) NOT NULL DEFAULT 0.0000,
  `X28` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y28` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z28` float(10,4) NOT NULL DEFAULT 0.0000,
  `X29` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y29` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z29` float(10,4) NOT NULL DEFAULT 0.0000,
  `X30` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y30` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z30` float(10,4) NOT NULL DEFAULT 0.0000,
  `X31` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y31` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z31` float(10,4) NOT NULL DEFAULT 0.0000,
  `X32` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y32` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z32` float(10,4) NOT NULL DEFAULT 0.0000,
  `X33` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y33` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z33` float(10,4) NOT NULL DEFAULT 0.0000,
  `X34` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y34` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z34` float(10,4) NOT NULL DEFAULT 0.0000,
  `X35` float(10,4) NOT NULL DEFAULT 0.0000,
  `Y35` float(10,4) NOT NULL DEFAULT 0.0000,
  `Z35` float(10,4) NOT NULL DEFAULT 0.0000,
  PRIMARY KEY (`race`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `rangnamen` (
  `frakid` int(11) NOT NULL,
  `1` varchar(24) NOT NULL DEFAULT 'Rang 1',
  `2` varchar(24) NOT NULL DEFAULT 'Rang 2',
  `3` varchar(24) NOT NULL DEFAULT 'Rang 3',
  `4` varchar(24) NOT NULL DEFAULT 'Rang 4',
  `5` varchar(24) NOT NULL DEFAULT 'Rang 5',
  `6` varchar(24) NOT NULL DEFAULT 'Rang 6',
  `7` varchar(24) NOT NULL DEFAULT 'Rang 7',
  `T1` varchar(24) NOT NULL DEFAULT 'Rang 1',
  `T2` varchar(24) NOT NULL DEFAULT 'Rang 2',
  `T3` varchar(24) NOT NULL DEFAULT 'Rang 3',
  `T4` varchar(24) NOT NULL DEFAULT 'Rang 4',
  `T5` varchar(24) NOT NULL DEFAULT 'Rang 5',
  `T6` varchar(24) NOT NULL DEFAULT 'Rang 6',
  `T7` varchar(24) NOT NULL DEFAULT 'Rang 7',
  PRIMARY KEY (`frakid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `regierung` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(64) NOT NULL DEFAULT '',
  `Value` varchar(256) DEFAULT NULL,
  `Steuern` int(11) NOT NULL DEFAULT 70,
  `Kasse` int(11) NOT NULL DEFAULT 0,
  `SteuernHaus` int(11) NOT NULL DEFAULT 215,
  `SteuernKFZ` int(11) NOT NULL DEFAULT 400,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `robberies` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `x` float NOT NULL DEFAULT 0,
  `y` float NOT NULL DEFAULT 0,
  `z` float NOT NULL DEFAULT 0,
  `interior` int(11) NOT NULL DEFAULT 0,
  `virtualworld` int(11) NOT NULL DEFAULT 0,
  `reward` int(11) NOT NULL DEFAULT 0,
  `cooldown` int(11) NOT NULL DEFAULT 0,
  `posx` float NOT NULL DEFAULT 0,
  `posy` float NOT NULL DEFAULT 0,
  `posz` float NOT NULL DEFAULT 0,
  `interiorid` int(11) NOT NULL DEFAULT 0,
  `amount` int(11) NOT NULL DEFAULT 0,
  `requiredtime` int(11) NOT NULL DEFAULT 0,
  `safetimer` int(11) NOT NULL DEFAULT 0,
  `recamount` int(11) NOT NULL DEFAULT 0,
  `recby` varchar(24) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `server_actors` (
  `id` int(12) NOT NULL AUTO_INCREMENT,
  `name` varchar(24) NOT NULL,
  `x` float NOT NULL,
  `y` float NOT NULL,
  `z` float NOT NULL,
  `a` float NOT NULL,
  `animation` int(12) NOT NULL,
  `skin` int(12) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `server_busroutes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `color` varchar(16) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `skill` int(11) DEFAULT NULL,
  `bonusmoney` int(11) DEFAULT NULL,
  `jobexpbonus` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `server_busroutes_cps` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `busRoute` int(11) DEFAULT NULL,
  `checkpoint` varchar(256) DEFAULT '|',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `server_economy` (
  `economyId` int(12) NOT NULL,
  `value` int(12) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`economyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `server_enterexits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Enter` varchar(256) DEFAULT '|',
  `Exit` varchar(256) DEFAULT '|',
  `Name` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `server_pickups` (
  `id` int(12) NOT NULL AUTO_INCREMENT,
  `x` float NOT NULL,
  `y` float NOT NULL,
  `z` float NOT NULL,
  `model` int(12) NOT NULL,
  `world` int(12) NOT NULL,
  `interior` int(12) NOT NULL,
  `type` int(12) NOT NULL,
  `text` varchar(256) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `server_stats` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `StatName` varchar(64) NOT NULL,
  `StatValue` bigint(20) NOT NULL DEFAULT 0,
  `LastUpdated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`ID`),
  UNIQUE KEY `StatName` (`StatName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `server_timeline` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(11) NOT NULL,
  `tagId` int(11) NOT NULL,
  `description` varchar(256) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `serverlager` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `item` varchar(64) NOT NULL,
  `amount` int(11) NOT NULL DEFAULT 0,
  `drucker_farbe` int(11) NOT NULL DEFAULT 50,
  `drucker_papier` int(11) NOT NULL DEFAULT 100,
  `it_lager_papier` int(11) NOT NULL DEFAULT 0,
  `it_lager_farbe` int(11) NOT NULL DEFAULT 0,
  `it_lager_newspaper` int(11) NOT NULL DEFAULT 0,
  `it_lager_newspaper_id` int(11) NOT NULL DEFAULT 0,
  `it_newspaper_price` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `serverlog_easter` (
  `logID` int(11) NOT NULL AUTO_INCREMENT,
  `userID` int(11) NOT NULL,
  `content` varchar(128) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`logID`),
  KEY `userID` (`userID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `skinordnung` (
  `frakid` int(11) NOT NULL,
  `Rang1` int(11) NOT NULL DEFAULT 0,
  `Rang2` int(11) NOT NULL DEFAULT 0,
  `Rang3` int(11) NOT NULL DEFAULT 0,
  `Rang4` int(11) NOT NULL DEFAULT 0,
  `Rang5` int(11) NOT NULL DEFAULT 0,
  `Rang6` int(11) NOT NULL DEFAULT 0,
  `Rang7` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`frakid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `slot_machines` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `X` float NOT NULL,
  `Y` float NOT NULL,
  `Z` float NOT NULL,
  `ROTATION` float NOT NULL DEFAULT 0,
  `ENTRY_FEE` int(11) NOT NULL DEFAULT 0,
  `POOL_ID` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `speed_cameras` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `PosX` double NOT NULL DEFAULT 0,
  `PosY` double NOT NULL DEFAULT 0,
  `PosZ` double NOT NULL DEFAULT 0,
  `SpeedLimit` int(11) NOT NULL DEFAULT 80,
  `Fine` int(11) NOT NULL DEFAULT 500,
  `Defekt` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `spraytags` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `X` float NOT NULL DEFAULT 0,
  `Y` float NOT NULL DEFAULT 0,
  `Z` float NOT NULL DEFAULT 0,
  `Sprayed` int(11) NOT NULL DEFAULT 0,
  `Sprayer` varchar(24) DEFAULT NULL,
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `RotX` float NOT NULL DEFAULT 0,
  `RotY` float NOT NULL DEFAULT 0,
  `RotZ` float NOT NULL DEFAULT 0,
  `FactionID` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `stores` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Besitzer` varchar(24) NOT NULL DEFAULT '',
  `Preis` int(11) NOT NULL DEFAULT 0,
  `Kasse` int(11) NOT NULL DEFAULT 0,
  `Navi` int(11) NOT NULL DEFAULT 0,
  `Handy` int(11) NOT NULL DEFAULT 0,
  `Telefonbuch` int(11) NOT NULL DEFAULT 0,
  `Repairkit` int(11) NOT NULL DEFAULT 0,
  `Kamera` int(11) NOT NULL DEFAULT 0,
  `Pos_X` float NOT NULL DEFAULT 0,
  `Pos_Y` float NOT NULL DEFAULT 0,
  `Pos_Z` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `streetschilder` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Text` varchar(256) NOT NULL DEFAULT '',
  `X` float NOT NULL DEFAULT 0,
  `Y` float NOT NULL DEFAULT 0,
  `Z` float NOT NULL DEFAULT 0,
  `ModelID` int(11) NOT NULL DEFAULT 0,
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `PosA` float NOT NULL DEFAULT 0,
  `createdby` varchar(24) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `suptickets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Text` varchar(256) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `tankstellen` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Besitzer` varchar(24) NOT NULL DEFAULT '',
  `Beschreibung` varchar(64) DEFAULT NULL,
  `Preis` int(11) NOT NULL DEFAULT 0,
  `Kasse` int(11) NOT NULL DEFAULT 0,
  `Benzin` int(11) NOT NULL DEFAULT 0,
  `Benzin Preis` int(11) NOT NULL DEFAULT 0,
  `Diesel` int(11) NOT NULL DEFAULT 0,
  `Diesel Preis` int(11) NOT NULL DEFAULT 0,
  `Kerosin` int(11) NOT NULL DEFAULT 0,
  `Kerosin Preis` int(11) NOT NULL DEFAULT 0,
  `Benzin Liter` int(11) NOT NULL DEFAULT 0,
  `Diesel Liter` int(11) NOT NULL DEFAULT 0,
  `Kerosin Liter` int(11) NOT NULL DEFAULT 0,
  `TPos_X1` float NOT NULL DEFAULT 0,
  `TPos_Y1` float NOT NULL DEFAULT 0,
  `TPos_Z1` float NOT NULL DEFAULT 0,
  `TPos_X2` float NOT NULL DEFAULT 0,
  `TPos_Y2` float NOT NULL DEFAULT 0,
  `TPos_Z2` float NOT NULL DEFAULT 0,
  `EPos_X` float NOT NULL DEFAULT 0,
  `EPos_Y` float NOT NULL DEFAULT 0,
  `EPos_Z` float NOT NULL DEFAULT 0,
  `S_PosX` float NOT NULL DEFAULT 0,
  `S_PosY` float NOT NULL DEFAULT 0,
  `S_PosZ` float NOT NULL DEFAULT 0,
  `S_PosR` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `timebans` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Reason` varchar(128) NOT NULL DEFAULT '',
  `Admin` varchar(24) NOT NULL DEFAULT '',
  `BanTime` int(11) NOT NULL DEFAULT 0,
  `UnbanTime` int(11) NOT NULL DEFAULT 0,
  `Timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `Teammitglied` varchar(24) NOT NULL DEFAULT '',
  `Bangrund` varchar(128) NOT NULL DEFAULT '',
  `Uhrzeit` varchar(32) NOT NULL DEFAULT '',
  `Datum` varchar(32) NOT NULL DEFAULT '',
  `serv_Data` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `vehicle_radios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `radioName` varchar(64) NOT NULL,
  `radioUrl` varchar(256) NOT NULL,
  `radioColor` varchar(16) NOT NULL DEFAULT 'FFFFFF',
  `radioActive` tinyint(4) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `vehicles` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `DatabaseID` int(11) NOT NULL DEFAULT 0,
  `Model` int(11) NOT NULL DEFAULT 411,
  `Besitzer` varchar(24) NOT NULL DEFAULT '',
  `PosX` double NOT NULL DEFAULT 0,
  `PosY` double NOT NULL DEFAULT 0,
  `PosZ` double NOT NULL DEFAULT 0,
  `PosA` double NOT NULL DEFAULT 0,
  `Color1` int(11) NOT NULL DEFAULT 1,
  `Color2` int(11) NOT NULL DEFAULT 1,
  `Fraktion` int(11) NOT NULL DEFAULT 0,
  `Paintjob` int(11) NOT NULL DEFAULT -1,
  `Plate` varchar(12) NOT NULL DEFAULT 'ROSA2025',
  `Health` float NOT NULL DEFAULT 1000,
  `Fuel` float NOT NULL DEFAULT 100,
  `Locked` int(11) NOT NULL DEFAULT 1,
  `Impounded` int(11) NOT NULL DEFAULT 0,
  `Garage` int(11) NOT NULL DEFAULT 0,
  `Neon` int(11) NOT NULL DEFAULT 0,
  `NeonColor` varchar(12) NOT NULL DEFAULT '255,255,255',
  `Tuning` text DEFAULT NULL,
  `Created` timestamp NOT NULL DEFAULT current_timestamp(),
  `ModelID` int(11) NOT NULL DEFAULT 0,
  `PositionX` float NOT NULL DEFAULT 0,
  `PositionY` float NOT NULL DEFAULT 0,
  `PositionZ` float NOT NULL DEFAULT 0,
  `PositionA` float NOT NULL DEFAULT 0,
  `Farbe1` int(11) NOT NULL DEFAULT 0,
  `Farbe2` int(11) NOT NULL DEFAULT 0,
  `Gruppe` int(11) NOT NULL DEFAULT 0,
  `Autohaus` int(11) NOT NULL DEFAULT 0,
  `Nebenjob` int(11) NOT NULL DEFAULT 0,
  `GPark` int(11) NOT NULL DEFAULT 0,
  `Fahrschule` int(11) NOT NULL DEFAULT 0,
  `Abgeschleppt` int(11) NOT NULL DEFAULT 0,
  `Parkkralle` int(11) NOT NULL DEFAULT 0,
  `Kilometer` int(11) NOT NULL DEFAULT 0,
  `Rang` int(11) NOT NULL DEFAULT 0,
  `Preis` int(11) NOT NULL DEFAULT 0,
  `Spoiler` int(11) NOT NULL DEFAULT 0,
  `Hood` int(11) NOT NULL DEFAULT 0,
  `Roof` int(11) NOT NULL DEFAULT 0,
  `Sideskirt` int(11) NOT NULL DEFAULT 0,
  `Lamps` int(11) NOT NULL DEFAULT 0,
  `Nitro` int(11) NOT NULL DEFAULT 0,
  `Exhaust` int(11) NOT NULL DEFAULT 0,
  `Wheels` int(11) NOT NULL DEFAULT 0,
  `Stereo` int(11) NOT NULL DEFAULT 0,
  `Hydraulics` int(11) NOT NULL DEFAULT 0,
  `TuningGemeldet` int(11) NOT NULL DEFAULT 0,
  `Front Bumper` int(11) NOT NULL DEFAULT 0,
  `Rear Bumper` int(11) NOT NULL DEFAULT 0,
  `Vent Right` int(11) NOT NULL DEFAULT 0,
  `Vent Left` int(11) NOT NULL DEFAULT 0,
  `Panels` int(11) NOT NULL DEFAULT 0,
  `Doors` int(11) NOT NULL DEFAULT 0,
  `Lights` int(11) NOT NULL DEFAULT 0,
  `Tires` int(11) NOT NULL DEFAULT 0,
  `Geld` int(11) NOT NULL DEFAULT 0,
  `Drogen` int(11) NOT NULL DEFAULT 0,
  `JobEXP` int(11) NOT NULL DEFAULT 0,
  `upgradeRespawn` int(11) NOT NULL DEFAULT 0,
  `NeonFarbe` int(11) NOT NULL DEFAULT 0,
  `Kennzeichen` varchar(32) NOT NULL DEFAULT '',
  `Tank` float NOT NULL DEFAULT 100,
  PRIMARY KEY (`ID`),
  KEY `Besitzer` (`Besitzer`),
  KEY `Fraktion` (`Fraktion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `vip` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(24) NOT NULL,
  `Level` int(11) NOT NULL DEFAULT 0,
  `ExpireTime` int(11) NOT NULL DEFAULT 0,
  `Benefits` text DEFAULT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Teammitglied` varchar(24) NOT NULL DEFAULT '',
  `Uhrzeit` varchar(32) NOT NULL DEFAULT '',
  `Datum` varchar(32) NOT NULL DEFAULT '',
  `serv_Data` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `Name` (`Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `werbetafel` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Text` varchar(256) NOT NULL,
  `X` float NOT NULL DEFAULT 0,
  `Y` float NOT NULL DEFAULT 0,
  `Z` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `wood_buyers` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Skin` int(11) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `PosA` float NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `wood_trees` (
  `ID` int(12) NOT NULL,
  `PosX` float NOT NULL,
  `PosY` float NOT NULL,
  `PosZ` float NOT NULL,
  `RotX` float NOT NULL,
  `RotY` float NOT NULL,
  `RotZ` float NOT NULL,
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

CREATE TABLE IF NOT EXISTS `zz_colucp_transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Kontoinhaber` varchar(32) NOT NULL,
  `Sender` varchar(32) NOT NULL,
  `Betrag` int(11) NOT NULL,
  `Verwendungszweck` varchar(128) NOT NULL,
  `Datum` varchar(16) NOT NULL,
  `Uhrzeit` varchar(16) NOT NULL,
  `serv_Data` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

