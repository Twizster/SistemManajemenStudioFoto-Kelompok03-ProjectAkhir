CREATE DATABASE manajemen_sistem_studio_foto;
USE manajemen_sistem_studio_foto;


CREATE TABLE pelanggan (
    id_pelanggan INT PRIMARY KEY AUTO_INCREMENT,
    nama VARCHAR(100) NOT NULL,
    no_hp VARCHAR(20),
    alamat TEXT
);


CREATE TABLE pegawai (
    id_pegawai INT PRIMARY KEY AUTO_INCREMENT,
    nama VARCHAR(100) NOT NULL,
    jabatan ENUM('Fotografer', 'Admin'),
    no_hp VARCHAR(20)
);


CREATE TABLE paket_foto (
    id_paket INT PRIMARY KEY AUTO_INCREMENT,
    nama_paket VARCHAR(100) NOT NULL,
    harga DECIMAL(10,2),
    durasi_jam INT,
    fasilitas TEXT
);


CREATE TABLE studio (
    id_studio INT PRIMARY KEY AUTO_INCREMENT,
    nama_studio VARCHAR(100) NOT NULL,
    kapasitas INT,
    status_studio ENUM('Tersedia', 'Dipesan', 'Dipakai', 'Maintenance')
);


CREATE TABLE transaksi (
    id_transaksi INT PRIMARY KEY AUTO_INCREMENT,
    id_pelanggan INT,
    id_pegawai INT,
    id_studio INT,
    tanggal_pesan DATE,
    tanggal_foto DATE,
    jam_mulai TIME NOT NULL,
    jam_selesai TIME NOT NULL,
    sisa_tagihan DECIMAL(10,2),
    status ENUM('Lunas', 'DP', 'Dibatalkan'),

    FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan),
    FOREIGN KEY (id_pegawai) REFERENCES pegawai(id_pegawai),
    FOREIGN KEY (id_studio) REFERENCES studio(id_studio)
);


CREATE TABLE detail_transaksi (
    id_detail INT PRIMARY KEY AUTO_INCREMENT,
    id_transaksi INT,
    id_paket INT,
    id_studio INT,
    jumlah INT,
    total_harga DECIMAL(10,2),

    FOREIGN KEY (id_transaksi) REFERENCES transaksi(id_transaksi),
    FOREIGN KEY (id_paket) REFERENCES paket_foto(id_paket),
    FOREIGN KEY (id_studio) REFERENCES studio(id_studio)
);


CREATE TABLE pembayaran (
    id_pembayaran INT PRIMARY KEY AUTO_INCREMENT,
    id_transaksi INT,
    tanggal_bayar DATE,
    jumlah_bayar DECIMAL(10,2),
    metode_bayar ENUM('Cash', 'Transfer', 'QRIS'),

    FOREIGN KEY (id_transaksi)
    REFERENCES transaksi(id_transaksi)
    ON DELETE CASCADE
);

CREATE TABLE pemesanan (
    id_pemesanan INT PRIMARY KEY AUTO_INCREMENT,
    id_pelanggan INT,
    id_studio INT,
    tanggal_pemesanan DATE,
    tanggal_foto DATE,
    jam_foto TIME,
    jenis_booking ENUM('Online', 'Offline'),
    status_booking ENUM('Dipesan', 'Selesai', 'Dibatalkan'),

    FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan),
    FOREIGN KEY (id_studio) REFERENCES studio(id_studio)
);

CREATE TABLE hasil_foto (
    id_hasil INT PRIMARY KEY AUTO_INCREMENT,
    id_transaksi INT,
    nama_file VARCHAR(150),
    tanggal_upload DATE,
    status_edit ENUM('belum diedit', 'sedang diedit', 'selesai'),
    foreign key (id_transaksi) references transaksi(id_transaksi)
);


INSERT INTO pelanggan (nama, no_hp, alamat) VALUES
('anjas', '081234567890', 'Bandung'),
('miftah', '081234567891', 'Jakarta'),
('ryan', '081234567892', 'Bekasi'),
('samsol', '081234567893', 'Bogor'),
('eka', '081234567894', 'Depok'),
('rudi', '081234567895', 'Bandung'),
('puan', '081234567896', 'Cimahi'),
('dana', '081234567897', 'Garut'),
('hj torik', '081234567898', 'Tasikmalaya'),
('jack', '081234567899', 'Subang'),
('linda', '081234567800', 'Surabaya'),
('ica', '081234567801', 'Malang'),
('putri', '081234567802', 'Semarang'),
('mika', '081234567803', 'Yogyakarta'),
('joko', '081234567804', 'Solo');


INSERT INTO pegawai (nama, jabatan, no_hp) VALUES
('ideal', 'Fotografer', '082111111111'),
('dimas', 'Fotografer', '082111111112'),
('alex', 'Admin', '082111111113'),
('putra', 'Admin', '082111111114'),
('sisil', 'Fotografer', '082111111115'),
('ufa', 'Fotografer', '082111111116'),
('sahrol', 'Admin', '082111111117'),
('radit', 'Fotografer', '082111111118'),
('didik', 'Admin', '082111111119'),
('wildan', 'Fotografer', '082111111120'),
('mamak', 'Fotografer', '082111111121'),
('roy', 'Admin', '082111111122'),
('nika', 'Fotografer', '082111111123'),
('el', 'Admin', '082111111124'),
('al', 'Fotografer', '082111111125');


INSERT INTO paket_foto (nama_paket, harga, durasi_jam, fasilitas) VALUES
('Paket Wisuda', 300000, 2, 'Lighting dan 10 foto cetak'),
('Paket Prewedding', 1500000, 5, 'Album dan edit foto'),
('Paket Keluarga', 500000, 2, '15 foto'),
('Paket Couple', 400000, 2, '10 foto edit'),
('Paket Birthday', 600000, 3, 'Dekorasi sederhana'),
('Paket Akad', 1200000, 4, 'Video dan foto'),
('Paket Lamaran', 900000, 3, '20 foto edit'),
('Paket Bayi', 350000, 2, '8 foto'),
('Paket Group', 700000, 3, '25 foto'),
('Paket Formal', 250000, 1, '5 foto cetak'),
('Paket Outdoor', 1000000, 5, 'Outdoor dan drone'),
('Paket Graduation', 450000, 2, 'Lighting studio'),
('Paket Engagement', 850000, 4, 'Dekorasi dan edit'),
('Paket Fashion', 950000, 3, 'Background premium'),
('Paket Anniversary', 650000, 2, 'Video pendek');


INSERT INTO studio (nama_studio, kapasitas, status_studio) VALUES
('Studio A', 5, 'Tersedia'),
('Studio B', 10, 'Dipesan'),
('Studio C', 7, 'Dipakai'),
('Studio D', 12, 'Maintenance'),
('Studio E', 6, 'Tersedia'),
('Studio F', 8, 'Dipakai'),
('Studio G', 15, 'Tersedia'),
('Studio H', 10, 'Dipesan'),
('Studio I', 5, 'Tersedia'),
('Studio J', 20, 'Dipakai'),
('Studio K', 9, 'Tersedia'),
('Studio L', 11, 'Maintenance'),
('Studio M', 6, 'Dipakai'),
('Studio N', 14, 'Tersedia'),
('Studio O', 18, 'Dipesan');


INSERT INTO transaksi
(id_pelanggan, id_pegawai, id_studio, tanggal_pesan, tanggal_foto, jam_foto, sisa_tagihan, status) VALUES
(1, 1, 1, '2025-05-01', '2025-05-05', '10:00:00', 0, 'Lunas'),
(2, 2, 2, '2025-05-02', '2025-05-06', '11:00:00', 1000000, 'DP'),
(3, 3, 3, '2025-05-03', '2025-05-07', '12:00:00', 0, 'Lunas'),
(4, 4, 4, '2025-05-04', '2025-05-08', '13:00:00', 200000, 'DP'),
(5, 5, 5, '2025-05-05', '2025-05-09', '14:00:00', 0, 'Lunas'),
(6, 6, 6, '2025-05-06', '2025-05-10', '15:00:00', 600000, 'DP'),
(7, 7, 7, '2025-05-07', '2025-05-11', '16:00:00', 0, 'Lunas'),
(8, 8, 8, '2025-05-08', '2025-05-12', '17:00:00', 200000, 'DP'),
(9, 9, 9, '2025-05-09', '2025-05-13', '18:00:00', 0, 'Lunas'),
(10, 10, 10, '2025-05-10', '2025-05-14', '19:00:00', 150000, 'DP'),
(11, 11, 11, '2025-05-11', '2025-05-15', '09:00:00', 0, 'Lunas'),
(12, 12, 12, '2025-05-12', '2025-05-16', '10:00:00', 300000, 'DP'),
(13, 13, 13, '2025-05-13', '2025-05-17', '11:00:00', 0, 'Lunas'),
(14, 14, 14, '2025-05-14', '2025-05-18', '12:00:00', 250000, 'DP'),
(15, 15, 15, '2025-05-15', '2025-05-19', '13:00:00', 0, 'Lunas');


INSERT INTO detail_transaksi
(id_transaksi, id_paket, id_studio, jumlah, total_harga) VALUES
(1, 1, 1, 1, 300000),
(2, 2, 2, 1, 1500000),
(3, 3, 3, 1, 500000),
(4, 4, 4, 1, 400000),
(5, 5, 5, 1, 600000),
(6, 6, 6, 1, 1200000),
(7, 7, 7, 1, 900000),
(8, 8, 8, 1, 350000),
(9, 9, 9, 1, 700000),
(10, 10, 10, 1, 250000),
(11, 11, 11, 1, 1000000),
(12, 12, 12, 1, 450000),
(13, 13, 13, 1, 850000),
(14, 14, 14, 1, 950000),
(15, 15, 15, 1, 650000);


INSERT INTO pembayaran
(id_transaksi, tanggal_bayar, jumlah_bayar, metode_bayar) VALUES
(1, '2025-05-01', 300000, 'Transfer'),
(2, '2025-05-02', 500000, 'Cash'),
(3, '2025-05-03', 500000, 'Transfer'),
(4, '2025-05-04', 200000, 'QRIS'),
(5, '2025-05-05', 600000, 'Transfer'),
(6, '2025-05-06', 600000, 'Cash'),
(7, '2025-05-07', 900000, 'Transfer'),
(8, '2025-05-08', 150000, 'QRIS'),
(9, '2025-05-09', 700000, 'Cash'),
(10, '2025-05-10', 100000, 'Transfer'),
(11, '2025-05-11', 1000000, 'QRIS'),
(12, '2025-05-12', 150000, 'Cash'),
(13, '2025-05-13', 850000, 'Transfer'),
(14, '2025-05-14', 300000, 'QRIS'),
(15, '2025-05-15', 650000, 'Cash');


INSERT INTO pemesanan
(id_pelanggan, id_studio, tanggal_pemesanan, tanggal_foto, jam_foto, jenis_booking, status_booking) VALUES
(1, 1, '2025-05-01', '2025-05-05', '10:00:00', 'Online', 'Dipesan'),
(2, 2, '2025-05-02', '2025-05-06', '11:00:00', 'Offline', 'Selesai'),
(3, 3, '2025-05-03', '2025-05-07', '12:00:00', 'Online', 'Dipesan'),
(4, 4, '2025-05-04', '2025-05-08', '13:00:00', 'Offline', 'Dibatalkan'),
(5, 5, '2025-05-05', '2025-05-09', '14:00:00', 'Online', 'Selesai'),
(6, 6, '2025-05-06', '2025-05-10', '15:00:00', 'Offline', 'Dipesan'),
(7, 7, '2025-05-07', '2025-05-11', '16:00:00', 'Online', 'Selesai'),
(8, 8, '2025-05-08', '2025-05-12', '17:00:00', 'Offline', 'Dipesan'),
(9, 9, '2025-05-09', '2025-05-13', '18:00:00', 'Online', 'Selesai'),
(10, 10, '2025-05-10', '2025-05-14', '19:00:00', 'Offline', 'Dipesan'),
(11, 11, '2025-05-11', '2025-05-15', '09:00:00', 'Online', 'Selesai'),
(12, 12, '2025-05-12', '2025-05-16', '10:00:00', 'Offline', 'Dipesan'),
(13, 13, '2025-05-13', '2025-05-17', '11:00:00', 'Online', 'Selesai'),
(14, 14, '2025-05-14', '2025-05-18', '12:00:00', 'Offline', 'Dibatalkan'),
(15, 15, '2025-05-15', '2025-05-19', '13:00:00', 'Online', 'Dipesan');

INSERT INTO hasil_foto
(id_transaksi, nama_file, tanggal_upload, status_edit) VALUES
(1, 'anjas_wisuda.jpg', '2025-05-06', 'Selesai'),
(2, 'miftah_prewedding.jpg', '2025-05-07', 'Proses'),
(3, 'ryan_keluarga.jpg', '2025-05-08', 'Selesai'),
(4, 'samsol_couple.jpg', '2025-05-09', 'Belum'),
(5, 'eka_birthday.jpg', '2025-05-10', 'Proses'),
(6, 'rudi_akad.jpg', '2025-05-11', 'Selesai'),
(7, 'puan_lamaran.jpg', '2025-05-12', 'Selesai'),
(8, 'dana_bayi.jpg', '2025-05-13', 'Belum'),
(9, 'hj torik_group.jpg', '2025-05-14', 'Proses'),
(10, 'jack_formal.jpg', '2025-05-15', 'Selesai'),
(11, 'linda_outdoor.jpg', '2025-05-16', 'Proses'),
(12, 'ica_graduation.jpg', '2025-05-17', 'Selesai'),
(13, 'putri_engagement.jpg', '2025-05-18', 'Belum'),
(14, 'mika_fashion.jpg', '2025-05-19', 'Proses'),
(15, 'joko_anniversary.jpg', '2025-05-20', 'Selesai');