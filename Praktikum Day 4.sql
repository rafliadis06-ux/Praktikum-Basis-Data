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

SELECT anggota.nama,
	buku.judul,
	peminjaman.tanggal_pinjam,
	detail_pinjam.jumlah
FROM anggota
INNER JOIN peminjaman
	ON anggota.id_anggota = peminjaman.id_anggota
INNER JOIN detail_pinjam
	ON peminjaman.id_peminjaman = detail_pinjam.id_peminjaman
INNER JOIN buku
	ON detail_pinjam.id_buku = buku.id_buku;