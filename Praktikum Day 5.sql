CREATE TABLE penjualan_awal (
	id_transaksi VARCHAR(10),
	nama_pelanggan VARCHAR (100),
	alamat VARCHAR (150),
	id_produk VARCHAR (10),
	nama_produk VARCHAR (100),
	harga NUMERIC (12,2),
	jumlah INT
);

INSERT INTO penjualan_awal
(id_transaksi, nama_pelanggan, alamat,
id_produk, nama_produk, harga, jumlah)
VALUES
('T001','Andi','Jakarta','P001','Laptop',7000000,1),
('T001','Andi','Jakarta','P002','Mouse',150000,2),
('T002','Budi','Tangerang','P003','Keyboard',250000,1),
('T003','Citra','Bekasi','P001','Laptop',7000000,1),
('T003','Citra','Bekasi','P002','Mouse',150000,1),
('T004','Dinda','Depok','P004','Monitor',2000000,2),
('T005','Eko','Bogor','P005','Printer',1800000,1),
('T006', 'Rafli', 'Tangerang', 'P006', 'Flashdisk', 300000, 2);

DROP TABLE penjualan_awal;

CREATE TABLE pelanggan (
 id_pelanggan VARCHAR(10) PRIMARY KEY,
 nama_pelanggan VARCHAR(100) NOT NULL,
 alamat VARCHAR(150)
);

INSERT INTO pelanggan
(id_pelanggan, nama_pelanggan, alamat)
VALUES
('C001', 'Andi', 'Jakarta'),
('C002', 'Budi', 'Tangerang'),
('C003', 'Citra', 'Bekasi'),
('C004', 'Dinda', 'Depok'),
('C005', 'Eko', 'Bogor');

INSERT INTO pelanggan
VALUES
('C006', 'Rafli', 'Tangerang');

CREATE TABLE produk (
 id_produk VARCHAR(10) PRIMARY KEY,
 nama_produk VARCHAR(100) NOT NULL,
 harga NUMERIC(12,2) NOT NULL
);

INSERT INTO produk
(id_produk, nama_produk, harga)
VALUES
('P001', 'Laptop', 7000000),
('P002', 'Mouse', 150000),
('P003', 'Keyboard', 250000),
('P004', 'Monitor', 2000000),
('P005', 'Printer', 1800000);

INSERT INTO produk
VALUES
('P006', 'Flashdisk', 300000);

CREATE TABLE transaksi (
 id_transaksi VARCHAR(10) PRIMARY KEY,
 id_pelanggan VARCHAR(10) NOT NULL,
 tanggal_transaksi DATE NOT NULL,
 CONSTRAINT fk_pelanggan
 FOREIGN KEY (id_pelanggan)
 REFERENCES pelanggan(id_pelanggan)
);

INSERT INTO transaksi
(id_transaksi, id_pelanggan, tanggal_transaksi)
VALUES
('T001', 'C001', '2026-10-01'),
('T002', 'C002', '2026-10-02'),
('T003', 'C003', '2026-10-03'),
('T004', 'C004', '2026-10-04'),
('T005', 'C005', '2026-10-05'),
('T006', 'C006', '2026-10-06');

CREATE TABLE detail_transaksi (
 id_transaksi VARCHAR(10),
 id_produk VARCHAR(10),
 jumlah INTEGER NOT NULL,
 CONSTRAINT pk_detail_transaksi
 PRIMARY KEY (id_transaksi, id_produk),
 CONSTRAINT fk_transaksi
 FOREIGN KEY (id_transaksi)
 REFERENCES transaksi(id_transaksi),
 CONSTRAINT fk_produk
 FOREIGN KEY (id_produk)
 REFERENCES produk(id_produk),
 CONSTRAINT cek_jumlah
 CHECK (jumlah > 0)
);

INSERT INTO detail_transaksi
(id_transaksi, id_produk, jumlah)
VALUES
('T001', 'P001', 1),
('T001', 'P002', 2),
('T002', 'P003', 1),
('T003', 'P001', 1),
('T003', 'P002', 1),
('T004', 'P004', 2),
('T005', 'P005', 1),
('T006', 'P006', 2);

SELECT * 
FROM penjualan_awal;

SELECT * 
FROM pelanggan;

SELECT *
FROM produk;

SELECT *
FROM transaksi
ORDER BY id_transaksi, id_pelanggan ASC;

SELECT *
FROM detail_transaksi;

SELECT nama_pelanggan, SUM(jumlah) AS total_pembelian
FROM penjualan_awal
GROUP BY nama_pelanggan
ORDER BY total_pembelian DESC;