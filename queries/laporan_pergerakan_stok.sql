-- Query Laporan Pergerakan Stok Toko Outfit
-- Dibuat oleh: Anggota 3

USE toko_outfit_db;

-- 1. Daftar barang yang stoknya di bawah atau sama dengan stok minimum (perlu restok)
SELECT
  b.kode_barang,
  b.nama_barang,
  k.nama_kategori,
  b.stok,
  b.stok_minimum,
  (b.stok_minimum - b.stok) AS selisih_restok,
  b.satuan
FROM barang b
JOIN kategori k ON b.id_kategori = k.id_kategori
WHERE b.stok <= b.stok_minimum
ORDER BY selisih_restok DESC;

-- 2. Riwayat pergerakan barang per transaksi (MASUK / KELUAR / PENYESUAIAN)
SELECT
  t.no_transaksi,
  t.tanggal_transaksi,
  t.jenis,
  p.nama_lengkap AS petugas,
  b.kode_barang,
  b.nama_barang,
  dt.jumlah,
  dt.harga_transaksi,
  (dt.jumlah * dt.harga_transaksi) AS subtotal_nilai
FROM detail_transaksi dt
JOIN transaksi t ON dt.id_transaksi = t.id_transaksi
JOIN barang b ON dt.id_barang = b.id_barang
JOIN pengguna p ON t.id_user = p.id_user
ORDER BY t.tanggal_transaksi DESC, t.id_transaksi DESC;

-- 3. Ringkasan total kuantitas per jenis transaksi dan per barang
SELECT
  b.kode_barang,
  b.nama_barang,
  t.jenis,
  SUM(dt.jumlah) AS total_unit
FROM detail_transaksi dt
JOIN transaksi t ON dt.id_transaksi = t.id_transaksi
JOIN barang b ON dt.id_barang = b.id_barang
GROUP BY b.id_barang, b.kode_barang, b.nama_barang, t.jenis
ORDER BY b.kode_barang, t.jenis;

-- 4. Estimasi nilai persediaan saat ini per kategori
SELECT
  k.nama_kategori,
  COUNT(b.id_barang) AS jumlah_item,
  SUM(b.stok) AS total_stok_unit,
  SUM(b.stok * b.harga_satuan) AS estimasi_nilai_rupiah
FROM kategori k
LEFT JOIN barang b ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
ORDER BY estimasi_nilai_rupiah DESC;
