-- 82 Haeuser und 32 Garagen zum Kaufen, verteilt ueber die ganze Karte.
-- Import: die Datenbank des Servers auswaehlen (z.B. s1_samp), diese Datei importieren, dann den Server neu starten.
-- Vorhandene Haeuser, Garagen und Besitzer bleiben unveraendert. Mehrfaches Importieren schadet nicht:
-- Wo im Umkreis von 10 Metern schon ein Haus (bzw. eine Garage) steht, wird kein zweites angelegt.
-- Der Gamemode kennt hoechstens 149 Haeuser und 49 Garagen. Was darueber hinausgeht, wird nicht angelegt.
-- Typ: 1 = Appartment, 2 = Haus, 3 = Villa. Ort: 1 = Los Santos, 2 = San Fierro, 3 = Las Venturas, 4 = Land.

-- Haus 1: Appartment, East Los Santos (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 75000, 1, 1, 1, 223.043991, 1289.259888, 1082.199951, 2476.358, -1376.953, 29.313 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2476.358))<10 AND ABS(h.`Pos_Y`-(-1376.953))<10);

-- Haus 2: Villa, Richman (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 1, 3, 7, 225.630997, 1022.479980, 1084.069946, 167.606, -1308.395, 70.351 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(167.606))<10 AND ABS(h.`Pos_Y`-(-1308.395))<10);

-- Haus 3: Villa, Mulholland (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 1, 3, 7, 225.630997, 1022.479980, 1084.069946, 1331.439, -633.096, 109.135 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1331.439))<10 AND ABS(h.`Pos_Y`-(-633.096))<10);

-- Haus 4: Appartment, Verdant Bluffs (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 75000, 1, 1, 1, 223.043991, 1289.259888, 1082.199951, 1673.062, -2122.337, 14.146 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1673.062))<10 AND ABS(h.`Pos_Y`-(-2122.337))<10);

-- Haus 5: Haus, Marina (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 791.492, -1753.870, 13.445 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(791.492))<10 AND ABS(h.`Pos_Y`-(-1753.870))<10);

-- Haus 6: Haus, Willowfield (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 2695.383, -2020.189, 14.022 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2695.383))<10 AND ABS(h.`Pos_Y`-(-2020.189))<10);

-- Haus 7: Haus, Glen Park (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 1886.298, -1113.651, 26.275 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1886.298))<10 AND ABS(h.`Pos_Y`-(-1113.651))<10);

-- Haus 8: Appartment, Market (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 75000, 1, 1, 1, 223.043991, 1289.259888, 1082.199951, 1186.994, -1261.165, 15.179 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1186.994))<10 AND ABS(h.`Pos_Y`-(-1261.165))<10);

-- Haus 9: Haus, Idlewood (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 1969.328, -1655.884, 15.968 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1969.328))<10 AND ABS(h.`Pos_Y`-(-1655.884))<10);

-- Haus 10: Haus, Santa Maria Beach (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 315.683, -1769.810, 4.637 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(315.683))<10 AND ABS(h.`Pos_Y`-(-1769.810))<10);

-- Haus 11: Villa, Mulholland (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 1, 3, 7, 225.630997, 1022.479980, 1084.069946, 785.552, -827.848, 70.289 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(785.552))<10 AND ABS(h.`Pos_Y`-(-827.848))<10);

-- Haus 12: Appartment, Ganton (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 75000, 1, 1, 1, 223.043991, 1289.259888, 1082.199951, 2360.701, -1796.186, 13.546 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2360.701))<10 AND ABS(h.`Pos_Y`-(-1796.186))<10);

-- Haus 13: Haus, East Beach (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 2808.000, -1176.489, 25.381 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2808.000))<10 AND ABS(h.`Pos_Y`-(-1176.489))<10);

-- Haus 14: Haus, Mulholland (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 1409.430, -920.924, 38.421 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1409.430))<10 AND ABS(h.`Pos_Y`-(-920.924))<10);

-- Haus 15: Appartment, Jefferson (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 75000, 1, 1, 1, 223.043991, 1289.259888, 1082.199951, 2129.760, -1362.359, 25.807 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2129.760))<10 AND ABS(h.`Pos_Y`-(-1362.359))<10);

-- Haus 16: Villa, Richman (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 1, 3, 7, 225.630997, 1022.479980, 1084.069946, 497.420, -1094.568, 82.359 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(497.420))<10 AND ABS(h.`Pos_Y`-(-1094.568))<10);

-- Haus 17: Haus, El Corona (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 1916.859, -2000.995, 13.546 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1916.859))<10 AND ABS(h.`Pos_Y`-(-2000.995))<10);

-- Haus 18: Appartment, Las Colinas (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 75000, 1, 1, 1, 223.043991, 1289.259888, 1082.199951, 2438.655, -1104.571, 42.751 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2438.655))<10 AND ABS(h.`Pos_Y`-(-1104.571))<10);

-- Haus 19: Haus, Willowfield (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 2437.906, -2020.526, 13.903 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2437.906))<10 AND ABS(h.`Pos_Y`-(-2020.526))<10);

-- Haus 20: Haus, Ganton (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 2523.638, -1658.551, 15.494 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2523.638))<10 AND ABS(h.`Pos_Y`-(-1658.551))<10);

-- Haus 21: Villa, Mulholland (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 1, 3, 7, 225.630997, 1022.479980, 1084.069946, 1045.135, -642.473, 120.117 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1045.135))<10 AND ABS(h.`Pos_Y`-(-642.473))<10);

-- Haus 22: Appartment, Idlewood (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 75000, 1, 1, 1, 223.043991, 1289.259888, 1082.199951, 2192.447, -1593.416, 14.351 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2192.447))<10 AND ABS(h.`Pos_Y`-(-1593.416))<10);

-- Haus 23: Haus, Jefferson (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 2094.740, -1145.187, 26.585 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2094.740))<10 AND ABS(h.`Pos_Y`-(-1145.187))<10);

-- Haus 24: Haus, Temple (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 1142.430, -1068.694, 31.765 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1142.430))<10 AND ABS(h.`Pos_Y`-(-1068.694))<10);

-- Haus 25: Haus, Las Colinas (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 2625.105, -1112.714, 67.824 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2625.105))<10 AND ABS(h.`Pos_Y`-(-1112.714))<10);

-- Haus 26: Appartment, East Los Santos (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 75000, 1, 1, 1, 223.043991, 1289.259888, 1082.199951, 2324.518, -1250.754, 27.976 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2324.518))<10 AND ABS(h.`Pos_Y`-(-1250.754))<10);

-- Haus 27: Haus, Marina (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 692.885, -1603.369, 15.046 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(692.885))<10 AND ABS(h.`Pos_Y`-(-1603.369))<10);

-- Haus 28: Villa, Richman (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 1, 3, 7, 225.630997, 1022.479980, 1084.069946, 351.971, -1197.547, 76.515 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(351.971))<10 AND ABS(h.`Pos_Y`-(-1197.547))<10);

-- Haus 29: Appartment, Ganton (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 75000, 1, 1, 1, 223.043991, 1289.259888, 1082.199951, 2362.887, -1643.537, 14.203 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2362.887))<10 AND ABS(h.`Pos_Y`-(-1643.537))<10);

-- Haus 30: Haus, Richman (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 305.187, -1347.493, 53.437 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(305.187))<10 AND ABS(h.`Pos_Y`-(-1347.493))<10);

-- Haus 31: Villa, Mulholland (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 1, 3, 7, 225.630997, 1022.479980, 1084.069946, 1496.765, -666.046, 95.602 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1496.765))<10 AND ABS(h.`Pos_Y`-(-666.046))<10);

-- Haus 32: Haus, Temple (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 1326.572, -1092.258, 27.976 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1326.572))<10 AND ABS(h.`Pos_Y`-(-1092.258))<10);

-- Haus 33: Haus, East Los Santos (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1, 2, 2, 225.756989, 1240.0, 1082.149902, 2514.601, -1240.913, 39.015 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2514.601))<10 AND ABS(h.`Pos_Y`-(-1240.913))<10);

-- Haus 34: Appartment, Mulholland (Los Santos)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 75000, 1, 1, 1, 223.043991, 1289.259888, 1082.199951, 1243.430, -872.135, 46.640 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1243.430))<10 AND ABS(h.`Pos_Y`-(-872.135))<10);

-- Haus 35: Haus, Ocean Flats (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2688.384, -175.126, 4.335 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2688.384))<10 AND ABS(h.`Pos_Y`-(-175.126))<10);

-- Haus 36: Haus, Financial (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -1742.780, 1174.339, 25.124 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-1742.780))<10 AND ABS(h.`Pos_Y`-(1174.339))<10);

-- Haus 37: Villa, Paradiso (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 2, 3, 7, 225.630997, 1022.479980, 1084.069946, -2684.770, 819.656, 49.984 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2684.770))<10 AND ABS(h.`Pos_Y`-(819.656))<10);

-- Haus 38: Villa, Doherty (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 2, 3, 7, 225.630997, 1022.479980, 1084.069946, -2028.229, -41.048, 38.804 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2028.229))<10 AND ABS(h.`Pos_Y`-(-41.048))<10);

-- Haus 39: Haus, Chinatown (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2213.540, 721.344, 49.414 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2213.540))<10 AND ABS(h.`Pos_Y`-(721.344))<10);

-- Haus 40: Haus, Ocean Flats (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2632.605, 274.454, 4.328 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2632.605))<10 AND ABS(h.`Pos_Y`-(274.454))<10);

-- Haus 41: Haus, Juniper Hollow (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2381.229, 1281.010, 22.947 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2381.229))<10 AND ABS(h.`Pos_Y`-(1281.010))<10);

-- Haus 42: Haus, Calton Heights (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2139.850, 1189.839, 55.726 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2139.850))<10 AND ABS(h.`Pos_Y`-(1189.839))<10);

-- Haus 43: Haus, Juniper Hill (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2449.719, 921.163, 58.120 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2449.719))<10 AND ABS(h.`Pos_Y`-(921.163))<10);

-- Haus 44: Haus, Ocean Flats (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2791.825, 78.367, 10.052 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2791.825))<10 AND ABS(h.`Pos_Y`-(78.367))<10);

-- Haus 45: Villa, Calton Heights (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 2, 3, 7, 225.630997, 1022.479980, 1084.069946, -2099.679, 897.984, 76.710 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2099.679))<10 AND ABS(h.`Pos_Y`-(897.984))<10);

-- Haus 46: Haus, Hashbury (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2455.439, -135.878, 26.142 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2455.439))<10 AND ABS(h.`Pos_Y`-(-135.878))<10);

-- Haus 47: Haus, Ocean Flats (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2619.639, 96.792, 4.667 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2619.639))<10 AND ABS(h.`Pos_Y`-(96.792))<10);

-- Haus 48: Villa, Santa Flora (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 2, 3, 7, 225.630997, 1022.479980, 1084.069946, -2539.919, 767.237, 39.711 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2539.919))<10 AND ABS(h.`Pos_Y`-(767.237))<10);

-- Haus 49: Haus, Downtown (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -1955.250, 1190.099, 45.445 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-1955.250))<10 AND ABS(h.`Pos_Y`-(1190.099))<10);

-- Haus 50: Haus, Ocean Flats (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2791.989, 218.580, 7.859 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2791.989))<10 AND ABS(h.`Pos_Y`-(218.580))<10);

-- Haus 51: Haus, Ocean Flats (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2790.711, -82.670, 7.195 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2790.711))<10 AND ABS(h.`Pos_Y`-(-82.670))<10);

-- Haus 52: Haus, Juniper Hill (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2372.919, 692.687, 35.164 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2372.919))<10 AND ABS(h.`Pos_Y`-(692.687))<10);

-- Haus 53: Haus, Juniper Hill (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2280.550, 916.429, 66.648 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2280.550))<10 AND ABS(h.`Pos_Y`-(916.429))<10);

-- Haus 54: Haus, Ocean Flats (San Fierro)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2, 2, 2, 225.756989, 1240.0, 1082.149902, -2723.079, 4.063, 7.203 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2723.079))<10 AND ABS(h.`Pos_Y`-(4.063))<10);

-- Haus 55: Haus, Rockshore West (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 2206.331, 735.703, 11.460 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2206.331))<10 AND ABS(h.`Pos_Y`-(735.703))<10);

-- Haus 56: Villa, Prickle Pine (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 3, 3, 7, 225.630997, 1022.479980, 1084.069946, 1550.568, 2845.460, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1550.568))<10 AND ABS(h.`Pos_Y`-(2845.460))<10);

-- Haus 57: Haus, Creek (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 2819.250, 2140.560, 14.661 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2819.250))<10 AND ABS(h.`Pos_Y`-(2140.560))<10);

-- Haus 58: Haus, Whitewood Estates (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 985.924, 1900.906, 11.460 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(985.924))<10 AND ABS(h.`Pos_Y`-(1900.906))<10);

-- Haus 59: Haus, Redsands West (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 1684.775, 2123.294, 11.460 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1684.775))<10 AND ABS(h.`Pos_Y`-(2123.294))<10);

-- Haus 60: Villa, Prickle Pine (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 3, 3, 7, 225.630997, 1022.479980, 1084.069946, 2049.454, 2763.743, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2049.454))<10 AND ABS(h.`Pos_Y`-(2763.743))<10);

-- Haus 61: Villa, Prickle Pine (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 3, 3, 7, 225.630997, 1022.479980, 1084.069946, 1315.902, 2524.502, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1315.902))<10 AND ABS(h.`Pos_Y`-(2524.502))<10);

-- Haus 62: Haus, Redsands West (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 1408.050, 1897.079, 11.460 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1408.050))<10 AND ABS(h.`Pos_Y`-(1897.079))<10);

-- Haus 63: Haus, Whitewood Estates (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 985.984, 2314.007, 11.460 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(985.984))<10 AND ABS(h.`Pos_Y`-(2314.007))<10);

-- Haus 64: Haus, Julius Thruway North (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 1646.458, 2570.048, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1646.458))<10 AND ABS(h.`Pos_Y`-(2570.048))<10);

-- Haus 65: Haus, Last Dime Motel (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 1844.795, 690.344, 11.453 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1844.795))<10 AND ABS(h.`Pos_Y`-(690.344))<10);

-- Haus 66: Haus, Rockshore West (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 2448.669, 689.838, 11.460 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2448.669))<10 AND ABS(h.`Pos_Y`-(689.838))<10);

-- Haus 67: Haus, Prickle Pine (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 1921.717, 2664.719, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1921.717))<10 AND ABS(h.`Pos_Y`-(2664.719))<10);

-- Haus 68: Villa, Prickle Pine (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 3, 3, 7, 225.630997, 1022.479980, 1084.069946, 1500.470, 2535.510, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1500.470))<10 AND ABS(h.`Pos_Y`-(2535.510))<10);

-- Haus 69: Villa, Prickle Pine (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 3, 3, 7, 225.630997, 1022.479980, 1084.069946, 1627.183, 2711.326, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1627.183))<10 AND ABS(h.`Pos_Y`-(2711.326))<10);

-- Haus 70: Haus, Redsands West (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 1554.092, 2074.341, 11.359 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1554.092))<10 AND ABS(h.`Pos_Y`-(2074.341))<10);

-- Haus 71: Haus, Rockshore West (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 2065.349, 650.796, 11.460 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(2065.349))<10 AND ABS(h.`Pos_Y`-(650.796))<10);

-- Haus 72: Haus, Whitewood Estates (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 885.924, 2046.927, 11.460 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(885.924))<10 AND ABS(h.`Pos_Y`-(2046.927))<10);

-- Haus 73: Villa, Prickle Pine (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 400000, 3, 3, 7, 225.630997, 1022.479980, 1084.069946, 1929.291, 2774.314, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1929.291))<10 AND ABS(h.`Pos_Y`-(2774.314))<10);

-- Haus 74: Haus, Whitewood Estates (Las Venturas)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 3, 2, 2, 225.756989, 1240.0, 1082.149902, 1084.896, 2032.151, 11.460 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(1084.896))<10 AND ABS(h.`Pos_Y`-(2032.151))<10);

-- Haus 75: Haus, El Quebrados (Land)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 100000, 4, 2, 2, 225.756989, 1240.0, 1082.149902, -1533.099, 2656.649, 56.281 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-1533.099))<10 AND ABS(h.`Pos_Y`-(2656.649))<10);

-- Haus 76: Haus, Angel Pine (Land)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 100000, 4, 2, 2, 225.756989, 1240.0, 1082.149902, -2076.409, -2312.550, 31.131 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2076.409))<10 AND ABS(h.`Pos_Y`-(-2312.550))<10);

-- Haus 77: Haus, Dillimore (Land)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 100000, 4, 2, 2, 225.756989, 1240.0, 1082.149902, 794.883, -506.701, 18.013 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(794.883))<10 AND ABS(h.`Pos_Y`-(-506.701))<10);

-- Haus 78: Haus, Bayside (Land)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 100000, 4, 2, 2, 225.756989, 1240.0, 1082.149902, -2627.090, 2283.330, 8.305 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2627.090))<10 AND ABS(h.`Pos_Y`-(2283.330))<10);

-- Haus 79: Haus, Fort Carson (Land)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 100000, 4, 2, 2, 225.756989, 1240.0, 1082.149902, -369.455, 1169.140, 20.271 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-369.455))<10 AND ABS(h.`Pos_Y`-(1169.140))<10);

-- Haus 80: Haus, Tierra Robada (Land)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 100000, 4, 2, 2, 225.756989, 1240.0, 1082.149902, -1051.469, 1549.260, 33.437 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-1051.469))<10 AND ABS(h.`Pos_Y`-(1549.260))<10);

-- Haus 81: Haus, Blueberry (Land)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 100000, 4, 2, 2, 225.756989, 1240.0, 1082.149902, 206.302, -112.541, 4.896 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(206.302))<10 AND ABS(h.`Pos_Y`-(-112.541))<10);

-- Haus 82: Haus, Bayside (Land)
INSERT INTO `hauser` (`ID`,`Besitzer`,`Preis`,`Ort`,`Typ`,`Interior`,`IPos_X`,`IPos_Y`,`IPos_Z`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 100000, 4, 2, 2, 225.756989, 1240.0, 1082.149902, -2626.290, 2359.750, 8.917 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `hauser`) n
WHERE n.`ID` < 150 AND NOT EXISTS (SELECT 1 FROM `hauser` h WHERE ABS(h.`Pos_X`-(-2626.290))<10 AND ABS(h.`Pos_Y`-(2359.750))<10);

-- Garage 1: El Corona (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 1877.400, -2099.500, 13.545, 1877.400, -2103.000, 13.161, 180 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(1877.400))<10 AND ABS(h.`Pos_Y`-(-2099.500))<10);

-- Garage 2: El Corona (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 1698.900, -2091.699, 13.546, 1698.900, -2095.199, 13.146, 180 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(1698.900))<10 AND ABS(h.`Pos_Y`-(-2091.699))<10);

-- Garage 3: Ganton (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 2505.520, -1687.989, 13.548, 2505.520, -1684.489, 13.146, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(2505.520))<10 AND ABS(h.`Pos_Y`-(-1687.989))<10);

-- Garage 4: Mulholland (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 1352.552, -623.766, 109.132, 1351.471, -620.438, 108.732, 18 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(1352.552))<10 AND ABS(h.`Pos_Y`-(-623.766))<10);

-- Garage 5: Playa del Seville (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 2741.070, -2001.780, 13.554, 2741.070, -1998.280, 12.921, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(2741.070))<10 AND ABS(h.`Pos_Y`-(-2001.780))<10);

-- Garage 6: Santa Maria Beach (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 322.410, -1772.030, 4.809, 322.410, -1775.530, 4.482, 180 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(322.410))<10 AND ABS(h.`Pos_Y`-(-1772.030))<10);

-- Garage 7: Richman (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 689.401, -1074.599, 49.421, 686.370, -1072.849, 49.145, 60 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(689.401))<10 AND ABS(h.`Pos_Y`-(-1074.599))<10);

-- Garage 8: Verona Beach (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 987.750, -1752.900, 13.504, 987.750, -1756.400, 13.104, 180 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(987.750))<10 AND ABS(h.`Pos_Y`-(-1752.900))<10);

-- Garage 9: Jefferson (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 2161.000, -1267.449, 23.979, 2164.500, -1267.449, 23.420, 270 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(2161.000))<10 AND ABS(h.`Pos_Y`-(-1267.449))<10);

-- Garage 10: East Beach (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 2854.300, -1343.650, 11.062, 2857.800, -1343.650, 10.641, 270 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(2854.300))<10 AND ABS(h.`Pos_Y`-(-1343.650))<10);

-- Garage 11: Mulholland (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 909.707, -663.670, 116.890, 912.574, -665.678, 116.613, 235 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(909.707))<10 AND ABS(h.`Pos_Y`-(-663.670))<10);

-- Garage 12: Idlewood (Los Santos)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 1, 2027.000, -1648.449, 13.546, 2023.500, -1648.449, 13.146, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(2027.000))<10 AND ABS(h.`Pos_Y`-(-1648.449))<10);

-- Garage 13: Hashbury (San Fierro)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 2, -2457.120, -123.059, 25.998, -2460.620, -123.059, 25.403, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(-2457.120))<10 AND ABS(h.`Pos_Y`-(-123.059))<10);

-- Garage 14: Calton Heights (San Fierro)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 2, -2105.100, 899.799, 76.710, -2105.100, 903.299, 75.838, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(-2105.100))<10 AND ABS(h.`Pos_Y`-(899.799))<10);

-- Garage 15: Paradiso (San Fierro)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 2, -2696.000, 818.500, 49.984, -2696.000, 815.000, 49.428, 180 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(-2696.000))<10 AND ABS(h.`Pos_Y`-(818.500))<10);

-- Garage 16: Doherty (San Fierro)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 2, -2035.869, 170.320, 28.835, -2032.369, 170.320, 28.435, 270 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(-2035.869))<10 AND ABS(h.`Pos_Y`-(170.320))<10);

-- Garage 17: Ocean Flats (San Fierro)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 2, -2795.500, 223.649, 7.187, -2799.000, 223.649, 6.787, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(-2795.500))<10 AND ABS(h.`Pos_Y`-(223.649))<10);

-- Garage 18: Downtown (San Fierro)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 2, -1786.810, 1206.420, 25.125, -1786.810, 1202.920, 24.725, 180 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(-1786.810))<10 AND ABS(h.`Pos_Y`-(1206.420))<10);

-- Garage 19: Ocean Flats (San Fierro)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 2, -2795.500, -184.000, 7.187, -2799.000, -184.000, 6.787, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(-2795.500))<10 AND ABS(h.`Pos_Y`-(-184.000))<10);

-- Garage 20: Ocean Flats (San Fierro)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 2, -2617.100, 61.500, 4.335, -2613.600, 61.500, 3.935, 270 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(-2617.100))<10 AND ABS(h.`Pos_Y`-(61.500))<10);

-- Garage 21: Prickle Pine (Las Venturas)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 3, 1281.699, 2529.810, 10.820, 1285.199, 2529.810, 10.420, 270 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(1281.699))<10 AND ABS(h.`Pos_Y`-(2529.810))<10);

-- Garage 22: Whitewood Estates (Las Venturas)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 3, 926.549, 2012.060, 11.460, 923.049, 2012.060, 10.919, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(926.549))<10 AND ABS(h.`Pos_Y`-(2012.060))<10);

-- Garage 23: Rockshore West (Las Venturas)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 3, 2446.550, 698.080, 11.460, 2443.050, 698.080, 10.912, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(2446.550))<10 AND ABS(h.`Pos_Y`-(698.080))<10);

-- Garage 24: Redsands West (Las Venturas)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 3, 1405.640, 1902.689, 11.460, 1402.140, 1902.689, 10.918, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(1405.640))<10 AND ABS(h.`Pos_Y`-(1902.689))<10);

-- Garage 25: Prickle Pine (Las Venturas)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 3, 2059.250, 2730.399, 10.820, 2059.250, 2733.899, 10.420, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(2059.250))<10 AND ABS(h.`Pos_Y`-(2730.399))<10);

-- Garage 26: Prickle Pine (Las Venturas)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 3, 1611.550, 2809.899, 10.820, 1611.550, 2813.399, 10.420, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(1611.550))<10 AND ABS(h.`Pos_Y`-(2809.899))<10);

-- Garage 27: Julius Thruway North (Las Venturas)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 50000, 3, 1538.000, 2577.500, 10.820, 1538.000, 2581.000, 10.420, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(1538.000))<10 AND ABS(h.`Pos_Y`-(2577.500))<10);

-- Garage 28: Fort Carson (Land)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 35000, 4, -360.769, 1191.260, 19.742, -360.769, 1187.760, 19.342, 180 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(-360.769))<10 AND ABS(h.`Pos_Y`-(1191.260))<10);

-- Garage 29: Verdant Meadows (Land)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 35000, 4, 426.980, 2546.520, 16.281, 423.480, 2546.520, 15.904, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(426.980))<10 AND ABS(h.`Pos_Y`-(2546.520))<10);

-- Garage 30: Palomino Creek (Land)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 35000, 4, 2231.239, 165.729, 27.476, 2231.239, 162.229, 26.899, 180 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(2231.239))<10 AND ABS(h.`Pos_Y`-(165.729))<10);

-- Garage 31: Dillimore (Land)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 35000, 4, 786.010, -495.869, 17.335, 786.010, -499.369, 16.935, 180 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(786.010))<10 AND ABS(h.`Pos_Y`-(-495.869))<10);

-- Garage 32: Bayside (Land)
INSERT INTO `garagen` (`ID`,`Besitzer`,`Preis`,`Ort`,`Pos_X`,`Pos_Y`,`Pos_Z`,`OPos_X`,`OPos_Y`,`OPos_Z`,`OPos_A`)
SELECT n.`ID`, '', 35000, 4, -2529.282, 2248.918, 4.984, -2527.802, 2252.091, 4.573, 335 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `garagen`) n
WHERE n.`ID` < 50 AND NOT EXISTS (SELECT 1 FROM `garagen` h WHERE ABS(h.`Pos_X`-(-2529.282))<10 AND ABS(h.`Pos_Y`-(2248.918))<10);

