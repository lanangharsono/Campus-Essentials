
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panduan Belanja | Campus Essentials</title>
<link rel="icon" type="image/png" sizes="32x32" href="assets/images/logo/favicon-32.png">
<link rel="icon" type="image/png" sizes="192x192" href="assets/images/logo/favicon-192.png">
<link rel="apple-touch-icon" href="assets/images/logo/favicon-180.png">
    <link rel="stylesheet" href="assets/css/style.css?v=2">
</head>
<body>

<header class="navbar">
    <div class="container nav-content">
        <a href="index.php" class="logo">
<img src="assets/images/logo/campus-logo.png"
     alt="Campus Essentials"
     class="site-logo"
     height="60">
</a>


        <nav>
            <a href="index.php">Home</a>
            <a href="products.php">Products</a>
            <a href="guides.php" class="active">Shopping Guide</a>
            <a href="about.php">About</a>
        </nav>
    </div>
</header>

<section class="guide-hero">
    <div class="container">
        <p class="eyebrow">PANDUAN BELANJA CERDAS</p>
        <h1>Pilih Perlengkapan yang Tepat untuk Kebutuhan Akademikmu.</h1>
        <p>
            Temukan panduan praktis untuk membantu mahasiswa
            memilih perlengkapan kuliah sesuai kebutuhan dan anggaran.
        </p>
        <a href="products.php" class="btn-primary">Jelajahi Produk</a>
    </div>
</section>

<section class="section">
    <div class="container">
        <div class="section-heading">
            <p class="eyebrow">SEBELUM MEMBELI</p>
            <h2>Tips Belanja Cerdas</h2>
            <p>Perhatikan beberapa hal berikut sebelum memilih produk.</p>
        </div>

        <div class="guide-grid">

            <article class="guide-card">
                <div class="guide-number">01</div>
                <h3>Kenali Kebutuhanmu</h3>
                <p>
                    Tentukan perlengkapan yang benar-benar kamu
                    butuhkan untuk kegiatan kuliah, mengerjakan tugas,
                    mencatat, maupun belajar.
                </p>
            </article>

            <article class="guide-card">
                <div class="guide-number">02</div>
                <h3>Bandingkan Spesifikasi</h3>
                <p>
                    Perhatikan ukuran, bahan, fungsi, kompatibilitas,
                    serta spesifikasi lainnya sebelum memilih produk.
                </p>
            </article>

            <article class="guide-card">
                <div class="guide-number">03</div>
                <h3>Sesuaikan dengan Anggaran</h3>
                <p>
                    Tentukan batas pengeluaran dan bandingkan
                    beberapa alternatif produk sebelum membeli.
                </p>
            </article>

            <article class="guide-card">
                <div class="guide-number">04</div>
                <h3>Periksa Informasi Penjual</h3>
                <p>
                    Perhatikan informasi toko, deskripsi produk,
                    serta ulasan pembeli yang tersedia di marketplace.
                </p>
            </article>

            <article class="guide-card">
                <div class="guide-number">05</div>
                <h3>Perhatikan Detail Produk</h3>
                <p>
                    Pastikan produk yang dipilih sesuai dengan
                    deskripsi, gambar, dan spesifikasi yang dicantumkan.
                </p>
            </article>

            <article class="guide-card">
                <div class="guide-number">06</div>
                <h3>Periksa Kembali Sebelum Membeli</h3>
                <p>
                    Periksa kembali harga terbaru, ketersediaan produk,
                    informasi pengiriman, dan ketentuan marketplace.
                </p>
            </article>

        </div>
    </div>
</section>

<section class="guide-highlight">
    <div class="container">
        <div>
            <p class="eyebrow">REKOMENDASI KAMI</p>
            <h2>Pilih Produk yang Mendukung Aktivitas Belajarmu.</h2>
            <p>
                Produk yang paling sesuai tidak selalu merupakan
                produk dengan harga tertinggi. Utamakan kebutuhan,
                fungsi, dan anggaran yang tersedia.
            </p>
        </div>

        <a href="products.php" class="btn-primary">
            Lihat Katalog Produk
        </a>
    </div>
</section>

<footer class="footer">
    <div class="container footer-content">
        <div>
            <h2>CAMPUS ESSENTIALS</h2>
            <p>Panduan Belanja Cerdas untuk Kebutuhan Akademik</p>
        </div>

        <p>
            Beberapa tautan produk merupakan tautan afiliasi
            yang dapat menghasilkan komisi tanpa biaya tambahan
            bagi pembeli.
        </p>

        <p class="copyright">
            &copy; <?= date('Y') ?> Campus Essentials.
            Hak cipta dilindungi.
        </p>
    </div>
</footer>

<script>
const cards = document.querySelectorAll('.guide-card');
cards.forEach(function(card) {
    card.addEventListener('click', function() {
        cards.forEach(function(other) {
            if (other !== card) other.classList.remove('active');
        });
        card.classList.toggle('active');
    });
});
</script>

</body>
</html>
