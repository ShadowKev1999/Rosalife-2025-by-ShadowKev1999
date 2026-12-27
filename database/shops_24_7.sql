-- 24/7-Shops auf der ganzen Karte.
-- In die Datenbank des Servers importieren, danach den Server neu starten.
-- Vorhandene Shops, Besitzer und Kassen bleiben unveraendert. Mehrfaches Importieren schadet nicht:
-- Wo im Umkreis von 15 Metern schon ein 24/7 steht, wird kein zweiter angelegt.
-- Direkt an einer Tankstelle (6 Meter) wird ebenfalls keiner angelegt, dort oeffnet ENTER den Tankstellenshop.
-- Braucht die skg.amx mit MAX_STORES 60 (IDs 1 bis 59).

-- 1: Unity Station
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 1831.9, -1843.0, 13.578 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(1831.9))<15 AND ABS(s.`Pos_Y`-(-1843.0))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(1831.9))<6 AND ABS(t.`EPos_Y`-(-1843.0))<6);

-- 2: Commerce
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 1352.3, -1756.9, 13.507 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(1352.3))<15 AND ABS(s.`Pos_Y`-(-1756.9))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(1352.3))<6 AND ABS(t.`EPos_Y`-(-1756.9))<6);

-- 3: Mulholland
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 1315.4, -899.3, 39.578 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(1315.4))<15 AND ABS(s.`Pos_Y`-(-899.3))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(1315.4))<6 AND ABS(t.`EPos_Y`-(-899.3))<6);

-- 4: Temple
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 998.8, -919.9, 42.179 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(998.8))<15 AND ABS(s.`Pos_Y`-(-919.9))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(998.8))<6 AND ABS(t.`EPos_Y`-(-919.9))<6);

-- 5: Market
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 1044.7, -1264.7, 14.046 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(1044.7))<15 AND ABS(s.`Pos_Y`-(-1264.7))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(1044.7))<6 AND ABS(t.`EPos_Y`-(-1264.7))<6);

-- 6: East Los Santos
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 2469.0, -1513.0, 24.000 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(2469.0))<15 AND ABS(s.`Pos_Y`-(-1513.0))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(2469.0))<6 AND ABS(t.`EPos_Y`-(-1513.0))<6);

-- 7: El Corona
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 1953.0, -2021.9, 13.546 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(1953.0))<15 AND ABS(s.`Pos_Y`-(-2021.9))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(1953.0))<6 AND ABS(t.`EPos_Y`-(-2021.9))<6);

-- 8: Juniper Hill
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, -2442.8, 754.0, 35.171 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-2442.8))<15 AND ABS(s.`Pos_Y`-(754.0))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-2442.8))<6 AND ABS(t.`EPos_Y`-(754.0))<6);

-- 9: Easter Basin
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, -1675.5, 431.5, 7.179 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-1675.5))<15 AND ABS(s.`Pos_Y`-(431.5))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-1675.5))<6 AND ABS(t.`EPos_Y`-(431.5))<6);

-- 10: Doherty
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, -2071.2, -61.4, 35.320 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-2071.2))<15 AND ABS(s.`Pos_Y`-(-61.4))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-2071.2))<6 AND ABS(t.`EPos_Y`-(-61.4))<6);

-- 11: Las Venturas
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 2247.7, 2397.7, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(2247.7))<15 AND ABS(s.`Pos_Y`-(2397.7))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(2247.7))<6 AND ABS(t.`EPos_Y`-(2397.7))<6);

-- 12: Las Venturas
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 2452.5, 2063.9, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(2452.5))<15 AND ABS(s.`Pos_Y`-(2063.9))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(2452.5))<6 AND ABS(t.`EPos_Y`-(2063.9))<6);

-- 13: Las Venturas
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 2546.7, 1970.9, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(2546.7))<15 AND ABS(s.`Pos_Y`-(1970.9))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(2546.7))<6 AND ABS(t.`EPos_Y`-(1970.9))<6);

-- 14: Las Venturas
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 2885.9, 2452.2, 11.062 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(2885.9))<15 AND ABS(s.`Pos_Y`-(2452.2))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(2885.9))<6 AND ABS(t.`EPos_Y`-(2452.2))<6);

-- 15: Las Venturas
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 2193.0, 1991.0, 12.296 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(2193.0))<15 AND ABS(s.`Pos_Y`-(1991.0))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(2193.0))<6 AND ABS(t.`EPos_Y`-(1991.0))<6);

-- 16: Las Venturas
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 2097.8, 2222.9, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(2097.8))<15 AND ABS(s.`Pos_Y`-(2222.9))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(2097.8))<6 AND ABS(t.`EPos_Y`-(2222.9))<6);

-- 17: Las Venturas
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 1936.0, 2307.2, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(1936.0))<15 AND ABS(s.`Pos_Y`-(2307.2))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(1936.0))<6 AND ABS(t.`EPos_Y`-(2307.2))<6);

-- 18: Las Venturas Suedwest
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 250000, 1556.8, 1072.6, 10.820 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(1556.8))<15 AND ABS(s.`Pos_Y`-(1072.6))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(1556.8))<6 AND ABS(t.`EPos_Y`-(1072.6))<6);

-- 19: Fort Carson
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, -182.2, 1034.1, 19.742 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-182.2))<15 AND ABS(s.`Pos_Y`-(1034.1))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-182.2))<6 AND ABS(t.`EPos_Y`-(1034.1))<6);

-- 20: Whetstone
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, -1561.7, -2733.9, 48.744 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-1561.7))<15 AND ABS(s.`Pos_Y`-(-2733.9))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-1561.7))<6 AND ABS(t.`EPos_Y`-(-2733.9))<6);

-- 21: Angel Pine
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, -2105.2, -2431.9, 30.625 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-2105.2))<15 AND ABS(s.`Pos_Y`-(-2431.9))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-2105.2))<6 AND ABS(t.`EPos_Y`-(-2431.9))<6);

-- 22: Dillimore
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 689.9, -571.4, 16.335 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(689.9))<15 AND ABS(s.`Pos_Y`-(-571.4))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(689.9))<6 AND ABS(t.`EPos_Y`-(-571.4))<6);

-- 23: Blueberry
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 254.3, -63.2, 1.578 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(254.3))<15 AND ABS(s.`Pos_Y`-(-63.2))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(254.3))<6 AND ABS(t.`EPos_Y`-(-63.2))<6);

-- 24: Montgomery
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 1222.8, 243.8, 19.554 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(1222.8))<15 AND ABS(s.`Pos_Y`-(243.8))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(1222.8))<6 AND ABS(t.`EPos_Y`-(243.8))<6);

-- 25: Palomino Creek
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 2335.0, 55.3, 26.488 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(2335.0))<15 AND ABS(s.`Pos_Y`-(55.3))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(2335.0))<6 AND ABS(t.`EPos_Y`-(55.3))<6);

-- 26: Flint County
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, -88.0, -1212.1, 2.890 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-88.0))<15 AND ABS(s.`Pos_Y`-(-1212.1))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-88.0))<6 AND ABS(t.`EPos_Y`-(-1212.1))<6);

-- 27: Bayside
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, -2485.5, 2272.2, 4.984 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-2485.5))<15 AND ABS(s.`Pos_Y`-(2272.2))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-2485.5))<6 AND ABS(t.`EPos_Y`-(2272.2))<6);

-- 28: Las Barrancas
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, -794.4, 1500.5, 22.255 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-794.4))<15 AND ABS(s.`Pos_Y`-(1500.5))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-794.4))<6 AND ABS(t.`EPos_Y`-(1500.5))<6);

-- 29: El Quebrados
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, -1458.0, 2592.7, 55.835 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-1458.0))<15 AND ABS(s.`Pos_Y`-(2592.7))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-1458.0))<6 AND ABS(t.`EPos_Y`-(2592.7))<6);

-- 30: Bone County
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, 662.6, 1717.1, 7.187 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(662.6))<15 AND ABS(s.`Pos_Y`-(1717.1))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(662.6))<6 AND ABS(t.`EPos_Y`-(1717.1))<6);

-- 31: Tierra Robada
INSERT INTO `stores` (`ID`,`Besitzer`,`Preis`,`Pos_X`,`Pos_Y`,`Pos_Z`)
SELECT n.`ID`, '', 150000, -1465.7, 1872.5, 32.632 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `stores`) n
WHERE NOT EXISTS (SELECT 1 FROM `stores` s WHERE ABS(s.`Pos_X`-(-1465.7))<15 AND ABS(s.`Pos_Y`-(1872.5))<15)
AND NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE ABS(t.`EPos_X`-(-1465.7))<6 AND ABS(t.`EPos_Y`-(1872.5))<6);

