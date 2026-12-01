-- Migration V001: Inisialisasi tabel utama Sistem Inventori
-- Dibuat oleh: Anggota 2

CREATE DATABASE IF NOT EXISTS inventori_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE inventori_db;

-- 1. Tabel Kategori
CREATE TABLE kategori (
  id_kategori INT AUTO_INCREMENT PRIMARY KEY,
  nama_kategori VARCHAR(100) NOT NULL UNIQUE,
  keterangan TEXT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. Tabel Pengguna
CREATE TABLE pengguna (
  id_user INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  nama_lengkap VARCHAR(100) NOT NULL,
  role ENUM('admin', 'petugas', 'manajer') NOT NULL DEFAULT 'petugas',
  aktif BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

-- 3. Tabel Barang
CREATE TABLE barang (
  id_barang INT AUTO_INCREMENT PRIMARY KEY,
  kode_barang VARCHAR(30) NOT NULL UNIQUE,
  nama_barang VARCHAR(150) NOT NULL,
  id_kategori INT NOT NULL,
  satuan VARCHAR(20) NOT NULL,
  harga DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  stok INT NOT NULL DEFAULT 0,
  stok_minimum INT NOT NULL DEFAULT 5,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_barang_kategori
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_barang_harga CHECK (harga >= 0),
  CONSTRAINT chk_barang_stok CHECK (stok >= 0),
  CONSTRAINT chk_barang_stok_min CHECK (stok_minimum >= 0)
) ENGINE=InnoDB;

-- 4. Tabel Transaksi
CREATE TABLE transaksi (
  id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
  no_transaksi VARCHAR(40) NOT NULL UNIQUE,
  tanggal_transaksi DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  jenis ENUM('MASUK', 'KELUAR', 'PENYESUAIAN') NOT NULL,
  id_user INT NOT NULL,
  catatan TEXT NULL,
  CONSTRAINT fk_transaksi_pengguna
    FOREIGN KEY (id_user) REFERENCES pengguna(id_user)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 5. Tabel Detail Transaksi
CREATE TABLE detail_transaksi (
  id_detail INT AUTO_INCREMENT PRIMARY KEY,
  id_transaksi INT NOT NULL,
  id_barang INT NOT NULL,
  jumlah INT NOT NULL,
  harga_saat_transaksi DECIMAL(12,2) NOT NULL,
  CONSTRAINT fk_detail_transaksi
    FOREIGN KEY (id_transaksi) REFERENCES transaksi(id_transaksi)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_detail_barang
    FOREIGN KEY (id_barang) REFERENCES barang(id_barang)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_detail_jumlah CHECK (jumlah > 0),
  CONSTRAINT chk_detail_harga CHECK (harga_saat_transaksi >= 0)
) ENGINE=InnoDB;