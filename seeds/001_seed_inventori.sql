-- Seed Data: Data awal Sistem Inventori
-- Dibuat oleh: Anggota 3

USE inventori_db;

-- 1. Data Kategori
INSERT INTO kategori (nama_kategori, keterangan) VALUES
  ('Elektronik', 'Perangkat elektronik dan aksesoris'),
  ('Alat Tulis Kantor', 'Kebutuhan kantor dan administrasi'),
  ('Kemasan & Logistik', 'Dus, bubble wrap, dan label pengiriman');

-- 2. Data Pengguna
INSERT INTO pengguna (username, nama_lengkap, role, aktif) VALUES
  ('admin_gudang', 'Rizky Pratama', 'admin', TRUE),
  ('petugas_1', 'Siti Rahma', 'petugas', TRUE),
  ('manajer_inv', 'Budi Santoso', 'manajer', TRUE);

-- 3. Data Barang
INSERT INTO barang (kode_barang, nama_barang, id_kategori, satuan, harga, stok, stok_minimum) VALUES
  ('BRG-001', 'Barcode Scanner USB', 1, 'unit', 450000.00, 18, 5),
  ('BRG-002', 'Kertas HVS A4 80gsm (Rim)', 2, 'rim', 55000.00, 4, 10),
  ('BRG-003', 'Lakban Bening 48mm', 3, 'roll', 12000.00, 35, 10),
  ('BRG-004', 'Kardus Packing Ukuran L', 3, 'pcs', 8500.00, 3, 15);

-- 4. Data Transaksi
INSERT INTO transaksi (no_transaksi, tanggal_transaksi, jenis, id_user, catatan) VALUES
  ('TRX-20261201-001', '2026-12-01 09:00:00', 'MASUK', 1, 'Stok awal dari supplier'),
  ('TRX-20261201-002', '2026-12-01 11:30:00', 'KELUAR', 2, 'Pengambilan operasional kantor'),
  ('TRX-20261201-003', '2026-12-01 14:15:00', 'PENYESUAIAN', 3, 'Opname fisik stok gudang');

-- 5. Data Detail Transaksi
INSERT INTO detail_transaksi (id_transaksi, id_barang, jumlah, harga_saat_transaksi) VALUES
  (1, 1, 20, 450000.00),
  (1, 2, 10, 55000.00),
  (1, 3, 40, 12000.00),
  (2, 1, 2, 450000.00),
  (2, 2, 6, 55000.00),
  (2, 3, 5, 12000.00),
  (3, 4, 3, 8500.00);