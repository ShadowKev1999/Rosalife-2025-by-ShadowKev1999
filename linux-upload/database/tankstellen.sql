-- Tankstellen auf der ganzen Karte.
-- Zuerst die neue skg.amx hochladen (MAX_TSTELLEN 60, IDs 1 bis 59), dann diese Datei importieren, danach den Server neu starten.
-- Vorhandene Tankstellen, Besitzer und Kassen bleiben unveraendert. Mehrfaches Importieren schadet nicht:
-- Wo im Umkreis von 45 Metern schon eine Tankstelle steht, wird keine zweite angelegt.
-- Alle neuen Tankstellen gehoeren dem Staat und starten mit vollen Tanks (10000 Liter je Sorte).

-- 1: Idlewood (Los Santos)
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 500000, 10000, 10000, 10000, 1941.66, -1776.40, 13.640, 1941.66, -1769.30, 13.640, 1929.70, -1776.30, 13.546, 1945.00, -1786.50, 16.382, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(1941.66))<45 AND ABS(t.`TPos_Y1`-(-1776.40))<45) OR (ABS(t.`TPos_X2`-(1941.66))<45 AND ABS(t.`TPos_Y2`-(-1776.40))<45) OR (ABS(t.`EPos_X`-(1929.70))<45 AND ABS(t.`EPos_Y`-(-1776.30))<45));

-- 2: Temple (Los Santos)
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 500000, 10000, 10000, 10000, 1000.30, -937.40, 42.328, 1007.60, -936.40, 42.328, 1003.70, -930.90, 42.328, 990.50, -935.00, 45.179, 97 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(1000.30))<45 AND ABS(t.`TPos_Y1`-(-937.40))<45) OR (ABS(t.`TPos_X2`-(1000.30))<45 AND ABS(t.`TPos_Y2`-(-937.40))<45) OR (ABS(t.`EPos_X`-(1003.70))<45 AND ABS(t.`EPos_Y`-(-930.90))<45));

-- 3: Flint County
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, -94.60, -1167.80, 2.512, -87.70, -1170.80, 2.327, -83.70, -1178.00, 2.005, -104.50, -1163.00, 5.608, 65 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(-94.60))<45 AND ABS(t.`TPos_Y1`-(-1167.80))<45) OR (ABS(t.`TPos_X2`-(-94.60))<45 AND ABS(t.`TPos_Y2`-(-1167.80))<45) OR (ABS(t.`EPos_X`-(-83.70))<45 AND ABS(t.`EPos_Y`-(-1178.00))<45));

-- 4: Whetstone
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, -1608.96, -2718.80, 48.539, -1602.33, -2710.00, 48.539, -1621.90, -2694.90, 48.742, -1594.00, -2700.00, 51.539, 53 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(-1608.96))<45 AND ABS(t.`TPos_Y1`-(-2718.80))<45) OR (ABS(t.`TPos_X2`-(-1608.96))<45 AND ABS(t.`TPos_Y2`-(-2718.80))<45) OR (ABS(t.`EPos_X`-(-1621.90))<45 AND ABS(t.`EPos_Y`-(-2694.90))<45));

-- 5: Angel Pine
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, -2247.94, -2559.07, 31.921, -2240.48, -2562.93, 31.921, -2232.50, -2557.70, 31.921, -2240.00, -2573.00, 34.921, 62 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(-2247.94))<45 AND ABS(t.`TPos_Y1`-(-2559.07))<45) OR (ABS(t.`TPos_X2`-(-2247.94))<45 AND ABS(t.`TPos_Y2`-(-2559.07))<45) OR (ABS(t.`EPos_X`-(-2232.50))<45 AND ABS(t.`EPos_Y`-(-2557.70))<45));

-- 6: Dillimore
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, 655.66, -568.20, 16.501, 655.66, -562.00, 16.507, 660.50, -573.40, 16.335, 652.00, -580.50, 19.335, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(655.66))<45 AND ABS(t.`TPos_Y1`-(-568.20))<45) OR (ABS(t.`TPos_X2`-(655.66))<45 AND ABS(t.`TPos_Y2`-(-568.20))<45) OR (ABS(t.`EPos_X`-(660.50))<45 AND ABS(t.`EPos_Y`-(-573.40))<45));

-- 7: Montgomery
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, 1377.70, 461.60, 20.345, 1386.40, 457.70, 20.345, 1382.90, 464.70, 20.208, 1391.50, 452.00, 22.907, 65 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(1377.70))<45 AND ABS(t.`TPos_Y1`-(461.60))<45) OR (ABS(t.`TPos_X2`-(1377.70))<45 AND ABS(t.`TPos_Y2`-(461.60))<45) OR (ABS(t.`EPos_X`-(1382.90))<45 AND ABS(t.`EPos_Y`-(464.70))<45));

-- 8: Easter Basin (San Fierro)
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 500000, 10000, 10000, 10000, -1678.52, 410.49, 7.179, -1673.21, 415.82, 7.179, -1682.30, 424.90, 7.179, -1692.00, 400.00, 10.179, 45 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(-1678.52))<45 AND ABS(t.`TPos_Y1`-(410.49))<45) OR (ABS(t.`TPos_X2`-(-1678.52))<45 AND ABS(t.`TPos_Y2`-(410.49))<45) OR (ABS(t.`EPos_X`-(-1682.30))<45 AND ABS(t.`EPos_Y`-(424.90))<45));

-- 9: Juniper Hollow (San Fierro)
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 500000, 10000, 10000, 10000, -2410.80, 973.50, 45.460, -2410.80, 978.90, 45.460, -2418.80, 979.50, 45.296, -2404.50, 961.00, 48.296, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(-2410.80))<45 AND ABS(t.`TPos_Y1`-(973.50))<45) OR (ABS(t.`TPos_X2`-(-2410.80))<45 AND ABS(t.`TPos_Y2`-(973.50))<45) OR (ABS(t.`EPos_X`-(-2418.80))<45 AND ABS(t.`EPos_Y`-(979.50))<45));

-- 10: Bone County
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, 608.60, 1699.70, 6.992, 618.80, 1685.00, 6.992, 637.90, 1684.10, 6.992, 630.00, 1671.00, 9.992, 35 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(608.60))<45 AND ABS(t.`TPos_Y1`-(1699.70))<45) OR (ABS(t.`TPos_X2`-(608.60))<45 AND ABS(t.`TPos_Y2`-(1699.70))<45) OR (ABS(t.`EPos_X`-(637.90))<45 AND ABS(t.`EPos_Y`-(1684.10))<45));

-- 11: Fort Carson
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, 67.45, 1220.60, 19.140, 73.20, 1215.80, 19.125, 59.80, 1222.60, 18.862, 80.00, 1211.50, 21.850, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(67.45))<45 AND ABS(t.`TPos_Y1`-(1220.60))<45) OR (ABS(t.`TPos_X2`-(67.45))<45 AND ABS(t.`TPos_Y2`-(1220.60))<45) OR (ABS(t.`EPos_X`-(59.80))<45 AND ABS(t.`EPos_Y`-(1222.60))<45));

-- 12: El Quebrados
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, -1328.90, 2672.00, 50.062, -1327.40, 2682.85, 50.062, -1320.00, 2697.70, 50.266, -1332.00, 2693.50, 53.062, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(-1328.90))<45 AND ABS(t.`TPos_Y1`-(2672.00))<45) OR (ABS(t.`TPos_X2`-(-1328.90))<45 AND ABS(t.`TPos_Y2`-(2672.00))<45) OR (ABS(t.`EPos_X`-(-1320.00))<45 AND ABS(t.`EPos_Y`-(2697.70))<45));

-- 13: Tierra Robada
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, -1477.75, 1863.50, 32.632, -1465.20, 1864.40, 32.632, -1456.10, 1873.30, 32.632, -1458.00, 1857.00, 35.663, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(-1477.75))<45 AND ABS(t.`TPos_Y1`-(1863.50))<45) OR (ABS(t.`TPos_X2`-(-1477.75))<45 AND ABS(t.`TPos_Y2`-(1863.50))<45) OR (ABS(t.`EPos_X`-(-1456.10))<45 AND ABS(t.`EPos_Y`-(1873.30))<45));

-- 14: Tierra Robada, alte Tankstelle bei Valle Ocultado
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, -737.20, 2741.50, 47.226, -729.50, 2743.00, 47.226, -736.20, 2746.90, 47.226, -746.50, 2749.00, 50.265, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(-737.20))<45 AND ABS(t.`TPos_Y1`-(2741.50))<45) OR (ABS(t.`TPos_X2`-(-737.20))<45 AND ABS(t.`TPos_Y2`-(2741.50))<45) OR (ABS(t.`EPos_X`-(-736.20))<45 AND ABS(t.`EPos_Y`-(2746.90))<45));

-- 15: Alte Tankstelle an der Suedkueste (Flint County)
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 300000, 10000, 10000, 10000, 24.00, -2661.00, 40.543, 34.00, -2661.00, 40.541, 32.00, -2658.40, 40.527, 21.00, -2657.50, 43.524, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(24.00))<45 AND ABS(t.`TPos_Y1`-(-2661.00))<45) OR (ABS(t.`TPos_X2`-(24.00))<45 AND ABS(t.`TPos_Y2`-(-2661.00))<45) OR (ABS(t.`EPos_X`-(32.00))<45 AND ABS(t.`EPos_Y`-(-2658.40))<45));

-- 16: Las Venturas Nord (Spinybed)
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 500000, 10000, 10000, 10000, 2144.60, 2753.32, 10.961, 2150.40, 2742.52, 10.960, 2150.70, 2734.80, 11.177, 2133.00, 2741.00, 13.820, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(2144.60))<45 AND ABS(t.`TPos_Y1`-(2753.32))<45) OR (ABS(t.`TPos_X2`-(2144.60))<45 AND ABS(t.`TPos_Y2`-(2753.32))<45) OR (ABS(t.`EPos_X`-(2150.70))<45 AND ABS(t.`EPos_Y`-(2734.80))<45));

-- 17: Las Venturas Mitte (Emerald Isle)
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 500000, 10000, 10000, 10000, 2196.90, 2476.20, 10.995, 2207.70, 2473.20, 10.995, 2188.60, 2469.70, 11.242, 2213.50, 2461.50, 13.820, 90 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(2196.90))<45 AND ABS(t.`TPos_Y1`-(2476.20))<45) OR (ABS(t.`TPos_X2`-(2196.90))<45 AND ABS(t.`TPos_Y2`-(2476.20))<45) OR (ABS(t.`EPos_X`-(2188.60))<45 AND ABS(t.`EPos_Y`-(2469.70))<45));

-- 18: Las Venturas Sued (The Strip)
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 500000, 10000, 10000, 10000, 2112.00, 925.51, 10.960, 2117.90, 914.72, 10.960, 2117.50, 897.70, 11.179, 2106.00, 932.50, 13.820, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(2112.00))<45 AND ABS(t.`TPos_Y1`-(925.51))<45) OR (ABS(t.`TPos_X2`-(2112.00))<45 AND ABS(t.`TPos_Y2`-(925.51))<45) OR (ABS(t.`EPos_X`-(2117.50))<45 AND ABS(t.`EPos_Y`-(897.70))<45));

-- 19: Las Venturas Ost
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 500000, 10000, 10000, 10000, 2638.20, 1111.75, 10.960, 2642.60, 1100.96, 10.960, 2637.30, 1128.80, 11.179, 2626.00, 1096.00, 13.820, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(2638.20))<45 AND ABS(t.`TPos_Y1`-(1111.75))<45) OR (ABS(t.`TPos_X2`-(2638.20))<45 AND ABS(t.`TPos_Y2`-(1111.75))<45) OR (ABS(t.`EPos_X`-(2637.30))<45 AND ABS(t.`EPos_Y`-(1128.80))<45));

-- 20: Las Venturas West (Redsands West)
INSERT INTO `tankstellen` (`ID`,`Besitzer`,`Beschreibung`,`Preis`,`Benzin Liter`,`Diesel Liter`,`Kerosin Liter`,`TPos_X1`,`TPos_Y1`,`TPos_Z1`,`TPos_X2`,`TPos_Y2`,`TPos_Z2`,`EPos_X`,`EPos_Y`,`EPos_Z`,`S_PosX`,`S_PosY`,`S_PosZ`,`S_PosR`)
SELECT n.`ID`, '', 'Petrol Station', 500000, 10000, 10000, 10000, 1593.20, 2204.50, 11.060, 1599.10, 2193.71, 11.060, 1604.40, 2204.50, 10.820, 1612.00, 2188.50, 13.820, 0 FROM (SELECT COALESCE(MAX(`ID`),0)+1 AS `ID` FROM `tankstellen`) n
WHERE NOT EXISTS (SELECT 1 FROM `tankstellen` t WHERE (ABS(t.`TPos_X1`-(1593.20))<45 AND ABS(t.`TPos_Y1`-(2204.50))<45) OR (ABS(t.`TPos_X2`-(1593.20))<45 AND ABS(t.`TPos_Y2`-(2204.50))<45) OR (ABS(t.`EPos_X`-(1604.40))<45 AND ABS(t.`EPos_Y`-(2204.50))<45));

