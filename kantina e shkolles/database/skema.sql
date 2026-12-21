
-- =====================================
-- PROJEKTI: KANTINA E SHKOLLES
-- FILE: skema.sql
-- =====================================

CREATE DATABASE IF NOT EXISTS kantina_shkollore;

USE kantina_shkollore;

-- =====================================
-- TABELA: NXENESIT
-- =====================================

CREATE TABLE IF NOT EXISTS nxenesit (
    id INT AUTO_INCREMENT PRIMARY KEY,
    emri VARCHAR(100) NOT NULL,
    mbiemri VARCHAR(100) NOT NULL,
    klasa VARCHAR(20) NOT NULL,
    paralelja VARCHAR(20),
    email VARCHAR(150) UNIQUE,
    data_regjistrimit TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================
-- TABELA: KATEGORITE
-- =====================================

CREATE TABLE IF NOT EXISTS kategorite (
    id INT AUTO_INCREMENT PRIMARY KEY,
    emri VARCHAR(100) NOT NULL UNIQUE,
    pershkrimi TEXT
);

-- =====================================
-- TABELA: PRODUKTET
-- =====================================

CREATE TABLE IF NOT EXISTS produktet (
    id INT AUTO_INCREMENT PRIMARY KEY,
    emri VARCHAR(100) NOT NULL,
    pershkrimi TEXT,
    cmimi DECIMAL(10,2) NOT NULL,
    sasia INT DEFAULT 0,
    kategoria_id INT,
    statusi ENUM('Aktiv','Joaktiv') DEFAULT 'Aktiv',

    FOREIGN KEY (kategoria_id)
    REFERENCES kategorite(id),

    CHECK (cmimi >= 0),
    CHECK (sasia >= 0)
);

-- =====================================
-- TABELA: POROSITE
-- =====================================

CREATE TABLE IF NOT EXISTS porosite (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nxenesi_id INT NOT NULL,
    data_porosise TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    totali DECIMAL(10,2) NOT NULL,
    menyra_pageses VARCHAR(50),
    shenimi TEXT,

    statusi ENUM(
        'Ne pritje',
        'Ne pergatitje',
        'Perfunduar',
        'Anuluar'
    ) DEFAULT 'Ne pritje',

    FOREIGN KEY (nxenesi_id)
    REFERENCES nxenesit(id),

    CHECK (totali >= 0)
);

-- =====================================
-- TABELA: DETAJET E POROSISE
-- =====================================

CREATE TABLE IF NOT EXISTS detajet_porosise (
    id INT AUTO_INCREMENT PRIMARY KEY,
    porosia_id INT NOT NULL,
    produkti_id INT NOT NULL,
    sasia INT NOT NULL,
    cmimi DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (porosia_id)
    REFERENCES porosite(id),

    FOREIGN KEY (produkti_id)
    REFERENCES produktet(id),

    CHECK (sasia > 0),
    CHECK (cmimi >= 0)
);

-- =====================================
-- TABELA: ADMINISTRATORET
-- =====================================

CREATE TABLE IF NOT EXISTS administratoret (
    id INT AUTO_INCREMENT PRIMARY KEY,
    emri VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    data_krijimit TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================
-- TABELA: HISTORIKU I STATUSIT
-- =====================================

CREATE TABLE IF NOT EXISTS historiku_porosive (
    id INT AUTO_INCREMENT PRIMARY KEY,
    porosia_id INT NOT NULL,
    statusi_i_ri VARCHAR(50) NOT NULL,
    data_ndryshimit TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (porosia_id)
    REFERENCES porosite(id)
);
