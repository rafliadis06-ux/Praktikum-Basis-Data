CREATE TABLE anggota (
id_anggota SERIAL PRIMARY KEY,
nama VARCHAR(100),
alamat TEXT,
no_telp VARCHAR (20),
tanggal_daftar DATE
);

INSERT INTO anggota (nama, alamat, no_telp, tanggal_daftar)
VALUES 
('Rafli Adi Saputra', 'Duta Indah Residence', '081286914815', '2025-09-01'),
('Muhammad Rajib Gusti Saputra', 'Jl Raya Kemiri', '081188006981', '2025-09-02'),
('Darel Randy', 'Imperial Park Sepatan', '08871787529', '2025-09-03'),
('Haikal', 'Dasana Indah', '081395690934', '2025-09-04'),
('Ferdi', 'Jatiuwung', '087702375148', '2025-09-05');

SELECT *
FROM anggota;

CREATE TABLE peminjaman (
    id_peminjaman SERIAL PRIMARY KEY,
    id_anggota INT,
    tanggal_pinjam DATE,
    tanggal_kembali DATE,
    status VARCHAR(20),
    FOREIGN KEY (id_anggota) REFERENCES anggota (id_anggota)
);

INSERT INTO peminjaman (id_peminjaman, id_anggota, tanggal_pinjam, tanggal_kembali, status)
VALUES
(001, 1, '2026-09-14', '2026-09-15', 'Dipinjam'),
(002, 2, '2026-09-14', '2026-09-17', 'Dipinjam'),
(003, 3, '2026-09-15', '2026-09-17', 'Dikembalikan'),
(004, 4, '2026-09-17', '2026-09-18', 'Dipinjam'),
(005, 5, '2026-09-20', '2026-09-24', 'Dikembalikan');

SELECT *
FROM peminjaman;

CREATE TABLE kategori (
    id_kategori SERIAL PRIMARY KEY,
    nama_kategori VARCHAR(50)
);

INSERT INTO kategori (nama_kategori)
VALUES 
('Teknologi & Pemrograman'),
('Sosiologi & Sosial'),
('Novel & Fiksi'),
('Ekonomi & Bisnis'),
('Sejarah & Budaya');

SELECT *
FROM kategori;

CREATE TABLE penulis (
    id_penulis SERIAL PRIMARY KEY,
    nama_penulis VARCHAR(100)
);

INSERT INTO penulis (nama_penulis)
VALUES 
('Budi Raharjo'),
('Max Weber'),
('Tere Liye'),
('Rhenald Kasali'),
('Pramoedya Ananta Toer');

SELECT *
FROM penulis;

CREATE TABLE buku (
    id_buku SERIAL PRIMARY KEY,
    judul VARCHAR(150),
    isbn VARCHAR(30),
    tahun_terbit INT,
    penerbit VARCHAR(100),
    stok INT,
    id_kategori INT,
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori)
);

INSERT INTO buku (judul, isbn, tahun_terbit, penerbit, stok, id_kategori)
VALUES 
('Pemrograman SQL untuk Pemula', '978-602-03-1234-1', 2023, 'Informatika', 10, 1),
('Ekonomi Politik Masyarakat Modern', '978-979-22-5678-2', 2021, 'Gramedia', 5, 2),
('Hujan', '978-602-03-3243-3', 2016, 'Gramedia Pustaka Utama', 8, 3),
('Agile Business Strategy', '978-602-04-9876-4', 2022, 'Mizan', 7, 4),
('Bumi Manusia', '978-979-49-1123-5', 2005, 'Hasta Mitra', 4, 5);

SELECT *
FROM buku;

CREATE TABLE detail_pinjam (
    id_detail SERIAL PRIMARY KEY,
    id_peminjaman INT,
    id_buku INT,
    jumlah INT,
    FOREIGN KEY (id_peminjaman) REFERENCES peminjaman(id_peminjaman),
    FOREIGN KEY (id_buku) REFERENCES buku(id_buku)
);

INSERT INTO detail_pinjam (id_peminjaman, id_buku, jumlah)
VALUES 
(1, 1, 1),
(2, 3, 2),
(3, 2, 1),
(4, 5, 1),
(5, 4, 1);

SELECT *
FROM detail_pinjam;

CREATE TABLE buku_penulis (
    id_buku INT,
    id_penulis INT,
    FOREIGN KEY (id_buku) REFERENCES buku(id_buku),
    FOREIGN KEY (id_penulis) REFERENCES penulis(id_penulis)
);

INSERT INTO buku_penulis (id_buku, id_penulis)
VALUES 
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

SELECT *
FROM buku_penulis;

SELECT *
FROM peminjaman;

SELECT *
FROM buku;

SELECT anggota.nama,
	buku.judul,
	buku.tahun_terbit,
	buku.penerbit,
	kategori.nama_kategori,
	peminjaman.status
FROM anggota
INNER JOIN peminjaman
ON anggota.id_anggota = peminjaman.id_anggota
INNER JOIN detail_pinjam
ON peminjaman.id_peminjaman = detail_pinjam.id_peminjaman
INNER JOIN buku
ON detail_pinjam.id_buku = buku.id_buku
INNER JOIN kategori
ON buku.id_kategori = kategori.id_kategori
WHERE peminjaman.status = 'Dikembalikan';

SELECT anggota.nama,
	peminjaman.tanggal_pinjam,
	buku.judul,
	kategori.nama_kategori,
	penulis.nama_penulis,
	peminjaman.tanggal_kembali
FROM anggota
INNER JOIN peminjaman
ON anggota.id_anggota = peminjaman.id_anggota
INNER JOIN detail_pinjam
ON peminjaman.id_peminjaman = detail_pinjam.id_peminjaman
INNER JOIN buku
ON detail_pinjam.id_buku = buku.id_buku
INNER JOIN kategori
ON buku.id_kategori = kategori.id_kategori
INNER JOIN buku_penulis
ON buku.id_buku = buku_penulis.id_buku
INNER JOIN penulis
ON buku_penulis.id_penulis = penulis.id_penulis
WHERE peminjaman.status = 'Dipinjam';

SELECT *
FROM detail_pinjam;


-- BEGIN;

-- DROP TABLE detail_pinjam;
-- WHERE id_peminjaman = 1;

-- ROLLBACK;

SELECT anggota.nama,
	peminjaman.tanggal_pinjam
FROM anggota
INNER JOIN peminjaman
ON anggota.id_anggota = peminjaman.id_anggota;

SELECT anggota.nama,
	peminjaman.tanggal_pinjam,
	buku.judul
FROM anggota
INNER JOIN peminjaman
ON anggota.id_anggota = peminjaman.id_anggota
INNER JOIN detail_pinjam
ON peminjaman.id_peminjaman = detail_pinjam.id_peminjaman
INNER JOIN buku
ON detail_pinjam.id_buku = buku.id_buku;

SELECT anggota.nama AS nama_anggota,
	buku.judul AS judul_buku,
	peminjaman.tanggal_pinjam,
	detail_pinjam.jumlah
FROM anggota 
INNER JOIN peminjaman
	ON anggota.id_anggota = peminjaman.id_anggota
INNER JOIN detail_pinjam
	ON peminjaman.id_peminjaman = detail_pinjam.id_peminjaman
INNER JOIN buku
	ON detail_pinjam.id_buku = buku.id_buku
ORDER BY jumlah DESC;