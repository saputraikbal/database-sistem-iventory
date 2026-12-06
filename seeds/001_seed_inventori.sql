USE toko_outfit_db;

INSERT INTO kategori (nama_kategori, keterangan) VALUES
('Hoodie', 'Meliputi hoodie biasa dan zip hoodie'),
('T-Shirt', 'Meliputi kaus oblong, kaus lengan panjang, kaus polo, dan kemeja'),
('Pants', 'Meliputi celana bahan, celana jeans (panjang/pendek), celana kargo (panjang/pendek), dan celana training'),
('Shoes', 'Meliputi sepatu sneakers, casual, outdoor, dan running'),
('Aksesoris', 'Meliputi jam tangan, topi, kaus kaki, serta hip pouch atau hand bag');

INSERT INTO pengguna (username, nama_lengkap, role, aktif) VALUES
('admin_outfit', 'Raka Pratama', 'admin', TRUE),
('kasir_nina', 'Nina Anggraini', 'petugas', TRUE),
('gudang_budi', 'Budi Santoso', 'petugas', TRUE),
('mgr_sari', 'Sari Wulandari', 'manajer', TRUE),
('staff_lama', 'Dimas Aditya', 'petugas', FALSE);

INSERT INTO barang (kode_barang, nama_barang, id_kategori, harga_satuan, satuan, stok, stok_minimum) VALUES
-- Hoodie (id_kategori = 1)
('HD-001', 'Hoodie Fleece Polos Hitam', 1, 165000.00, 'pcs', 10, 5),
('HD-002', 'Zip Hoodie Oversize Abu Tua', 1, 185000.00, 'pcs', 12, 5),
-- T-Shirt (id_kategori = 2)
('TS-001', 'Kaus Oblong Cotton Combed 24s Putih', 2, 75000.00, 'pcs', 20, 8),
('TS-002', 'Kaus Lengan Panjang Rib Navy', 2, 95000.00, 'pcs', 14, 6),
('TS-003', 'Kaus Polo Pique Hitam', 2, 115000.00, 'pcs', 12, 5),
('TS-004', 'Kemeja Flanel Kotak Olive', 2, 145000.00, 'pcs', 10, 5),
-- Pants (id_kategori = 3)
('PT-001', 'Celana Bahan Slim Fit Charcoal', 3, 175000.00, 'pcs', 10, 4),
('PT-002', 'Celana Jeans Panjang Raw Indigo', 3, 210000.00, 'pcs', 12, 5),
('PT-003', 'Celana Jeans Pendek Washed Blue', 3, 155000.00, 'pcs', 9, 4),
('PT-004', 'Celana Kargo Panjang Ripstop Khaki', 3, 195000.00, 'pcs', 11, 5),
('PT-005', 'Celana Kargo Pendek Olive', 3, 150000.00, 'pcs', 10, 4),
('PT-006', 'Celana Training Jogger Hitam', 3, 135000.00, 'pcs', 14, 6),
-- Shoes (id_kategori = 4)
('SH-001', 'Sepatu Sneakers Canvas Putih', 4, 295000.00, 'pasang', 10, 4),
('SH-002', 'Sepatu Casual Slip-On Coklat', 4, 260000.00, 'pasang', 8, 3),
('SH-003', 'Sepatu Outdoor Trail Grip', 4, 380000.00, 'pasang', 7, 3),
('SH-004', 'Sepatu Running Mesh Hitam', 4, 320000.00, 'pasang', 9, 4),
-- Aksesoris (id_kategori = 5)
('AK-001', 'Jam Tangan Strap Kulit Coklat', 5, 225000.00, 'pcs', 8, 3),
('AK-002', 'Topi Baseball Cap Hitam', 5, 65000.00, 'pcs', 15, 6),
('AK-003', 'Kaus Kaki Crew Putih', 5, 25000.00, 'pasang', 25, 10),
('AK-004', 'Hip Pouch Cordura Hitam', 5, 120000.00, 'pcs', 10, 4),
('AK-005', 'Hand Bag Kanvas Minimalis', 5, 130000.00, 'pcs', 9, 4);

INSERT INTO transaksi (no_transaksi, tanggal_transaksi, jenis, id_user, catatan) VALUES
('TRX-20261206-001', '2026-12-06 09:00:00', 'MASUK', 3, 'Stok awal masuk dari supplier outfit'),
('TRX-20261206-002', '2026-12-06 14:30:00', 'KELUAR', 2, 'Penjualan kasir harian');

INSERT INTO detail_transaksi (id_transaksi, id_barang, jumlah, harga_transaksi) VALUES
(1, 1, 10, 165000.00),
(1, 3, 20, 75000.00),
(2, 3, 2, 75000.00);
