
-- =====================================
-- PROJEKTI: KANTINA E SHKOLLES
-- FILE: seed.sql
-- =====================================

USE kantina_shkollore;

-- =====================================
-- KATEGORITE
-- =====================================

INSERT INTO kategorite (emri, pershkrimi)
VALUES
('Ushqime', 'Ushqime te ndryshme'),
('Pije', 'Pije te fresketa'),
('Peme', 'Peme te fresketa'),
('Embelsira', 'Embelsira te ndryshme');

-- =====================================
-- PRODUKTET
-- =====================================

INSERT INTO produktet
(emri, pershkrimi, cmimi, sasia, kategoria_id)
VALUES

('Sanduiç',
 'Sanduiç me djathe dhe perime',
 1.50, 30, 1),

('Pizza',
 'Pizza me djathe dhe salce',
 2.00, 20, 1),

('Hamburger',
 'Hamburger me perberes te fresket',
 2.50, 15, 1),

('Tost',
 'Tost me djathe',
 1.20, 25, 1),

('Uje',
 'Uje i ambalazhuar',
 0.50, 50, 2),

('Leng',
 'Leng frutash',
 1.00, 40, 2),

('Molle',
 'Molle e fresket',
 0.40, 30, 3),

('Banane',
 'Banane e fresket',
 0.50, 25, 3),

('Kroasan',
 'Kroasan me cokollate',
 0.80, 20, 4),

('Biskota',
 'Biskota te ndryshme',
 0.70, 35, 4);

-- =====================================
-- NXENESIT
-- =====================================

INSERT INTO nxenesit
(emri, mbiemri, klasa, paralelja, email)
VALUES

('Ardit', 'Krasniqi', '10', '10/1',
 'ardit@example.com'),

('Era', 'Berisha', '11', '11/2',
 'era@example.com'),

('Dion', 'Gashi', '12', '12/1',
 'dion@example.com'),

('Sara', 'Hoxha', '10', '10/2',
 'sara@example.com'),

('Luan', 'Bytyqi', '13', '13/1',
 'luan@example.com');

-- =====================================
-- ADMINISTRATORI
-- =====================================

-- Password hash duhet te vendoset nga backend.
-- Nuk vendosim password tekstual ketu.

-- =====================================
-- FUNDI I SEED
-- =====================================
