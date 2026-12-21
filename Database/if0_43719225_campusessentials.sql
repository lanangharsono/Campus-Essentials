-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: sql213.infinityfree.com
-- Generation Time: Dec 21, 2026 at 12:30 PM
-- Server version: 11.8.10-MariaDB
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_43719225_campusessentials`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `affiliate_clicks`
--

CREATE TABLE `affiliate_clicks` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `clicked_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `icon`, `created_at`) VALUES
(1, 'Stationery & Writing Tools', 'stationery-writing-tools', 'Peralatan tulis dan kebutuhan alat tulis akademik.', 'pencil', '2026-12-16 17:53:14'),
(2, 'Academic Equipment', 'academic-equipment', 'Peralatan pendukung kegiatan akademik mahasiswa.', 'calculator', '2026-12-16 17:53:14'),
(3, 'Laptop & Digital Accessories', 'laptop-digital-accessories', 'Aksesori laptop dan perangkat digital untuk belajar.', 'laptop', '2026-12-16 17:53:14'),
(4, 'Books & Learning Materials', 'books-learning-materials', 'Buku dan bahan pembelajaran untuk menunjang perkuliahan.', 'book', '2026-12-16 17:53:14'),
(5, 'Document & Organization', 'document-organization', 'Perlengkapan penyimpanan dan pengorganisasian dokumen.', 'folder', '2026-12-16 17:53:14'),
(6, 'Study Space & Productivity', 'study-space-productivity', 'Perlengkapan ruang belajar dan peningkatan produktivitas.', 'desk', '2026-12-16 17:53:14');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `specifications` text DEFAULT NULL,
  `price` decimal(12,2) DEFAULT NULL,
  `max_price` decimal(12,2) DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT NULL,
  `review_count` int(11) DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `affiliate_url` text NOT NULL,
  `seller_name` varchar(150) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `last_checked_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `brand`, `slug`, `description`, `specifications`, `price`, `max_price`, `rating`, `review_count`, `image`, `affiliate_url`, `seller_name`, `status`, `last_checked_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Aimilo Gel Pen 1 Kotak Isi 12PCS Pulpen Gel 3 Warna 0.5mm\r\n', 'Aimilo\r\n', 'aimilo-pulpen-gel-12pcs', 'Aimilo Pulpen Gel Isi 12 Pcs(Hitam/Biru/Merah)\r\n', 'Merek：Aimilo\r\nUkuran：Panjang 145mm\r\nTip : 0.5 mm ( Ujung jarum )\r\nWarna Tinta ( Ink ) : Hitam, Biru, Merah\r\nWarna badan pena：Transparan\r\nUkuran Box：15.2 cm x  6.2 cm x  2 cm\r\nHarga 1 Pack isi 12 Pcs\r\n', 12900.00, NULL, 4.90, 5500, 'assets/images/products/aimilo-pulpen-gel-12pcs.jpg\r\n', 'https://s.shopee.co.id/907avGBq4v', 'Aimilo Authorized Store Tangerang\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 06:27:53'),
(2, 1, 'Deli Metal Mechanical Pencil / Pensil Mekanik Besi 0.5mm Nyaman Digenggam S003\r\n03 0.5mm', 'Deli', 'deli-metal-mechanical-pencil-s003', 'Deli Metal Mechanical Pencil / Pensil Mekanik Besi 0.5mm Nyaman Digenggam S003\r\n', 'isi 1 pcs ( satu ) pensil mekanik \r\nTerdapat 4 variasi warna berbeda, akan dikirimkan secara random tidak dapat request melalui chat ataupun catatan.\r\nCocok untuk lead 0.5mm\r\nModel retracable atau cetek\r\nTerbuat dari bahan alumunium\r\nTerdapat alumunium klip multifungsi untuk membantu penyimpanan pensil\r\nCocok untuk kegiatan sekolah ataupun sehari-hari\r\nBerkualitas sangat baik', 15900.00, NULL, 4.90, 10700, 'assets/images/products/deli-metal-mechanical-pencil-s003.jpg\r\n', 'https://s.shopee.co.id/W92nrmRSS', 'Deli Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-19 12:03:29'),
(3, 1, 'Deli I-Select Eraser Penghapus Putih Hapusan Bebas Debu Tidak Beracun 1pcs EH323\r\n', 'Deli', 'deli-eraser-eh323', 'Deli I-Select Eraser Penghapus Putih Hapusan 1 pcs Bebas Debu Tidak Beracun EH323\r\n', 'Ukuran: 33*17*10mm\r\nBebas PVC (Tidak beracun)\r\nMenghapus dengan bersih\r\nMinim debu sisa hapusan\r\nCocok untuk pelajar dan pekerja kantor', 1000.00, NULL, 4.90, 3200, 'assets/images/products/deli-eraser-eh323.jpg\r\n', 'https://s.shopee.co.id/6q36LmdOYS', 'Deli Official Shop\r\n\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 08:29:11'),
(4, 1, 'Deli Correction Tape / Pita Koreksi 12 Meter Tidak Mudah Putus EH360\r\n', 'Deli', 'deli-correction-tape-eh360', 'Deli Correction Tape / Pita Koreksi 12 Meter Tidak Mudah Putus EH360\r\n', 'Terdapat warna hitam dan biru, akan dikirimkan secara random tidak dapat request melalui chat atau catatan\r\nPanjang pita koreksi 12 meter\r\nTidak berisik pada saat dipakai\r\nPita tidak mudah putus\r\nMenempel dengan sempurna\r\nTidak macet dan sangat halus\r\nBerkualitas sangat baik\"\r\n', 10784.00, NULL, 4.89, 11000, 'assets/images/products/deli-correction-tape-eh360.jpg\r\n', 'https://s.shopee.co.id/50bSAlODcl', 'Deli Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 08:30:46'),
(5, 1, 'Deli I-Select 4pcs Set Highlighter / Penanda Serbaguna UU601\r\n', 'Deli', 'deli-highlighter-uu601', 'Deli I-Select 4pcs Set Highlighter / Penanda Serbaguna UU601\r\n', 'Ukuran Ujung Highlighter: 1-4mm\r\n4 Warna Tinta Kuning / Hijau / Oren / Pink\r\nHarga per pack, Isi 4 Highlighter\r\n', 11846.00, NULL, 4.90, 413, 'assets/images/products/deli-highlighter-uu601.jpg\r\n', 'https://s.shopee.co.id/5AusNMpNFs', 'Deli Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 08:32:26'),
(6, 1, 'Deli Sticky Notes / Memo Tempel / Kertas Penanda 100 Lembar Colorful 715X\r\n', 'Deli', 'deli-sticky-notes-715x', 'Deli Sticky Notes / Memo Tempel / Kertas Penanda 100 Lembar Colorful 715X\r\n', 'Produk random tidak bisa request/note/chat\r\nIsi per pack ( 1  pcs ) berisi 100 lembar\r\nTerdapat 2 variasi ukuran yang berbeda (5.1 x 7,6 cm dan 7.6 x 7.6 cm)\r\nKertas yang tebal\r\nKertas dilapisi dengan minyak silikon double, tidak mudah sobek\r\nMenempel di permukaan dengan sempurna\r\nBerkualitas sangat baik\r\nCocok untuk keperluan sekolah, kantor, ataupun sehari-hari\"\r\n', 7900.00, 9900.00, 4.90, 5100, 'assets/images/products/deli-sticky-notes-715x.jpg\r\n', 'https://s.shopee.co.id/3LTECEUZQY', 'Deli Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 08:42:39'),
(7, 1, 'Deli Penggaris Kualitas tinggi tranparant pengukuran akurat 20/30/40/50/60cm E6220\r\n', 'Deli', 'deli-penggaris-e6220', 'Deli E6220 Penggaris Kualitas tinggi 20/30/40/50/60cm\r\n', 'Material PS berkualitas tinggi dengan daya tahan ekstra\r\nLulus uji Ultra Transparent untuk pengukuran yang akurat\r\nBusur yang terpasang rapih dalam segitiga\r\nDimensi product : 21x3x1 cm\r\nBerat product : 12 gram\r\n', 7940.00, 41000.00, 4.90, 12700, 'assets/images/products/deli-penggaris-e6220.jpg\r\n', 'https://s.shopee.co.id/4VfBa1hsrF', 'Deli Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-19 12:00:21'),
(8, 1, 'TRG Mesh Zipper Pencil Case PC-283 - Tempat Kotak Pensil Alat Tulis Jaring TRG\r\n', 'TRG', 'trg-mesh-zipper-pencil-case', 'Tempat Kotak Pensil Alat Tulis Jaring TRG\r\n', 'Ukuran: 21 cm (P) x 5.7 cm (L) x 5.7 cm (T)\r\nBahan: Mesh\r\n', 19050.00, NULL, 4.90, 3200, 'assets/images/products/trg-mesh-zipper-pencil-case.jpg\r\n', 'https://s.shopee.co.id/gST1G3I4I', 'TRG Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 09:05:51'),
(9, 1, 'JOYKO Whiteboard Marker Spidol Papan Tulis Dapat Dihapus WM-77\r\n', 'JOYKO', 'joyko-whiteboard-marker-wm77', 'JOYKO Whiteboard Marker Spidol Papan Tulis Dapat Dihapus WM-77\r\n', 'Product Size ( Ukuran Produk ) : Panjang 13.5 cm x Diameter 1.2 cm\r\nInk Colors ( Warna Tinta ) : Black ( Black ), Blue ( Biru ), Red ( Red )\r\nRound Tip ( Ujung Bulat )\r\nBisa Dihapus Dengan Bersih\r\nCap Tightly When Not In Use ( Tutup Rapat Jika Tidak Digunakan )\r\nNot suitable for children under 3 years ( Tidak cocok untuk anak dibawah usia 3 tahun )\r\nSuitable for Office, School and Home ( Cocok Untuk Kantor, Sekolah dan Rumah )\r\nHarga 1 Pcs\r\n', 3400.00, NULL, 5.00, 1500, 'assets/images/products/joyko-whiteboard-marker-wm77.jpg\r\n', 'https://s.shopee.co.id/7AfwlKRpJz', 'JOYKO Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 09:11:27'),
(10, 2, 'Deli Kalkulator Scientific Fungsi 252 Auto Power Off Garansi 3 Tahun Hitam ED82ES\r\n', 'Deli', 'deli-scientific-calculator-ed82es', 'Deli ED82ES Kalkulator Scientific Fungsi 252 Auto Power Off Garansi 3 Tahun \r\n', 'Display extra besar\r\nTampilan layar LCD yang berkualitas tinggi\r\n252 Fungsi\r\nGaransi 3 Tahun\r\nBersertifikat CE\r\nAuto Power off\r\n', 270900.00, NULL, 4.90, 248, 'assets/images/products/deli-scientific-calculator-ed82es.jpg\r\n', 'https://s.shopee.co.id/1BOjc1rp5Q', 'Deli Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 09:19:24'),
(11, 2, 'Cartexblanche Good In All Things Lanyard Card Holder Unisex Name Tag Premium Pria & Wanita\r\n', 'Cartexblanche', 'cartexblanche-lanyard-card-holder', 'Lanyard atau Name Tag dengan desain Exclusive dari Cartexblanche. Bisa untuk menyimpan kartu ID atau kartu lainnya, dengan 2 slot kartu di 1 sisi dan 1 slot kartudengan mica transparant di sisi lainnya. Cocok untuk digunakan Personal , Korporat atau sebagai hadiah\r\n', 'Menggunakan bahan Sintetic Leather\r\nUkuran 7 x 11,5 CM\r\nJahitan Rapih\r\nMotif desain terdapat pada 1 sisi\"\r\n', 42900.00, NULL, 4.90, 328, 'assets/images/products/cartexblanche-lanyard-card-holder.jpg\r\n', 'https://s.shopee.co.id/W92pvenpm', 'Cartex Blanche Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 09:20:51'),
(12, 4, 'Deli Buku Tulis Sekolah / Writing Book / Notebook A5 32 Lembar 1 Pack Isi 10 Buku / 2 Pack isi 20 Buku CD532ID\r\n', 'Deli', 'deli-buku-tulis-a5-cd532id', '(10 PCS / 20 PCS) Deli Writing Book / Notebook / Buku Tulis Sekolah A5 32 Lembar Paket 10 Buku / 20 Buku CD532ID \r\n', 'Harga per 10pcs (10 Buku) / 20pcs (20 Buku)\r\nUkuran  A5\r\nIsi 32 lembar\r\nPilihan Desain Gambar yang Banyak dan Menarik\r\nHalaman Buku Bergaris\r\nCocok Untuk Keperluan Sekolah Atau Kuliah\r\n\r\nCATATAN : WARNA RANDOM TIDAK BISA REQUEST/NOTE/CHAT', 30000.00, 73800.00, 4.90, 4600, 'assets/images/products/deli-buku-tulis-a5-cd532id.jpg\r\n', 'https://s.shopee.co.id/3qPUnKxLtO', 'Deli Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 09:22:37'),
(13, 5, 'Deli Binder / Loose-Leaf Notebook A4 A5 B5 Binder Notebook Strap Kunci HXX-3\r\n', 'Deli', 'deli-binder-a5-hxx3', 'Deli Binder A5 / Loose-Leaf Notebook A4 A5 B5 Binder Notebook Strap Kunci Gratis Pembatas HXX-3\r\n', 'Ukuran A4：21.0 x 29.7 cm\r\nUkuran A5：14.8 x 21.0 cm\r\nUkuran B5：17.6 cm x 25 cm\r\nCover PP tebal yang tahan air, debu dan baret\r\nCover mate yang estetik\r\nDilengkapi strap untuk memudahkan penyimpanan\r\nGRATIS pembatas binder di bagian dalam\r\nTIDAK TERMASUK kertas isi binder\r\nSudut binder yang tumpul sehingga tidak melukai kulit', 33900.00, NULL, 4.90, 10700, 'assets/images/products/deli-binder-a5-hxx3.jpg\r\n', 'https://s.shopee.co.id/8poAkGpBHY', 'Deli Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-19 16:18:59'),
(14, 5, 'FIVEVOO-Folder Map/ Tas Berkas Dokumen A4\r\n', 'FIVEVOO', 'fivevoo-tas-file-a4', 'Pembagian ruang multilayer yang ilmiah​​; Desain 13 kompartemen untuk menyimpan kertas ujian/dokumen secara teratur; ​​Material tebal dan tahan lama​​; Plastik PP berkualitas tinggi + jahitan penguat, tidak mudah rusak meski sering dibuka-tutup; Desain portabel yang ergonomis​​; Dilengkapi pegangan tangan dan slot label, memudahkan pengangkutan dan pencarian cepat\r\n', 'Warna:​​ Biru, Pink, Putih, Hijau, Astronot dan Pink Kelinci\r\n​​Ukuran:​​ 37 * 24.5 * 2CM\r\n​​Berat:​​ 0.159KG\r\n​​Material:​​ Plastik\r\n', 23378.00, 30200.00, 4.90, 11500, 'assets/images/products/fivevoo-tas-file-a4.jpg\r\n', 'https://s.shopee.co.id/4B2LBkRWhk', 'Fivevoo Official Store\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-19 16:16:26'),
(15, 5, 'Nusign Vertical Folding Clipboard/ Clipboard A4/ Clipboard with Cover NS180\r\n', 'Deli\r\n', 'nusign-vertical-folding-clipboard-ns180', 'Nusign Vertical Folding Clipboard/ Clipboard A4/ Clipboard with Cover NS180\r\n', 'Material : Foamed PP \r\nUkuran A4\r\nDapat dilipat hingga 360 derajat\r\nDapat digunakan sebagai tempat penyimpanan dokumen, papan ujian, papan untuk menulis dan lainnya\r\nKlip kuat\r\nDilengkapi dengan tali karet untuk menahan dokumen agar tetap rapi\r\nTersedia dalam 4 warna (Feiquan Green, Ink Sea Blue, Nirvana Red, Smoke Black)\r\n', 59900.00, NULL, 4.90, 203, 'assets/images/products/nusign-vertical-folding-clipboard-ns180.jpg\r\n', 'https://s.shopee.co.id/9AR19oDDPK', 'Deli Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-17 09:27:43'),
(16, 3, 'Lenovo V15 G5 IRL 8PID Intel Core i5-13420H\r\n', 'Lenovo\r\n', 'lenovo-v15-g5-irl-83gw008pid-luna-grey\r\n', 'Lenovo V15 G5 IRL 83GW008PID Luna Grey (Intel Core i5-13420H, Integrated Intel UHD Graphics, RAM 8GB, 512GB SSD, 15.6\"\" FHD IPS, Windows 11 Home + Microsoft Office Home 2024, Laptop 14\"\", Garansi Resmi Lenovo Indonesia 2 Tahun Carry-in)\r\nPacking & Asuransi Pengiriman: Harga termasuk asuransi pengiriman + bubble wrap; Otomatis packing kayu, kecuali pengiriman Instant.\r\n', 'Processor: Intel Core i5-13420H, 8C (4P + 4E) / 12T, P-core up to 4.6GHz, E-core up to 3.4GHz, 12MB Intel Smart Cache\r\nGraphics: Integrated Intel UHD Graphics, DirectX 12.1\r\nChipset: Intel SoC Platform\r\nMemory: 1x 8GB SO-DIMM DDR5-5200\r\nMemory Slots: Two DDR5 SO-DIMM slots, dual-channel capable\r\nMax Memory: Up to 32GB DDR5-5200 offering\r\nStorage: 512GB SSD M.2 2242 PCIe 4.0x4 NVMe\r\nStorage Slot: One M.2 2242 PCIe 4.0 x4 slot\r\nMax Storage Support: One drive, up to 1TB M.2 2242 SSD\r\nOptical: None\r\nCard Reader: None\r\nAudio ChipHigh Definition (HD) Audio, Senary SN6147 codec\r\nSpeakers: Stereo speakers, 1.5W x2\r\nMicrophone: 2x, Array\r\nCamera: HD 720p with Privacy Shutter\r\nBattery: 47Wh Rechargeable Li-ion Battery, supports Rapid Charge (charge up to 80% in 1hours)\r\nPower Adapter: 65W round tip (3-pin) AC adapter, 100-240V, 50-60Hz\r\nSpecial FEATURES Modern Standby \r\nMax Battery Life (jam): MobileMark 2018: 9.3 hours. Local video (1080p) playback@150nits: 11.4 hours\r\nDisplay: 15.6\" FHD (1920x1080) IPS 300nits Antiglare, 45% NTSC, Aspect Ratio 16:9, Contrast Ratio 800:1, Refresh Rate: 60Hz, Viewing Angle (L/R/U/D): 85° / 85° / 85° / 85°\r\nMonitor Support: Supports up to 3 independent displays (native display and 2 external monitors via HDMI and USB-C)\r\nHDMI supports up to 4096x2160@30Hz\r\nUSB-C supports up to 4096x2160@60Hz\r\nTouchscreen: None\r\nScreen-to-Body Ratio: 87%\r\nPen: Pen Not Supported\r\nKeyboard: Non-backlit, English\r\nTouchpad: Buttonless Mylar surface multi-touch touchpad, supports Precision TouchPad (PTP), 62 x 104 mm (2.44 x 4.09 inches)\r\nDimensions (WxDxH): 324.2 x 215.2 x 17.9 mm (12.76 x 8.47 x 0.70 inches)\r\nWeight: Starting at 1.37 kg (3.02 lbs)\r\nCase Color: Luna Grey\r\nCase Material: PC-ABS (Top), PC-ABS (Bottom)\r\nSurface Treatment: IMR (In-Mold Decoration by Roller)\r\nOperating System: Windows 11 Home Single Language, English (US) / English (UK)\r\nBundled Software: Office Home 2024\r\nSecurity Chip: Discrete TPM 2.0 Enabled\r\nPhysical Locks: Kensington Nano Security Slot, 2.5 x 6 mm\r\nFingerprint Reader: None\r\nOther SECURITY Camera privacy shutter \r\nGaransi Resmi Lenovo Indonesia 2 Tahun Courier/Carry-in\r\nGreen Certifications: ENERGY STAR 8.0; ErP Lot 6/26; RoHS compliant\r\nMil-Spec Test: MIL-STD-810H military test passed\r\nOther Certifications: TUV Rheinland Low Blue Light (SOFTWARE Solution)', 14334000.00, NULL, 5.00, 3, 'assets/images/products/lenovo-v15-g5-irl-83gw008pid-luna-grey.jpg\r\n\r\n', 'https://s.shopee.co.id/AKcziVqD7F\r\n', 'Lenovo Official\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-19 16:17:49'),
(17, 3, 'Lenovo 530 Wireless Mouse Original\r\n\r\n', 'Lenovo\r\n', 'lenovo-530-wireless-mouse\r\n', 'Perangkat plug-and-play ini menawarkan kemudahan penggunaan nirkabel berkat teknologi nirkabel 2,4 GHz melalui penerima nano USB. Nikmati kenyamanan sepanjang hari dan ergonomi maksimal berkat desain unik dan berlekuk serta lapisan soft-touch yang tahan lama. Lenovo 530 Wireless Mouse adalah pilihan mouse yang tepat.', 'Color: Graphite\r\nBattery Life : Up to 12 months (may vary based on usage)\r\nConnection Type : 2.4 GHz Wireless via Nano USB\r\nWeight : 65 g (2.29 oz)\r\nSpecial Design Features : Ambidextrous design\r\nMice Button : 3 (left click, right click, scroll click)\r\nButton Life : Left/right button - up to 8,000,000 clicks; Scroll click - up to 100,000 clicks\r\nDPI : 1200 DPI\r\nMouse Sensor : Optical sensor\r\nHardware Requirements : Supported PC with USB-A port\r\nWarranty Type : Customer Replaceable Unit (CRU)\r\nPower Requirement : 1 AA battery\r\nScrolling : Scroll wheel (up/down)\r\nBrand : Lenovo\r\nOS Requirements : Windows 10, Windows 8.1, Windows 8, Windows 7\r\nPacked Weight : 125 g (4.41 oz)\r\nPacked Dimensions: (L x D x H) 120 x 197 x 33 mm (4.72 x 7.76 x 1.30 in)\r\nHeight : 37 mm (1.46 in)\r\nLength : 63 mm (2.48 in)\r\nDepth : 106 mm (4.17 in)', 199000.00, NULL, 4.90, 100, 'assets/images/products/lenovo-530-wireless-mouse.jpg\r\n', 'https://s.shopee.co.id/1BOknliTZa', 'Lenovo Authorized Store Jakarta Barat\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-19 11:57:03'),
(18, 6, 'JOYKO Desk Set Pen Holder \r\n', 'JOYKO\r\n\r\n\r\n\r\n\r\n\r\n', 'joyko-desk-set-pen-holder-ds-16ptl\r\n', 'JOYKO Desk Set Pen Holder Tempat Alat Tulis Jaring Jala DS-16PTL\r\n', 'Product Size ( Ukuran Produk ) : Tinggi 10 cm x Diameter 8.3 cm\r\nColors ( Warna ) : Pastel Blue ( Biru Pastel ), Pastel Pink ( Merah Muda Pastel ), White ( Putih )\r\nMetal Wire Mesh ( Kawat dari Logam )\r\nDurable ( Tahan Lama )\r\nFor Home or Office ( Untuk di Rumah atau di Kantor )\r\nHarga 1 Pc\r\n', 14535.00, NULL, 5.00, 7, 'assets/images/products/joyko-desk-set-pen-holder-ds-16ptl.jpg\r\n', 'https://s.shopee.co.id/5qAaLg8pZ2\r\n', 'JOYKO Authorized Store Surabaya\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-19 16:10:14'),
(19, 6, 'SORU - Digital Clock Backlight Display\r\n', 'soru', 'digital-clock-backlight-display\r\n', 'SORU - Jam Meja Digital Smart LED Alarm Kalender Pengukur Suhu - Digital Clock Backlight Display \r\nJam meja digital LED multifungsi dengan fungsi jam, kalender, alarm, dan pengukur suhu ruangan.', '\"LED Display 4 digit\r\n5 tombol: MODE, ALARM, UP, DOWN, SNOOZE/LIGHT\r\nKalender tanggal\r\nAlarm & Snooze\r\nTemperatur (°C / °F)\r\nColok listrik = nyala 24 jam\r\nMode baterai = auto-off (hemat daya, layar mati dalam ±15 detik, waktu tetap tersimpan)\r\nMaterial: High Quality ABS\r\nWarna Frame: Hitam\r\nWarna Lampu: Putih\r\nUkuran: 16 cm x 2 cm x 6 cm\r\nDaya: 1 Watt\r\nCharger Adapter: 5V1A\r\nPower: Kabel USB / 3x baterai AAA\"\r\n', 101300.00, NULL, 4.90, 2800, 'assets/images/products/digital-clock-backlight-display.jpg\r\n', 'https://s.shopee.co.id/6L6uTMe8lw\r\n', 'SORU Official Store\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-19 16:13:18'),
(20, 4, 'Buku Metode Penelitian Kualitatif, Kuantitatif, & Penerapannya\r\n', 'ANAK HEBAT INDONESIA\r\n', 'anak-hebat-indonesia-buku-metode-penelitian\r\n', 'Buku ini mempertimbangkan langkah-langkah praktis bagi peneliti dari kalangan guru atau calon guru agar dapat lebih mudah dalam mengikuti rangkaian kegiatan penelitian. Keunggulan buku ini: teori-teori pendidikan dari buku babon maupun buku mutakhir berimbang, langkah-langkah penelitian dipaparkan secara sistematis, dan terdapat contoh-contoh penelitian praktis dari dunia pendidikan.\r\n', 'Judul : Metode Penelitian Kualitatif, Kuantitatif, & Penerapannya : Sebuah Panduan Untuk Guru, Para Tenaga Kependidikan, Dan Umum\r\nPenulis : Dr. Panji Pratama, S.S., M.Pd.\r\nISBN : 978-623-515-088-8\r\nPenerbit : Anak Hebat Indonesia', 48745.00, 0.00, 4.90, 216, 'assets/images/products/anak-hebat-indonesia-buku-metode-penelitian.jpg\r\n', 'https://s.shopee.co.id/6q3B8kW0OG\r\n', 'Anak Hebat Indonesia Official Shop\r\n', 'active', NULL, '2026-12-16 17:56:19', '2026-12-19 17:01:05');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `affiliate_clicks`
--
ALTER TABLE `affiliate_clicks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `affiliate_clicks`
--
ALTER TABLE `affiliate_clicks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `affiliate_clicks`
--
ALTER TABLE `affiliate_clicks`
  ADD CONSTRAINT `affiliate_clicks_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
