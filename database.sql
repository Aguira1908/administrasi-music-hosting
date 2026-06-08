-- Script Database Oracle untuk Administrasi Music
-- Disesuaikan agar konsisten menggunakan GENERATED ALWAYS AS IDENTITY untuk semua Primary Key.

-- ==========================================
-- 1. DROP TABEL (Jika sudah ada)
-- ==========================================
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE jadwal CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE pembayaran CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE siswa CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE instruktur CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE users CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

-- ==========================================
-- 2. CREATE TABEL
-- ==========================================

-- Tabel users
CREATE TABLE users (
    id_user NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email VARCHAR2(100) NOT NULL UNIQUE,
    password VARCHAR2(255) NOT NULL,
    role VARCHAR2(20) NOT NULL
);

-- Tabel siswa
CREATE TABLE siswa (
    id_siswa NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nama VARCHAR2(100) NOT NULL,
    alamat VARCHAR2(255),
    no_hp VARCHAR2(20)
);

-- Tabel instruktur
CREATE TABLE instruktur (
    id_instruktur NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nama VARCHAR2(100) NOT NULL,
    instrument VARCHAR2(100),
    no_hp VARCHAR2(20)
);

-- Tabel jadwal
CREATE TABLE jadwal (
    id_jadwal NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_siswa NUMBER NOT NULL,
    id_instruktur NUMBER NOT NULL,
    instrument VARCHAR2(100),
    tanggal DATE NOT NULL,
    jam VARCHAR2(10) NOT NULL,
    CONSTRAINT fk_jadwal_siswa FOREIGN KEY (id_siswa) REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    CONSTRAINT fk_jadwal_instruktur FOREIGN KEY (id_instruktur) REFERENCES instruktur(id_instruktur) ON DELETE CASCADE
);

-- Tabel pembayaran
CREATE TABLE pembayaran (
    id_pembayaran NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_siswa NUMBER NOT NULL,
    jumlah NUMBER NOT NULL,
    tanggal_bayar DATE NOT NULL,
    status VARCHAR2(50) NOT NULL,
    CONSTRAINT fk_pembayaran_siswa FOREIGN KEY (id_siswa) REFERENCES siswa(id_siswa) ON DELETE CASCADE
);

-- ==========================================
-- 3. INSERT DATA ADMIN
-- ==========================================
-- Email: admin@admin.com
-- Password: 12345
INSERT INTO users (email, password, role) 
VALUES ('admin@example.com', 'admin123', 'admin');

COMMIT;
