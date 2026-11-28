CREATE TABLE buku (
id_buku INTEGER PRIMARY KEY,
judul_buku VARCHAR(100),
penulis VARCHAR(100),
penerbit VARCHAR(100),
tahun_terbit INTEGER,
harga NUMERIC(12,2),
stok INTEGER
);

INSERT INTO buku
(id_buku, judul_buku, penulis, penerbit,
tahun_terbit, harga, stok)
VALUES
(1, 'Dasar Pemrograman Python','Andi Wijaya', 'Informatika', 2023, 85000, 10),
(2, 'Belajar Basis Data', 'Budi Santoso', 'Erlangga', 2022, 95000, 15),
(3, 'Pemrograman Java', 'Citra Dewi', 'Informatika', 2021, 90000, 8),
(4, 'Algoritma dan Struktur Data', 'Dedi Pratama', 'Andi', 2024, 110000, 12),
(5, 'Sistem Informasi', 'Eka Putri', 'Erlangga', 2023, 100000, 20);

SELECT * 
FROM buku
ORDER BY id_buku;

UPDATE buku
SET tahun_terbit = '2026'
WHERE penulis = 'Andi Wijaya';

UPDATE buku
SET tahun_terbit = '2021'
WHERE id_buku = 3;

UPDATE buku
SET penulis = 'Rafli Adi Saputra'
WHERE judul_buku = 'Belajar Basis Data';

ALTER TABLE buku
ADD COLUMN kategori VARCHAR(50);

UPDATE buku
SET kategori = 'Pemrograman'
WHERE id_buku IN (1, 3);

UPDATE buku
SET kategori = 'Basis Data'
WHERE id_buku = 2;

UPDATE buku
SET kategori = 'Algoritma'
WHERE id_buku = 4;

UPDATE buku
SET kategori = 'Sistem Informasi'
WHERE id_buku = 5;

SELECT id_buku, 
	judul_buku,
	kategori
FROM buku
ORDER BY id_buku;

ALTER TABLE buku
RENAME COLUMN stok TO jumlah_stok;

SELECT * 
FROM buku;

UPDATE buku
SET harga = 105000
WHERE id_buku = 2;

SELECT id_buku,
	judul_buku,
	harga
FROM buku
WHERE id_buku =2;

UPDATE buku
SET jumlah_stok = jumlah_stok + 5
WHERE id_buku = 1;

UPDATE buku
SET harga = 120000,
	jumlah_stok = 18
WHERE id_buku = 4;

SELECT *
FROM buku
ORDER BY id_buku;

DELETE FROM buku
WHERE id_buku = 5;

SELECT *
FROM buku
ORDER BY id_buku;

CREATE TABLE buku_sementara (
id INTEGER PRIMARY KEY,
nama_buku VARCHAR (100)
);

INSERT INTO buku_sementara
(id, nama_buku)
VALUES
(1, 'Buku Percobaan');

DROP TABLE buku_sementara;

SELECT *
FROM buku_sementara;

CREATE TABLE identitas (
NIM VARCHAR(20) PRIMARY KEY,
nama VARCHAR(100),
prodi VARCHAR(100),
fakultas VARCHAR(100),
semester INT
);

INSERT INTO identitas
VALUES
(20250803003, 'Rafli Adi Saputra', 'Sistem Informasi', 'Ilmu Komputer', 3),
(20250803085, 'Muhamad Rajib Gusti Saputra', 'Sistem Informasi', 'Ilmu Komputer', 3);

DROP TABLE identitas;

SELECT *
FROM identitas;

UPDATE identitas
SET semester = semester + 4
WHERE nama = 'Muhamad Rajib Gusti Saputra';