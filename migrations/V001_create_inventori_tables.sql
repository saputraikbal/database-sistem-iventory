CREATE DATABASE IF NOT EXISTS toko_outfit_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE toko_outfit_db;

CREATE TABLE kategori (
  id_kategori INT AUTO_INCREMENT PRIMARY KEY,
  nama_kategori VARCHAR(100) NOT NULL UNIQUE,
  keterangan TEXT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE pengguna (
  id_user INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  nama_lengkap VARCHAR(120) NOT NULL,
  role ENUM('admin', 'petugas', 'manajer') NOT NULL DEFAULT 'petugas',
  aktif BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE barang (
  id_barang INT AUTO_INCREMENT PRIMARY KEY,
  kode_barang VARCHAR(30) NOT NULL UNIQUE,
  nama_barang VARCHAR(150) NOT NULL,
  id_kategori INT NOT NULL,
  harga_satuan DECIMAL(12,2) NOT NULL,
  satuan VARCHAR(30) NOT NULL,
  stok INT NOT NULL,
  stok_minimum INT NOT NULL,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_barang_kategori
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_barang_harga_nonneg
    CHECK (harga_satuan >= 0),
  CONSTRAINT chk_barang_stok_min_nonneg
    CHECK (stok_minimum >= 0),
  CONSTRAINT chk_barang_stok_vs_minimum
    CHECK (stok >= stok_minimum)
);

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
);

CREATE TABLE detail_transaksi (
  id_detail INT AUTO_INCREMENT PRIMARY KEY,
  id_transaksi INT NOT NULL,
  id_barang INT NOT NULL,
  jumlah INT NOT NULL,
  harga_transaksi DECIMAL(12,2) NOT NULL,
  CONSTRAINT fk_detail_transaksi_header
    FOREIGN KEY (id_transaksi) REFERENCES transaksi(id_transaksi)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_detail_transaksi_barang
    FOREIGN KEY (id_barang) REFERENCES barang(id_barang)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_detail_jumlah_positif
    CHECK (jumlah > 0),
  CONSTRAINT chk_detail_harga_nonneg
    CHECK (harga_transaksi >= 0)
);
