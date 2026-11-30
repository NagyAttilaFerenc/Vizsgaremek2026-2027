CREATE DATABASE IF NOT EXISTS utiterv
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE utiterv;

CREATE TABLE felhasznalok (
    id INT AUTO_INCREMENT PRIMARY KEY,
    felhasznalonev VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(120) NOT NULL UNIQUE,
    jelszo_hash VARCHAR(255) NOT NULL,
    teljes_nev VARCHAR(100) NOT NULL,
    letrehozva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE szolgaltatok (
    id INT AUTO_INCREMENT PRIMARY KEY,
    felhasznalo_id INT NOT NULL UNIQUE,
    megjelenitett_nev VARCHAR(150) NOT NULL,
    telefonszam VARCHAR(30) NULL,
    ellenorzott BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalok(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE helyszinek (
    id INT AUTO_INCREMENT PRIMARY KEY,
    varos VARCHAR(100) NOT NULL,
    orszag VARCHAR(100) NOT NULL DEFAULT 'Magyarország',
    iranyitoszam VARCHAR(15) NULL,
    UNIQUE (varos, orszag)
) ENGINE=InnoDB;

CREATE TABLE utitervek (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tulajdonos_id INT NOT NULL,
    cim VARCHAR(150) NOT NULL,
    leiras TEXT NULL,
    kezdo_datum DATE NOT NULL,
    veg_datum DATE NOT NULL,
    lathatosag ENUM('privat', 'megosztott', 'nyilvanos') NOT NULL DEFAULT 'privat',
    letrehozva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (tulajdonos_id) REFERENCES felhasznalok(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (veg_datum >= kezdo_datum)
) ENGINE=InnoDB;

CREATE TABLE utiterv_allomasok (
    id INT AUTO_INCREMENT PRIMARY KEY,
    utiterv_id INT NOT NULL,
    helyszin_id INT NOT NULL,
    sorszam INT NOT NULL,
    megjegyzes VARCHAR(500) NULL,
    erkezes DATETIME NULL,
    indulas DATETIME NULL,
    FOREIGN KEY (utiterv_id) REFERENCES utitervek(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (helyszin_id) REFERENCES helyszinek(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    UNIQUE (utiterv_id, sorszam)
) ENGINE=InnoDB;

CREATE TABLE foglalhato_elemek (
    id INT AUTO_INCREMENT PRIMARY KEY,
    szolgaltato_id INT NOT NULL,
    helyszin_id INT NOT NULL,
    megnevezes VARCHAR(150) NOT NULL,
    kategoria ENUM('szallas', 'program', 'transzfer') NOT NULL,
    egysegar DECIMAL(10, 2) NOT NULL,
    ferohely INT NOT NULL DEFAULT 1,
    aktiv BOOLEAN NOT NULL DEFAULT TRUE,
    FOREIGN KEY (szolgaltato_id) REFERENCES szolgaltatok(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (helyszin_id) REFERENCES helyszinek(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CHECK (egysegar >= 0)
) ENGINE=InnoDB;

CREATE TABLE foglalasok (
    id INT AUTO_INCREMENT PRIMARY KEY,
    utiterv_id INT NOT NULL,
    statusz ENUM('fuggo', 'megerositve', 'torolve', 'teljesitve') NOT NULL DEFAULT 'fuggo',
    vegosszeg DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    foglalva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (utiterv_id) REFERENCES utitervek(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (vegosszeg >= 0)
) ENGINE=InnoDB;

CREATE TABLE foglalas_tetelek (
    id INT AUTO_INCREMENT PRIMARY KEY,
    foglalas_id INT NOT NULL,
    foglalhato_elem_id INT NOT NULL,
    mennyiseg INT NOT NULL DEFAULT 1,
    foglalaskori_egysegar DECIMAL(10, 2) NOT NULL,
    szolgaltatas_datuma DATE NOT NULL,
    FOREIGN KEY (foglalas_id) REFERENCES foglalasok(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (foglalhato_elem_id) REFERENCES foglalhato_elemek(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CHECK (mennyiseg > 0),
    CHECK (foglalaskori_egysegar >= 0)
) ENGINE=InnoDB;

CREATE TABLE ertekelesek (
    id INT AUTO_INCREMENT PRIMARY KEY,
    foglalas_tetel_id INT NOT NULL UNIQUE,
    pontszam INT NOT NULL,
    velemeny TEXT NULL,
    letrehozva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (foglalas_tetel_id) REFERENCES foglalas_tetelek(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (pontszam BETWEEN 1 AND 5)
) ENGINE=InnoDB;

CREATE TABLE fizetesek (
    id INT AUTO_INCREMENT PRIMARY KEY,
    foglalas_id INT NOT NULL,
    osszeg DECIMAL(10, 2) NOT NULL,
    fizetesi_mod ENUM('kartya', 'atutalas', 'keszpenz', 'egyenleg') NOT NULL,
    statusz ENUM('fuggo', 'fizetve', 'sikertelen', 'visszateritve') NOT NULL DEFAULT 'fuggo',
    fizetve DATETIME NULL,
    FOREIGN KEY (foglalas_id) REFERENCES foglalasok(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CHECK (osszeg >= 0)
) ENGINE=InnoDB;