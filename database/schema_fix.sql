-- Rosalife: gleicht die Datenbank an den Gamemode an.
-- Ergaenzt fehlende Spalten und Tabellen. Es wird nichts geloescht.
-- Kann mehrfach ausgefuehrt werden (MariaDB und MySQL 8).
-- Vorher ein Backup der Datenbank machen!
-- Import: in phpMyAdmin die Datenbank rosalife2025 auswaehlen und diese Datei importieren.

DELIMITER $$
DROP PROCEDURE IF EXISTS `rl_addcol`$$
CREATE PROCEDURE `rl_addcol`(IN tbl VARCHAR(64), IN col VARCHAR(64), IN def VARCHAR(255))
BEGIN
  IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name = tbl AND column_name = col) THEN
    SET @rl_sql = CONCAT('ALTER TABLE `', tbl, '` ADD COLUMN `', col, '` ', def);
    PREPARE rl_stmt FROM @rl_sql;
    EXECUTE rl_stmt;
    DEALLOCATE PREPARE rl_stmt;
  END IF;
END$$
DELIMITER ;

-- Fahrzeuge
CALL rl_addcol('vehicles', 'ModelID', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'PositionX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'PositionY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'PositionZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'PositionA', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Farbe1', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Farbe2', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Gruppe', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Autohaus', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Nebenjob', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'GPark', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Fahrschule', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Abgeschleppt', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Parkkralle', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Kilometer', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Rang', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Preis', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Spoiler', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Hood', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Roof', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Sideskirt', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Lamps', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Nitro', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Exhaust', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Wheels', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Stereo', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Hydraulics', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'TuningGemeldet', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Front Bumper', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Rear Bumper', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Vent Right', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Vent Left', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Panels', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Doors', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Lights', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Tires', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Geld', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Drogen', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'JobEXP', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'upgradeRespawn', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'NeonFarbe', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vehicles', 'Kennzeichen', 'VARCHAR(32) NOT NULL DEFAULT ''''');
CALL rl_addcol('vehicles', 'Tank', 'FLOAT NOT NULL DEFAULT 100');
UPDATE `vehicles` SET `ModelID`=`Model`, `PositionX`=`PosX`, `PositionY`=`PosY`, `PositionZ`=`PosZ`, `PositionA`=`PosA`, `Farbe1`=`Color1`, `Farbe2`=`Color2`, `Kennzeichen`=`Plate`, `Tank`=`Fuel`, `Abgeschleppt`=`Impounded` WHERE `ModelID`=0;

-- Accounts
CALL rl_addcol('accounts', 'Akte', 'VARCHAR(512) NOT NULL DEFAULT ''Keine Einträge vorhanden.''');
CALL rl_addcol('accounts', 'Kontakt1', 'VARCHAR(32) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('accounts', 'Kontakt2', 'VARCHAR(32) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('accounts', 'Kontakt3', 'VARCHAR(32) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('accounts', 'Kontakt4', 'VARCHAR(32) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('accounts', 'Kontakt5', 'VARCHAR(32) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('accounts', 'eastereggsfound', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'is_email_verified', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'VPNOK', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'ACEnable', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBrilleOffX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBrilleOffY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBrilleOffZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBrilleRotX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBrilleRotY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBrilleRotZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBrilleScaX', 'FLOAT NOT NULL DEFAULT 1');
CALL rl_addcol('accounts', 'sVictimBrilleScaY', 'FLOAT NOT NULL DEFAULT 1');
CALL rl_addcol('accounts', 'sVictimBrilleScaZ', 'FLOAT NOT NULL DEFAULT 1');
CALL rl_addcol('accounts', 'sVictimCapOffX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimCapOffY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimCapOffZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimCapRotX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimCapRotY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimCapRotZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimCapScaX', 'FLOAT NOT NULL DEFAULT 1');
CALL rl_addcol('accounts', 'sVictimCapScaY', 'FLOAT NOT NULL DEFAULT 1');
CALL rl_addcol('accounts', 'sVictimCapScaZ', 'FLOAT NOT NULL DEFAULT 1');
CALL rl_addcol('accounts', 'sVictimBandanaOffX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBandanaOffY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBandanaOffZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBandanaRotX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBandanaRotY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBandanaRotZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('accounts', 'sVictimBandanaScaX', 'FLOAT NOT NULL DEFAULT 1');
CALL rl_addcol('accounts', 'sVictimBandanaScaY', 'FLOAT NOT NULL DEFAULT 1');
CALL rl_addcol('accounts', 'sVictimBandanaScaZ', 'FLOAT NOT NULL DEFAULT 1');

-- Bans und VIP
CALL rl_addcol('accbans', 'Teammitglied', 'VARCHAR(24) NOT NULL DEFAULT ''''');
CALL rl_addcol('accbans', 'Bangrund', 'VARCHAR(128) NOT NULL DEFAULT ''''');
CALL rl_addcol('accbans', 'Uhrzeit', 'VARCHAR(32) NOT NULL DEFAULT ''''');
CALL rl_addcol('accbans', 'Datum', 'VARCHAR(32) NOT NULL DEFAULT ''''');
CALL rl_addcol('timebans', 'Teammitglied', 'VARCHAR(24) NOT NULL DEFAULT ''''');
CALL rl_addcol('timebans', 'Bangrund', 'VARCHAR(128) NOT NULL DEFAULT ''''');
CALL rl_addcol('timebans', 'Uhrzeit', 'VARCHAR(32) NOT NULL DEFAULT ''''');
CALL rl_addcol('timebans', 'Datum', 'VARCHAR(32) NOT NULL DEFAULT ''''');
CALL rl_addcol('vip', 'Teammitglied', 'VARCHAR(24) NOT NULL DEFAULT ''''');
CALL rl_addcol('vip', 'Uhrzeit', 'VARCHAR(32) NOT NULL DEFAULT ''''');
CALL rl_addcol('vip', 'Datum', 'VARCHAR(32) NOT NULL DEFAULT ''''');
CALL rl_addcol('timebans', 'serv_Data', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('vip', 'serv_Data', 'INT NOT NULL DEFAULT 0');

-- Fraktionen
CALL rl_addcol('drogenpflanzen', 'Besitzer', 'VARCHAR(24) NOT NULL DEFAULT ''''');
CALL rl_addcol('drogenpflanzen', 'PosX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('drogenpflanzen', 'PosY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('drogenpflanzen', 'PosZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('drogenpflanzen', 'Reife', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('drogenpflanzen', 'FrakID', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('newskiosk', 'nkX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('newskiosk', 'nkY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('newskiosk', 'nkZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('newskiosk', 'ZeitungAmount', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('newskiosk', 'Ersteller', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('airdroppos', 'x', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('airdroppos', 'y', 'FLOAT NOT NULL DEFAULT 0');
UPDATE `airdroppos` SET `x`=`posX`, `y`=`posY` WHERE `x`=0 AND `y`=0;
CALL rl_addcol('blitzer', 'Ersteller', 'VARCHAR(24) NOT NULL DEFAULT ''''');
CALL rl_addcol('blitzer', 'Ort', 'VARCHAR(32) NOT NULL DEFAULT ''''');
CALL rl_addcol('blitzer', 'Geschwindigkeit', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('blitzer', 'PosX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('blitzer', 'PosY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('blitzer', 'PosZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('blitzer', 'PosA', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'GangzoneX1', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'GangzoneY1', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'GangzoneX2', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'GangzoneY2', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'CTFX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'CTFY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'CTFZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'Attacker', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'Type', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'Value', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'OwnerPunkte', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'AttackerPunkte', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'LastFight', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'FightTime', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gangzones', 'Gebiet', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('regierung', 'Steuern', 'INT NOT NULL DEFAULT 70');
CALL rl_addcol('regierung', 'Kasse', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('regierung', 'SteuernHaus', 'INT NOT NULL DEFAULT 215');
CALL rl_addcol('regierung', 'SteuernKFZ', 'INT NOT NULL DEFAULT 400');
CALL rl_addcol('spraytags', 'PosX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('spraytags', 'PosY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('spraytags', 'PosZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('spraytags', 'RotX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('spraytags', 'RotY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('spraytags', 'RotZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('spraytags', 'FactionID', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('streetschilder', 'ModelID', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('streetschilder', 'PosX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('streetschilder', 'PosY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('streetschilder', 'PosZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('streetschilder', 'PosA', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('streetschilder', 'createdby', 'VARCHAR(24) NOT NULL DEFAULT ''''');
CALL rl_addcol('frakinfos', 'Undercover1', 'VARCHAR(24) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('frakinfos', 'Undercover2', 'VARCHAR(24) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('frakinfos', 'Undercover3', 'VARCHAR(24) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('frakinfos', 'Undercover4', 'VARCHAR(24) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('frakinfos', 'Undercover5', 'VARCHAR(24) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('frakinfos', 'Undercover6', 'VARCHAR(24) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('frakinfos', 'Undercover7', 'VARCHAR(24) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('frakinfos', 'Undercover8', 'VARCHAR(24) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('frakinfos', 'Undercover9', 'VARCHAR(24) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('frakinfos', 'Undercover10', 'VARCHAR(24) NOT NULL DEFAULT ''Niemand''');
CALL rl_addcol('frakinfos', 'Gehalt_Rang1', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('frakinfos', 'Gehalt_Rang2', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('frakinfos', 'Gehalt_Rang3', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('frakinfos', 'Gehalt_Rang4', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('frakinfos', 'Gehalt_Rang5', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('frakinfos', 'Gehalt_Rang6', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('frakinfos', 'Gehalt_Rang7', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gruppen', 'Gehalt_Rang1', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gruppen', 'Gehalt_Rang2', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gruppen', 'Gehalt_Rang3', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gruppen', 'Gehalt_Rang4', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gruppen', 'Gehalt_Rang5', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gruppen', 'Gehalt_Rang6', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('gruppen', 'Gehalt_Rang7', 'INT NOT NULL DEFAULT 0');

-- Geschaefte, Jobs und Sonstiges
CALL rl_addcol('ammunation', 'Besitzer', 'VARCHAR(24) NOT NULL DEFAULT ''''');
CALL rl_addcol('ammunation', 'Pos_X', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Pos_Y', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Pos_Z', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Preis', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Kasse', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Armour', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Schlagring', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Messer', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Baseball', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Deagle', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'MP5', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'AK', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'M4', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Sniper', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('ammunation', 'Fallschirm', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('robberies', 'posx', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('robberies', 'posy', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('robberies', 'posz', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('robberies', 'interiorid', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('robberies', 'amount', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('robberies', 'requiredtime', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('robberies', 'safetimer', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('robberies', 'recamount', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('robberies', 'recby', 'VARCHAR(24) NOT NULL DEFAULT ''''');
CALL rl_addcol('foodstood', 'modelid', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('foodstood', 'Actorskin', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('foodstood', 'text', 'VARCHAR(128) NOT NULL DEFAULT ''''');
CALL rl_addcol('foodstood', 'rotx', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('foodstood', 'roty', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('foodstood', 'rotz', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('foodstood', 'ActorX', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('foodstood', 'ActorY', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('foodstood', 'ActorZ', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('foodstood', 'ActorRot', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('eventboxen', 'ObjectID', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('eventboxen', 'Gift', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('eventboxen', 'Pos_X', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('eventboxen', 'Pos_Y', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('eventboxen', 'Pos_Z', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('jobinfos', 'Gehalt', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('jobinfos', 'EXP', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('carinfos', 'Freikaufpreis', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('player_objects', 'modelid', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('player_objects', 'user_id', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('casino_pools', 'POOL', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('casino_pools', 'TOTAL_WINNINGS', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('casino_pools', 'TOTAL_GAMBLED', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('furniture_model', 'catalogid', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('furniture_model', 'modelid', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('furniture_model', 'weight', 'FLOAT NOT NULL DEFAULT 0');
CALL rl_addcol('furniture_orders', 'userId', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('furniture_orders', 'house_id', 'INT NOT NULL DEFAULT 0');
CALL rl_addcol('mapping_objects', 'MaterialText1', 'VARCHAR(255) DEFAULT NULL');

-- Alte Pflichtspalten ohne Standardwert, die der Gamemode nicht fuellt
ALTER TABLE `furniture_orders` MODIFY `user_id` INT NOT NULL DEFAULT 0;
ALTER TABLE `foodstood` MODIFY `name` VARCHAR(64) NOT NULL DEFAULT '';
ALTER TABLE `eventboxen` MODIFY `Text` VARCHAR(256) NOT NULL DEFAULT '';
ALTER TABLE `streetschilder` MODIFY `Text` VARCHAR(256) NOT NULL DEFAULT '';
ALTER TABLE `player_objects` MODIFY `owner` VARCHAR(24) NOT NULL DEFAULT '';
ALTER TABLE `regierung` MODIFY `Name` VARCHAR(64) NOT NULL DEFAULT '';

ALTER TABLE `races` MODIFY `X1` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y1` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z1` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X2` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y2` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z2` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X3` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y3` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z3` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X4` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y4` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z4` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X5` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y5` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z5` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X6` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y6` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z6` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X7` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y7` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z7` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X8` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y8` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z8` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X9` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y9` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z9` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X10` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y10` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z10` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X11` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y11` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z11` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X12` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y12` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z12` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X13` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y13` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z13` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X14` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y14` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z14` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X15` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y15` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z15` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X16` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y16` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z16` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X17` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y17` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z17` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X18` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y18` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z18` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X19` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y19` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z19` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X20` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y20` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z20` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X21` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y21` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z21` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X22` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y22` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z22` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X23` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y23` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z23` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X24` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y24` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z24` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X25` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y25` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z25` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X26` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y26` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z26` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X27` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y27` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z27` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X28` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y28` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z28` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X29` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y29` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z29` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X30` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y30` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z30` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X31` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y31` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z31` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X32` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y32` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z32` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X33` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y33` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z33` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X34` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y34` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z34` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `X35` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Y35` FLOAT(10,4) NOT NULL DEFAULT 0, MODIFY `Z35` FLOAT(10,4) NOT NULL DEFAULT 0;

-- Im Gamemode bedeutet ein leerer Besitzer "zu verkaufen". Mit dem alten
-- Standardwert 'Server' galten neu erstellte Haeuser usw. nach einem Neustart als verkauft.
ALTER TABLE `vehicles` MODIFY `Besitzer` VARCHAR(24) NOT NULL DEFAULT '';
UPDATE `vehicles` SET `Besitzer`='' WHERE `Besitzer`='Server';
ALTER TABLE `hauser` MODIFY `Besitzer` VARCHAR(24) NOT NULL DEFAULT '';
UPDATE `hauser` SET `Besitzer`='' WHERE `Besitzer`='Server';
ALTER TABLE `garagen` MODIFY `Besitzer` VARCHAR(24) NOT NULL DEFAULT '';
UPDATE `garagen` SET `Besitzer`='' WHERE `Besitzer`='Server';
ALTER TABLE `stores` MODIFY `Besitzer` VARCHAR(24) NOT NULL DEFAULT '';
UPDATE `stores` SET `Besitzer`='' WHERE `Besitzer`='Server';
ALTER TABLE `tankstellen` MODIFY `Besitzer` VARCHAR(24) NOT NULL DEFAULT '';
UPDATE `tankstellen` SET `Besitzer`='' WHERE `Besitzer`='Server';

-- Fehlende Tabellen
CREATE TABLE IF NOT EXISTS `accwarns` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `Name` VARCHAR(24) NOT NULL, `Teammitglied` VARCHAR(24) NOT NULL, `Warngrund` VARCHAR(128) NOT NULL, `Uhrzeit` VARCHAR(32) NOT NULL, `Datum` VARCHAR(32) NOT NULL, KEY (`Name`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `player_coupons` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `user_id` INT NOT NULL, `couponId` INT NOT NULL, `servertime` INT NOT NULL DEFAULT 0, KEY (`user_id`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `contracts` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `Name` VARCHAR(24) NOT NULL, `Contract` VARCHAR(24) NOT NULL, `Preis` INT NOT NULL DEFAULT 0, KEY (`Contract`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `slot_machines` (`ID` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `X` FLOAT NOT NULL, `Y` FLOAT NOT NULL, `Z` FLOAT NOT NULL, `ROTATION` FLOAT NOT NULL DEFAULT 0, `ENTRY_FEE` INT NOT NULL DEFAULT 0, `POOL_ID` INT NOT NULL DEFAULT 0) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `vehicle_radios` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `radioName` VARCHAR(64) NOT NULL, `radioUrl` VARCHAR(256) NOT NULL, `radioColor` VARCHAR(16) NOT NULL DEFAULT 'FFFFFF', `radioActive` TINYINT NOT NULL DEFAULT 1) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `furniture_category` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `name` VARCHAR(64) NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `oldtickets` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `Name` VARCHAR(24) NOT NULL, `Text` VARCHAR(256) NOT NULL, `Uhrzeit` VARCHAR(16) NOT NULL, `Datum` VARCHAR(16) NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `suptickets` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `Name` VARCHAR(24) NOT NULL, `Text` VARCHAR(256) NOT NULL, KEY (`Name`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `networktowers` (`id` INT NOT NULL PRIMARY KEY, `X` FLOAT NOT NULL, `Y` FLOAT NOT NULL, `Z` FLOAT NOT NULL, `HP` INT NOT NULL DEFAULT 100) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `rangnamen` (`frakid` INT NOT NULL PRIMARY KEY, `1` VARCHAR(24) NOT NULL DEFAULT 'Rang 1', `2` VARCHAR(24) NOT NULL DEFAULT 'Rang 2', `3` VARCHAR(24) NOT NULL DEFAULT 'Rang 3', `4` VARCHAR(24) NOT NULL DEFAULT 'Rang 4', `5` VARCHAR(24) NOT NULL DEFAULT 'Rang 5', `6` VARCHAR(24) NOT NULL DEFAULT 'Rang 6', `7` VARCHAR(24) NOT NULL DEFAULT 'Rang 7', `T1` VARCHAR(24) NOT NULL DEFAULT 'Rang 1', `T2` VARCHAR(24) NOT NULL DEFAULT 'Rang 2', `T3` VARCHAR(24) NOT NULL DEFAULT 'Rang 3', `T4` VARCHAR(24) NOT NULL DEFAULT 'Rang 4', `T5` VARCHAR(24) NOT NULL DEFAULT 'Rang 5', `T6` VARCHAR(24) NOT NULL DEFAULT 'Rang 6', `T7` VARCHAR(24) NOT NULL DEFAULT 'Rang 7') ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `grangnamen` (`gid` INT NOT NULL PRIMARY KEY, `1` VARCHAR(24) NOT NULL DEFAULT 'Rang 1', `2` VARCHAR(24) NOT NULL DEFAULT 'Rang 2', `3` VARCHAR(24) NOT NULL DEFAULT 'Rang 3', `4` VARCHAR(24) NOT NULL DEFAULT 'Rang 4', `5` VARCHAR(24) NOT NULL DEFAULT 'Rang 5', `6` VARCHAR(24) NOT NULL DEFAULT 'Rang 6', `7` VARCHAR(24) NOT NULL DEFAULT 'Rang 7') ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `skinordnung` (`frakid` INT NOT NULL PRIMARY KEY, `Rang1` INT NOT NULL DEFAULT 0, `Rang2` INT NOT NULL DEFAULT 0, `Rang3` INT NOT NULL DEFAULT 0, `Rang4` INT NOT NULL DEFAULT 0, `Rang5` INT NOT NULL DEFAULT 0, `Rang6` INT NOT NULL DEFAULT 0, `Rang7` INT NOT NULL DEFAULT 0) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `frakequip` (`frakid` INT NOT NULL PRIMARY KEY, `Equip1Name` VARCHAR(32) NOT NULL DEFAULT 'Equip 1', `Equip1Rang` INT NOT NULL DEFAULT 1, `Equip1Waffe1` INT NOT NULL DEFAULT 0, `Equip1Waffe2` INT NOT NULL DEFAULT 0, `Equip1Waffe3` INT NOT NULL DEFAULT 0, `Equip1Waffe4` INT NOT NULL DEFAULT 0, `Equip1Waffe5` INT NOT NULL DEFAULT 0, `Equip2Name` VARCHAR(32) NOT NULL DEFAULT 'Equip 2', `Equip2Rang` INT NOT NULL DEFAULT 1, `Equip2Waffe1` INT NOT NULL DEFAULT 0, `Equip2Waffe2` INT NOT NULL DEFAULT 0, `Equip2Waffe3` INT NOT NULL DEFAULT 0, `Equip2Waffe4` INT NOT NULL DEFAULT 0, `Equip2Waffe5` INT NOT NULL DEFAULT 0, `Equip3Name` VARCHAR(32) NOT NULL DEFAULT 'Equip 3', `Equip3Rang` INT NOT NULL DEFAULT 1, `Equip3Waffe1` INT NOT NULL DEFAULT 0, `Equip3Waffe2` INT NOT NULL DEFAULT 0, `Equip3Waffe3` INT NOT NULL DEFAULT 0, `Equip3Waffe4` INT NOT NULL DEFAULT 0, `Equip3Waffe5` INT NOT NULL DEFAULT 0) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `beta` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `Name` VARCHAR(24) NOT NULL, `Key` VARCHAR(128) NOT NULL DEFAULT '', `Aktiviert` VARCHAR(16) NOT NULL DEFAULT '0') ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `email_blacklist` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `name` VARCHAR(64) NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `newspaper` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `title` VARCHAR(64) NOT NULL, `lines` INT NOT NULL DEFAULT 0) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `newspaper_lines` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `text` VARCHAR(128) NOT NULL, `newspaperid` INT NOT NULL, KEY (`newspaperid`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `zz_colucp_transactions` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `Kontoinhaber` VARCHAR(32) NOT NULL, `Sender` VARCHAR(32) NOT NULL, `Betrag` INT NOT NULL, `Verwendungszweck` VARCHAR(128) NOT NULL, `Datum` VARCHAR(16) NOT NULL, `Uhrzeit` VARCHAR(16) NOT NULL, `serv_Data` INT NOT NULL DEFAULT 0) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;
CREATE TABLE IF NOT EXISTS `anti_cheat_logs` (`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY, `player_name` VARCHAR(24) NOT NULL, `reason` VARCHAR(128) NOT NULL, `action` VARCHAR(64) NOT NULL, `ip` VARCHAR(45) NOT NULL, `timestamp` DATETIME NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_german2_ci;

-- Grunddatensaetze: ohne diese Zeilen kann der Gamemode Fraktionen und Staatskasse nicht speichern
INSERT IGNORE INTO `regierung` (`ID`,`Name`) VALUES (1,'Regierung');
INSERT IGNORE INTO `frakinfos` (`FID`,`Name`) VALUES (1,'Regierung'),(2,'Los Santos Polizei'),(3,'Central Defensive Marshallas Service'),(4,'Feuerwehr'),(5,'Rettungsdienst'),(6,'Federal Bureau of Investigation'),(7,'San Andreas Ordnungsamt'),(8,'San News'),(9,'Grove Street Families'),(10,'Rolling High Ballas'),(11,'Los Santos Vagos'),(12,'Los Aztecas'),(13,'San Fierro Rifa'),(14,'Triaden'),(15,'Yakuza'),(16,'Camorra'),(17,'La Cosa Nostra'),(18,'Russian Mafia'),(19,'International Contract Agency');
INSERT IGNORE INTO `rangnamen` (`frakid`) VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14),(15),(16),(17),(18),(19);
INSERT IGNORE INTO `skinordnung` (`frakid`) VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14),(15),(16),(17),(18),(19);
INSERT IGNORE INTO `frakequip` (`frakid`) VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14),(15),(16),(17),(18),(19);

DROP PROCEDURE IF EXISTS `rl_addcol`;
