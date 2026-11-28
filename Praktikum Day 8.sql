SELECT 
	anggota.nama,
	peminjaman.tanggal_pinjam
FROM anggota
INNER JOIN peminjaman
	ON anggota.id_anggota = peminjaman.id_anggota;

SELECT 
	anggota.nama,
	peminjaman.tanggal_pinjam,
	buku.judul
FROM anggota
INNER JOIN peminjaman
	ON anggota.id_anggota = peminjaman.id_anggota
INNER JOIN detail_pinjam
	ON peminjaman.id_peminjaman = detail_pinjam.id_peminjaman
INNER JOIN buku
	ON detail_pinjam.id_buku = buku.id_buku;

SELECT 
	anggota.nama,
	buku.judul,
	peminjaman.tanggal_pinjam,
	detail_pinjam.jumlah
FROM anggota
INNER JOIN peminjaman
	ON anggota.id_anggota = peminjaman.id_anggota
INNER JOIN detail_pinjam
	ON peminjaman.id_peminjaman = detail_pinjam.id_peminjaman
INNER JOIN buku
	ON detail_pinjam.id_buku = buku.id_buku
GROUP BY 
	anggota.nama,
	buku.judul,
	peminjaman.tanggal_pinjam,
	detail_pinjam.jumlah;

SELECT COUNT(*) AS jumlah_baris_buku
FROM buku;

SELECT SUM(jumlah) AS total_eksemplar_dipinjam 
FROM detail_pinjam;

SELECT *
FROM detail_pinjam;

SELECT AVG(harga) AS rata_rata_harga,
MIN(harga) AS harga_terendah, MAX(harga) AS harga_tertinggi
FROM buku;

SELECT COUNT(nama_kategori) AS kategori_terisi 
FROM kategori;

SELECT COUNT(nama) AS jumlah_anggota
FROM anggota;

SELECT SUM(stok) AS jumlah_buku
FROM buku;

ALTER TABLE buku
ADD harga numeric(12,2);

ALTER TABLE buku
ALTER COLUMN harga TYPE DECIMAL(20,2);

INSERT INTO buku (harga)
VALUES
(160000),
(85000),
(75000),
(120000),
(90000);

DELETE FROM buku;
WHERE id_buku IN ('6', '7', '8', '9', '10');

UPDATE buku
SET harga = '90000'
WHERE id_buku = 5;

SELECT * FROM buku;

SELECT 
	a.id_anggota, a.nama,
	p.id_peminjaman, p.tanggal_pinjam 
FROM anggota AS a
INNER JOIN peminjaman AS p 
ON a.id_anggota = p.id_anggota
ORDER BY a.nama;

SELECT 
	a.nama, p.id_peminjaman,
	b.judul, dp.jumlah 
FROM anggota AS a
RIGHT JOIN peminjaman AS p
ON a.id_anggota = p.id_anggota 
RIGHT JOIN detail_pinjam AS dp
ON p.id_peminjaman = dp.id_peminjaman 
RIGHT JOIN buku AS b
ON dp.id_buku = b.id_buku 
ORDER BY p.id_peminjaman;

SELECT * 
FROM peminjaman
NATURAL JOIN detail_pinjam;

DELETE FROM peminjaman
WHERE id_anggota = '4';

UPDATE peminjaman
SET id_peminjaman 

UPDATE peminjaman
SET status = 'Dikembalikan'
WHERE id_peminjaman = '1';

INSERT INTO peminjaman
VALUES
(3, 3, '2026-09-20', NULL, 'Dipinjam'),
(4, 4, '2026-09-22', '2026-09-23', 'Dikembalikan'),
(5, 5, '2026-09-25', '2026-09-27', 'Dikembalikan');

INSERT INTO detail_pinjam
VALUES
(8, 2, 1),
(9, 4, 1),
(10, 5, 3);

UPDATE detail_pinjam
SET jumlah = '3'
WHERE id_detail = '10';

--Hasil Eksekusi
--Kuis 1:
SELECT 
	a.id_anggota, 
	a.nama,
	p.id_peminjaman, 
	p.tanggal_pinjam 
FROM anggota AS a
INNER JOIN peminjaman AS p 
ON a.id_anggota = p.id_anggota
ORDER BY a.nama;

--Kuis 2:
SELECT 
	a.id_anggota, 
	a.nama,
	p.id_peminjaman, 
	p.tanggal_pinjam 
FROM anggota AS a
LEFT JOIN peminjaman AS p
ON a.id_anggota = p.id_anggota 
ORDER BY a.nama;

--Kuis 3:
SELECT 
	a.nama, 
	p.id_peminjaman,
	b.judul, 
	dp.jumlah 
FROM anggota AS a
JOIN peminjaman AS p
ON a.id_anggota = p.id_anggota 
JOIN detail_pinjam AS dp
ON p.id_peminjaman = dp.id_peminjaman 
JOIN buku AS b
ON dp.id_buku = b.id_buku 
ORDER BY p.id_peminjaman;

--Praktikum 1: Query Join (INNER, RIGHT, LEFT)
--Kasus 1:
SELECT 
	a.nama,
	SUM(dp.jumlah) AS jumlah_transaksi
FROM anggota AS a
LEFT JOIN peminjaman AS p
	ON a.id_anggota = p.id_anggota
LEFT JOIN detail_pinjam AS dp
	ON p.id_peminjaman = dp.id_peminjaman
GROUP BY a.nama
ORDER BY jumlah_transaksi DESC;

SELECT * FROM buku;
SELECT * FROM peminjaman;
SELECT * FROM detail_pinjam;

UPDATE detail_pinjam
SET id_buku = 6
WHERE id_detail = 6;
--Kasus 2:
SELECT 
	a.nama,
	p.tanggal_pinjam,
	b.judul
FROM anggota AS a
INNER JOIN peminjaman AS p
	ON a.id_anggota = p.id_anggota
INNER JOIN detail_pinjam AS dp
	ON p.id_peminjaman = dp.id_peminjaman
INNER JOIN buku AS b
	ON dp.id_buku = b.id_buku
WHERE p.tanggal_pinjam = '2026-09-14';

--Kasus 3:
SELECT a.nama,
	p.tanggal_pinjam,
	p.tanggal_kembali,
	p.status
FROM anggota AS a
RIGHT JOIN peminjaman AS p
ON a.id_anggota = p.id_anggota
ORDER BY p.tanggal_pinjam;

--PRAKTIKUM 2 – AGGREGATE FUNCTIONS – Menghitung Data
--Hasil Eksekusi
--Kuis 1:
-- Menghitung jumlah baris buku
SELECT COUNT(*) AS jumlah_buku
FROM buku;

--Kuis 2:
SELECT 
	'Rp' || REPLACE(TO_CHAR(AVG(harga), 'FM999,999'), ',', '.') AS rata_rata_harga,
	'Rp' || REPLACE(TO_CHAR(MIN(harga), 'FM999,999'), ',', '.') AS harga_terendah, 
	'Rp' || REPLACE(TO_CHAR(MAX(harga), 'FM999,999'), ',', '.') AS harga_tertinggi
FROM buku;

--Kuis 3:
SELECT COUNT(nama_kategori) AS jumlah_kategori
FROM kategori;

-- Latihan Mandiri Praktikum 2:
--No 1:
SELECT COUNT(nama) AS jumlah_anggota_terdaftar
FROM anggota;

--No 2:
SELECT SUM(stok) AS total_stok_buku
FROM buku;

--No 3:
SELECT 
	'Rp' || REPLACE(TO_CHAR(MIN(harga), 'FM999,999'), ',', '.') AS harga_termurah, 
	'Rp' || REPLACE(TO_CHAR(MAX(harga), 'FM999,999'), ',', '.') AS harga_termahal
FROM buku;

--No 4:
SELECT ROUND(AVG(stok), 1) AS rata_rata_stok_buku
FROM buku;

SELECT * FROM buku
SELECT * FROM penulis;

INSERT INTO buku
VALUES
(6, 'Basis Data dengan PostgreSQL', '978-623-01-4207-9', 2025, 'Penerbit Andi', 15, 1, 99000),
(7, 'Berdamai dengan Frustasi', '978-623-400-695-7', 2023, 'ANAK HEBAT INDONESIA', 8, 2, 69000);

--PRAKTIKUM 3 – GROUP BY – Mengelompokkan Data
--Kuis 1:
SELECT k.id_kategori,
	k.nama_kategori, 
	COUNT(b.id_buku) AS jumlah_judul
FROM kategori AS k 
LEFT JOIN buku AS b
ON k.id_kategori = b.id_kategori 
GROUP BY k.id_kategori, k.nama_kategori 
ORDER BY jumlah_judul DESC;

--Kuis 2:
SELECT k.nama_kategori AS kategori,
	'Rp' || REPLACE(TO_CHAR(AVG(b.harga), 'FM999,999'), ',', '.') AS average_price
FROM buku AS b
INNER JOIN kategori AS k
ON b.id_kategori = k.id_kategori
GROUP BY k.nama_kategori;

SELECT * FROM anggota;

ALTER TABLE anggota
ADD COLUMN program_studi VARCHAR(50);

UPDATE anggota
SET program_studi = 'Ilmu Keperawatan'
WHERE id_anggota = 5;

SELECT * FROM anggota;

--Latihan Mandiri Praktikum 3:
--No 1:
SELECT program_studi,
	COUNT(nama) AS jumlah_anggota
FROM anggota
GROUP BY program_studi
ORDER BY jumlah_anggota DESC;

--No 2:
SELECT k.nama_kategori AS kategori,
	COUNT(b.judul) AS jumlah
FROM kategori AS k
INNER JOIN buku AS b
ON k.id_kategori = b.id_kategori
GROUP BY k.nama_kategori
ORDER BY jumlah DESC;

--No 3:
SELECT a.nama,
	COUNT(dp.jumlah) AS jumlah
FROM anggota AS a
LEFT JOIN peminjaman AS p
ON a.id_anggota = p.id_anggota
LEFT JOIN detail_pinjam AS dp
ON p.id_peminjaman = dp.id_peminjaman
GROUP BY a.nama
ORDER BY jumlah DESC;

--PRAKTIKUM 4 – HAVING – Menyaring Hasil Kelompok
--Hasil Eksekusi
--Kuis 1:
SELECT k.nama_kategori AS nama,
	COUNT(b.judul) AS jumlah_buku
FROM kategori AS k
INNER JOIN buku AS b
ON k.id_kategori = b.id_kategori
GROUP BY k.nama_kategori
HAVING COUNT(b.judul) > 3
ORDER BY jumlah_buku DESC;

--Kuis 2:
SELECT k.nama_kategori,
	COUNT(b.id_buku) AS jumlah_buku_tersedia 
FROM kategori AS k
JOIN buku AS b
	ON k.id_kategori = b.id_kategori 
WHERE b.stok > 0
GROUP BY k.id_kategori, k.nama_kategori 
HAVING COUNT(b.id_buku) >= 2;

--Latihan Mandiri Praktikum 4
--No 1:
SELECT k.nama_kategori AS nama,
	COUNT(b.judul) AS jumlah
FROM kategori AS k
INNER JOIN buku AS b
	ON k.id_kategori = b.id_kategori
GROUP BY k.nama_kategori
HAVING COUNT(b.judul) >= 5
ORDER BY jumlah DESC;

--No 2:
SELECT a.nama,
	SUM(dp.jumlah) AS jumlah
FROM anggota AS a
INNER JOIN peminjaman AS p
	ON a.id_anggota = p.id_anggota
INNER JOIN detail_pinjam AS dp
	ON p.id_peminjaman = dp.id_peminjaman
GROUP BY a.nama, 
	dp.jumlah
HAVING dp.jumlah > 3;

--No 3:
SELECT k.nama_kategori AS name,
	'Rp' || REPLACE(TO_CHAR(AVG(b.harga), 'FM999,999'), ',', '.') AS average_price
FROM kategori AS k
INNER JOIN buku AS b
	ON k.id_kategori = b.id_kategori
GROUP BY k.nama_kategori
HAVING AVG(b.harga) > 100000
ORDER BY average_price DESC;

-- PRAKTIKUM 5 – SUBQUERY – Query Bertingkat
--Kuis 1:
SELECT id_buku AS id_book,
	judul AS title,
	'Rp' || REPLACE(TO_CHAR(harga, 'FM999,999'), ',', '.') AS average_price
FROM buku
WHERE harga > (
SELECT AVG(harga)
FROM buku
)
ORDER BY harga DESC;

--Kuis 2:
SELECT a.id_anggota,
	a.nama
FROM anggota AS a
WHERE a.id_anggota IN (
SELECT p.id_peminjaman
FROM peminjaman AS p
);

--Kuis 3:
SELECT a.id_anggota,
	a.nama
FROM anggota AS a
WHERE NOT EXISTS (
	SELECT 1
	FROM peminjaman AS p
	WHERE a.id_anggota = p.id_anggota
);

--Latihan Mandiri
--No 1:
SELECT judul AS title,
	TO_CHAR(harga, 'FM999,999') AS average_price
FROM buku
WHERE harga < (
SELECT AVG(harga)
FROM buku
)
GROUP BY judul, harga
ORDER BY harga ASC;

--No 2:
SELECT a.nama
FROM anggota AS a
WHERE NOT EXISTS (
SELECT 1
FROM peminjaman AS p
WHERE a.id_anggota = p.id_anggota
);

--No 3:
SELECT k.nama_kategori AS kategori_buku
FROM kategori AS k
WHERE EXISTS (
	SELECT 1
	FROM buku AS b
	WHERE k.id_kategori = b.id_kategori
)
GROUP BY k.id_kategori;
----------
SELECT id_buku, judul, TO_CHAR(AVG(harga), 'FM999,999') AS nominal
FROM buku
GROUP BY id_buku;

SELECT a.id_anggota,
	a.nama,
	p.id_peminjaman,
	dp.id_detail,
	dp.jumlah
FROM anggota AS a
INNER JOIN peminjaman AS p
	ON a.id_anggota = p.id_anggota
INNER JOIN detail_pinjam AS dp
	ON p.id_peminjaman = dp.id_peminjaman
GROUP BY a.id_anggota, p.id_peminjaman, dp.id_detail
ORDER BY p.id_peminjaman DESC;

UPDATE detail_pinjam
SET jumlah = 12
WHERE id_detail = 6;

ALTER TABLE detail_pinjam
ALTER COLUMN jumlah TYPE INTEGER;

SELECT * FROM detail_pinjam;

SELECT k.nama_kategori AS nama,
	 'Rp' || REPLACE(TO_CHAR(AVG(b.harga), 'FM999,999'), ',', '.') AS average_price
FROM kategori AS k
INNER JOIN buku AS b
ON k.id_kategori = b.id_kategori
GROUP BY k.nama_kategori;


SELECT * FROM anggota;

SELECT 
	TO_CHAR(SUM(harga), 'FM999,999,999') AS total_harga
FROM buku;

UPDATE anggota
SET no_telp = '085772515029'
WHERE id_anggota = 5;

SELECT * FROM detail_pinjam;

BEGIN TRANSACTION;

DELETE FROM detail_pinjam;

ROLLBACK;

UPDATE anggota
SET tanggal_daftar = (tanggal_daftar + INTERVAL '1 year')::date
WHERE EXTRACT(YEAR FROM tanggal_daftar) = 2025;

INSERT INTO anggota
VALUES
(7, 'Norin Elsa Salsabila', 'Kedaung 8 Sawangan Depok', '087793652144', '2026-09-10', 'Farmasi'),
(8, 'Nailah Karimah', 'Serdang Asri 1 Panongan', '081390045792', '2026-09-11', 'PGSD'),
(9, 'Ela Eliawati', 'Talaga Sari Balaraja', '087793746049', '2026-09-12', 'Teknik Informatika'),
(10,'Andhini', 'Telaga Bestari Balaraja', '081285930382', '2026-09-13', 'Akuntansi');

SELECT * FROM peminjaman
ORDER BY id_peminjaman;

UPDATE peminjaman
SET status = 'Dikembalikan'
WHERE id_peminjaman = 11;

SELECT * FROM detail_pinjam
ORDER BY id_detail;

INSERT INTO peminjaman
VALUES
(12, 9, '2026-11-21', '2026-11-23', 'Dikembalikan'),
(13, 9, '2026-11-22', '2026-11-23', 'Dikembalikan'),
(14, 9, '2026-11-23', '2026-11-24', 'Dikembalikan'),
(15, 7, '2026-11-24', '2026-11-24', 'Dikembalikan'),
(16, 9, '2026-11-25', NULL, 'Dipinjam'),
(17, 9, '2026-11-26', NULL, 'Dipinjam');

INSERT INTO detail_pinjam
VALUES
(17, 12, 5, 1),
(18, 13, 6, 1),
(19, 14, 8, 1),
(20, 15, 10, 3),
(21, 16, 13, 1),
(22, 17, 15, 1);

UPDATE detail_pinjam
SET jumlah = 3
WHERE id_detail = 20;

--STUDI KASUS TERPADU – LAPORAN AKTIVITAS PERPUSTAKAAN:
SELECT 
	a.id_anggota,
	a.nama,
	COUNT(DISTINCT(p.id_peminjaman)) AS jumlah_transaksi,
	SUM(dp.jumlah) AS total_eksemplar
FROM anggota AS a
INNER JOIN peminjaman AS p
	ON a.id_anggota = p.id_anggota
INNER JOIN detail_pinjam AS dp
	ON p.id_peminjaman = dp.id_peminjaman
GROUP BY a.id_anggota, a.nama
HAVING COUNT(DISTINCT(p.id_peminjaman)) > 2;

--Tantangan Pengembangan:
SELECT 
	a.nama,
	a.program_studi,
	SUM(dp.jumlah) AS jumlah_eksemplar
FROM anggota AS a
INNER JOIN peminjaman AS p
	ON a.id_anggota = p.id_anggota
INNER JOIN detail_pinjam AS dp
	ON p.id_peminjaman = dp.id_peminjaman
GROUP BY a.nama, a.program_studi
HAVING SUM(dp.jumlah) > 5
ORDER BY jumlah_eksemplar DESC;

--Subquery:
SELECT b.judul AS judul_buku, 
	b.tahun_terbit,
	k.nama_kategori AS kategori,
	'Rp' || REPLACE(TO_CHAR(AVG(b.harga), 'FM999,999'), ',', '.') AS average_price
FROM buku AS b
INNER JOIN kategori AS k
	ON b.id_kategori = k.id_kategori
WHERE b.harga < (
	SELECT AVG(b.harga)
	FROM buku AS b
)
GROUP BY b.judul, b.tahun_terbit, k.nama_kategori, b.harga
ORDER BY b.harga DESC;

SELECT 'Rp' || REPLACE(TO_CHAR(AVG(harga), 'FM999,999'), ',', '.') AS average_price
FROM buku;

SELECT judul
FROM buku;

SELECT b.judul,
	p.nama_penulis,
	b.isbn,
	k.nama_kategori AS kategori
FROM buku AS b
INNER JOIN kategori AS k
	ON b.id_kategori = k.id_kategori
INNER JOIN buku_penulis AS bp
	ON b.id_buku = bp.id_buku
INNER JOIN penulis AS p
	ON bp.id_penulis = p.id_penulis;

SELECT k.nama_kategori AS kategori,
	SUM(b.stok) AS jumlah
FROM kategori AS k
INNER JOIN buku AS b
	ON k.id_kategori = b.id_kategori
GROUP BY k.nama_kategori
ORDER BY jumlah DESC;