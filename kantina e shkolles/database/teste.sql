
-- =====================================
-- PROJEKTI: KANTINA E SHKOLLES
-- FILE: teste.sql
-- =====================================

USE kantina_shkollore;

-- =====================================
-- TESTI 1: SHFAQJA E PRODUKTEVE
-- =====================================

SELECT *
FROM produktet;

-- =====================================
-- TESTI 2: SHFAQJA E KATEGORIVE
-- =====================================

SELECT *
FROM kategorite;

-- =====================================
-- TESTI 3: PRODUKTET ME KATEGORITE
-- =====================================

SELECT
    produktet.id,
    produktet.emri,
    produktet.cmimi,
    kategorite.emri AS kategoria

FROM produktet

INNER JOIN kategorite
ON produktet.kategoria_id = kategorite.id;

-- =====================================
-- TESTI 4: PRODUKTET ME CMIM NEN 2 EURO
-- =====================================

SELECT *
FROM produktet
WHERE cmimi < 2.00;

-- =====================================
-- TESTI 5: PRODUKTET ME SASE ME TE MADHE
-- =====================================

SELECT *
FROM produktet
WHERE sasia > 20;

-- =====================================
-- TESTI 6: SHFAQJA E NXENESVE
-- =====================================

SELECT *
FROM nxenesit;

-- =====================================
-- TESTI 7: KERKIMI I NJE NXENESI
-- =====================================

SELECT *
FROM nxenesit
WHERE emri = 'Ardit';

-- =====================================
-- TESTI 8: NUMRI I PRODUKTEVE
-- =====================================

SELECT COUNT(*) AS numri_produkteve
FROM produktet;

-- =====================================
-- TESTI 9: CMIMI MESATAR
-- =====================================

SELECT AVG(cmimi) AS cmimi_mesatar
FROM produktet;

-- =====================================
-- TESTI 10: PRODUKTI ME CMIMIN ME TE LARTE
-- =====================================

SELECT *
FROM produktet
ORDER BY cmimi DESC
LIMIT 1;

-- =====================================
-- TESTI 11: PRODUKTET SIPAS KATEGORISE
-- =====================================

SELECT
    kategorite.emri,
    COUNT(produktet.id) AS numri_produkteve

FROM kategorite

LEFT JOIN produktet
ON kategorite.id = produktet.kategoria_id

GROUP BY kategorite.id, kategorite.emri;

-- =====================================
-- TESTI 12: TESTIMI I POROSIVE
-- =====================================

SELECT *
FROM porosite;

-- =====================================
-- TESTI 13: TESTIMI I DETAJEVE
-- =====================================

SELECT *
FROM detajet_porosise;

-- =====================================
-- TESTI 14: PRODUKTET QE KANE SASI ZERO
-- =====================================

SELECT *
FROM produktet
WHERE sasia = 0;

-- =====================================
-- TESTI 15: PRODUKTET SIPAS CMIMIT
-- =====================================

SELECT *
FROM produktet
ORDER BY cmimi ASC;

-- =====================================
-- FUNDI I TESTIMIT
-- =====================================
