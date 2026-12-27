-- Ammu-Nation-Waffenlaeden an allen 11 Ammu-Nation-Gebaeuden der Karte.
-- Zuerst die neue skg.amx hochladen, dann diese Datei importieren, dann den Server neu starten.
-- Vorhandene Laeden, Besitzer und Kassen bleiben unveraendert. Mehrfaches Importieren schadet nicht:
-- Wo im Umkreis von 30 Metern schon ein Ammunation steht, wird kein zweites angelegt.
-- Braucht die skg.amx mit MAX_AMMUS 30 (IDs 1 bis 29).

-- 1: Market (Los Santos)
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 600000, 1365.35, -1279.06, 13.546 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(1365.35))<30 AND ABS(a.`Pos_Y`-(-1279.06))<30);

-- 2: Willowfield (Los Santos)
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 600000, 2400.5, -1978.48, 13.546 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(2400.5))<30 AND ABS(a.`Pos_Y`-(-1978.48))<30);

-- 3: Ocean Flats (San Fierro)
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 600000, -2625.85, 209.14, 4.612 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(-2625.85))<30 AND ABS(a.`Pos_Y`-(209.14))<30);

-- 4: Come-A-Lot (Las Venturas)
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 600000, 2156.51, 943.23, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(2156.51))<30 AND ABS(a.`Pos_Y`-(943.23))<30);

-- 5: Roca Escalante Ost (Las Venturas)
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 600000, 2535.94, 2083.56, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(2535.94))<30 AND ABS(a.`Pos_Y`-(2083.56))<30);

-- 6: Blueberry
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 240.04, -178.30, 1.578 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(240.04))<30 AND ABS(a.`Pos_Y`-(-178.30))<30);

-- 7: Palomino Creek
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 2336.80, 61.70, 26.486 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(2336.80))<30 AND ABS(a.`Pos_Y`-(61.70))<30);

-- 8: Angel Pine
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, -2092.71, -2463.81, 30.625 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(-2092.71))<30 AND ABS(a.`Pos_Y`-(-2463.81))<30);

-- 9: Fort Carson
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, -313.98, 832.73, 14.242 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(-313.98))<30 AND ABS(a.`Pos_Y`-(832.73))<30);

-- 10: Bone County
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 778.93, 1874.33, 4.920 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(778.93))<30 AND ABS(a.`Pos_Y`-(1874.33))<30);

-- 11: El Quebrados
INSERT INTO `ammunation` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, -1508.89, 2608.75, 55.835 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `ammunation`) n
WHERE NOT EXISTS (SELECT 1 FROM `ammunation` a WHERE ABS(a.`Pos_X`-(-1508.89))<30 AND ABS(a.`Pos_Y`-(2608.75))<30);

