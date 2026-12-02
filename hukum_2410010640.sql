-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Waktu pembuatan: 02 Des 2026 pada 12.38
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hukum_2410010640`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `biaya_perkara`
--

CREATE TABLE `biaya_perkara` (
  `id_biaya_perkara` int(10) NOT NULL,
  `id_perkara` int(10) DEFAULT NULL,
  `uraian` varchar(250) DEFAULT NULL,
  `biaya` int(10) DEFAULT NULL,
  `tgl_biaya` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `hakim`
--

CREATE TABLE `hakim` (
  `id_hakim` int(10) NOT NULL,
  `nip` varchar(20) DEFAULT NULL,
  `nama` varchar(20) DEFAULT NULL,
  `tmp_lahir` varchar(20) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `alamat` varchar(200) DEFAULT NULL,
  `no_telpon` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `hakim`
--

INSERT INTO `hakim` (`id_hakim`, `nip`, `nama`, `tmp_lahir`, `tgl_lahir`, `alamat`, `no_telpon`) VALUES
(1, '198001012005011001', 'Ahmad Fauzi', 'Jantho', '1980-01-01', 'Jl. Merdeka No. 1', '081234567801'),
(2, '198505052010012002', 'Siti Aminah', 'Banda Aceh', '1985-05-05', 'Jl. Sultan No. 2', '081234567802'),
(3, '198811112012011003', 'Test', 'Jantho', '1988-11-11', 'Jl. Test', '08123456789'),
(5, '199001012015011005', 'Tes Form', 'Jantho', '1990-01-01', 'Jl. Form No. 5', '081111111111'),
(6, '199001012015011005', 'Tes Form', 'Jantho', '1990-01-01', 'Jl. Form No. 5', '081111111111'),
(7, '199202022016011007', 'Tes Statement', 'Jantho', '1992-02-02', 'Jl. Statement No. 7', '08122222222'),
(8, '199202022016011007', 'Tes Statement', 'Jantho', '1992-02-02', 'Jl. Statement No. 7', '08122222222');

-- --------------------------------------------------------

--
-- Struktur dari tabel `hasil_keputusan`
--

CREATE TABLE `hasil_keputusan` (
  `id_hasil_keputusan` int(10) NOT NULL,
  `id_jadwal_sidang` int(10) DEFAULT NULL,
  `tanggal_keputusan` date DEFAULT NULL,
  `hasil_keputusan` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwal_sidang`
--

CREATE TABLE `jadwal_sidang` (
  `id_jadwal_sidang` int(10) NOT NULL,
  `id_perkara` int(10) DEFAULT NULL,
  `tanggal_sidang` date DEFAULT NULL,
  `jam_sidang` time DEFAULT NULL,
  `id_hakim` int(10) DEFAULT NULL,
  `id_panitra` int(10) DEFAULT NULL,
  `ruangan` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jenis_perkara`
--

CREATE TABLE `jenis_perkara` (
  `id_jns_perkara` int(10) NOT NULL,
  `jenis_perkara` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `jenis_perkara`
--

INSERT INTO `jenis_perkara` (`id_jns_perkara`, `jenis_perkara`) VALUES
(1, 'Cerai'),
(2, 'Warisan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `panitra`
--

CREATE TABLE `panitra` (
  `id_panitra` int(10) NOT NULL,
  `nip` varchar(20) DEFAULT NULL,
  `nama` varchar(25) DEFAULT NULL,
  `bagian` varchar(25) DEFAULT NULL,
  `tmpt_lahir` varchar(25) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `alamat` varchar(100) DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `panitra`
--

INSERT INTO `panitra` (`id_panitra`, `nip`, `nama`, `bagian`, `tmpt_lahir`, `tgl_lahir`, `alamat`, `no_hp`) VALUES
(1, '199002022015011001', 'Budi Santoso', 'Pendaftaran', 'Aceh Besar', '1990-02-02', 'Jl. Pendidikan No. 3', '081298765401'),
(2, '199203032016012002', 'Rina Marlina', 'Persidangan', 'Jantho', '1992-03-03', 'Jl. Pahlawan No. 4', '081298765402');

-- --------------------------------------------------------

--
-- Struktur dari tabel `perkara`
--

CREATE TABLE `perkara` (
  `id_perkara` int(10) NOT NULL,
  `id_jns_perkara` int(10) DEFAULT NULL,
  `nm_perkara` varchar(25) DEFAULT NULL,
  `nm_terdakwa` varchar(25) DEFAULT NULL,
  `tmpt_lahir` varchar(25) DEFAULT NULL,
  `tgl_pendaftaran` date DEFAULT NULL,
  `klarifikasi_perkara` varchar(100) DEFAULT NULL,
  `penuntut_hukum` varchar(25) DEFAULT NULL,
  `barang_bukti` varchar(25) DEFAULT NULL,
  `tkp` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `perkara`
--

INSERT INTO `perkara` (`id_perkara`, `id_jns_perkara`, `nm_perkara`, `nm_terdakwa`, `tmpt_lahir`, `tgl_pendaftaran`, `klarifikasi_perkara`, `penuntut_hukum`, `barang_bukti`, `tkp`) VALUES
(1, 1, 'Cerai Gugat 01', 'Andi', 'Jantho', '2026-10-01', 'Perceraian karena perselisihan', 'Jaksa A', 'Buku nikah', 'Jantho'),
(2, 2, 'Waris 02', 'Dewi', 'Banda Aceh', '2026-10-05', 'Pembagian harta waris', 'Jaksa B', 'Sertifikat tanah', 'Banda Aceh');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `biaya_perkara`
--
ALTER TABLE `biaya_perkara`
  ADD PRIMARY KEY (`id_biaya_perkara`),
  ADD KEY `id_perkara` (`id_perkara`);

--
-- Indeks untuk tabel `hakim`
--
ALTER TABLE `hakim`
  ADD PRIMARY KEY (`id_hakim`);

--
-- Indeks untuk tabel `hasil_keputusan`
--
ALTER TABLE `hasil_keputusan`
  ADD PRIMARY KEY (`id_hasil_keputusan`),
  ADD KEY `id_jadwal_sidang` (`id_jadwal_sidang`);

--
-- Indeks untuk tabel `jadwal_sidang`
--
ALTER TABLE `jadwal_sidang`
  ADD PRIMARY KEY (`id_jadwal_sidang`),
  ADD KEY `id_perkara` (`id_perkara`),
  ADD KEY `id_hakim` (`id_hakim`),
  ADD KEY `id_panitra` (`id_panitra`);

--
-- Indeks untuk tabel `jenis_perkara`
--
ALTER TABLE `jenis_perkara`
  ADD PRIMARY KEY (`id_jns_perkara`);

--
-- Indeks untuk tabel `panitra`
--
ALTER TABLE `panitra`
  ADD PRIMARY KEY (`id_panitra`);

--
-- Indeks untuk tabel `perkara`
--
ALTER TABLE `perkara`
  ADD PRIMARY KEY (`id_perkara`),
  ADD KEY `id_jns_perkara` (`id_jns_perkara`);

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `biaya_perkara`
--
ALTER TABLE `biaya_perkara`
  ADD CONSTRAINT `biaya_perkara_ibfk_1` FOREIGN KEY (`id_perkara`) REFERENCES `perkara` (`id_perkara`);

--
-- Ketidakleluasaan untuk tabel `hasil_keputusan`
--
ALTER TABLE `hasil_keputusan`
  ADD CONSTRAINT `hasil_keputusan_ibfk_1` FOREIGN KEY (`id_jadwal_sidang`) REFERENCES `jadwal_sidang` (`id_jadwal_sidang`);

--
-- Ketidakleluasaan untuk tabel `jadwal_sidang`
--
ALTER TABLE `jadwal_sidang`
  ADD CONSTRAINT `jadwal_sidang_ibfk_1` FOREIGN KEY (`id_perkara`) REFERENCES `perkara` (`id_perkara`),
  ADD CONSTRAINT `jadwal_sidang_ibfk_2` FOREIGN KEY (`id_hakim`) REFERENCES `hakim` (`id_hakim`),
  ADD CONSTRAINT `jadwal_sidang_ibfk_3` FOREIGN KEY (`id_panitra`) REFERENCES `panitra` (`id_panitra`);

--
-- Ketidakleluasaan untuk tabel `perkara`
--
ALTER TABLE `perkara`
  ADD CONSTRAINT `perkara_ibfk_1` FOREIGN KEY (`id_jns_perkara`) REFERENCES `jenis_perkara` (`id_jns_perkara`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
