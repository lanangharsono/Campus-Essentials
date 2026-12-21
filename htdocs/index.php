
<?php

// ==========================================
// DATABASE CONNECTION
// ==========================================

require_once 'config/database.php';


// ==========================================
// GET CATEGORIES FROM DATABASE
// ==========================================

$categoryQuery = $pdo->query("
    SELECT id, name, slug
    FROM categories
    ORDER BY id ASC
");

$categories = $categoryQuery->fetchAll();


// ==========================================
// GET EDITOR'S PICKS FROM DATABASE
// ==========================================

$productQuery = $pdo->query("
    SELECT
        p.id,
        p.name,
        p.price,
        p.max_price,
        p.rating,
        p.review_count,
        p.image,
        c.name AS category
    FROM products p
    INNER JOIN categories c
        ON p.category_id = c.id
    WHERE p.status = 'active'
    ORDER BY p.id ASC
    LIMIT 4
");

$products = $productQuery->fetchAll();

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Campus Essentials | Smart Academic Shopping Guide</title>
<meta name="google-site-verification" content="bc34mvKzX_I1TRG77-UbTyQPc1iSN-qdNIW39GOsmZA" />
<link rel="icon" type="image/png" sizes="32x32" href="assets/images/logo/favicon-32.png">
<link rel="icon" type="image/png" sizes="192x192" href="assets/images/logo/favicon-192.png">
<link rel="apple-touch-icon" href="assets/images/logo/favicon-180.png">

<link rel="stylesheet" href="assets/css/style.css">

</head>

<body>


<!-- NAVBAR -->

<header class="navbar">

    <div class="container nav-content">


<a href="index.php" class="logo">
<img src="assets/images/logo/campus-logo.png"
     alt="Campus Essentials"
     class="site-logo"
     height="60">
</a>


        <nav>
            <a href="index.php" class="active">Home</a>
            <a href="products.php">Products</a>
            <a href="guides.php">Shopping Guide</a>
            <a href="about.php">About</a>
        </nav>

    </div>

</header>


<!-- HERO SECTION -->

<section class="hero">

    <div class="container hero-content">


        <div class="hero-text">

            <p class="eyebrow">
                SMART ACADEMIC SHOPPING GUIDE
            </p>

            <h1>
                Everything You Need
                for Your Academic Journey.
            </h1>

            <p class="hero-description">

                Discover carefully curated academic essentials
                to support your study activities and university life.

            </p>

            <a href="products.php" class="btn-primary">
                Explore Products
            </a>

        </div>


        <div class="hero-image">

           <img src="assets/images/hero/campus-hero.jpeg" alt="Campus Essentials">

        </div>


    </div>

</section>


<!-- CATEGORIES -->

<section class="section">

    <div class="container">


        <div class="section-heading">

            <p class="eyebrow">
                BROWSE BY CATEGORY
            </p>

            <h2>Explore Categories</h2>

            <p>
                Find academic essentials based on your needs.
            </p>

        </div>


        <div class="category-grid">

            <?php foreach ($categories as $category): ?>

                <a
                    href="products.php?category=<?= urlencode($category['name']) ?>"
                    class="category-card"
                >

                    <div class="category-icon">
                        ✦
                    </div>

                    <h3>
                        <?= htmlspecialchars($category['name']) ?>
                    </h3>

                </a>

            <?php endforeach; ?>

        </div>


    </div>

</section>


<!-- EDITOR'S PICKS -->

<section class="section product-section">

    <div class="container">


        <div class="section-heading">

            <p class="eyebrow">
                OUR SELECTION
            </p>

            <h2>Editor's Picks</h2>

            <p>
                Explore selected products for your academic needs.
            </p>

        </div>


        <?php if (count($products) > 0): ?>

            <div class="product-grid">

                <?php foreach ($products as $product): ?>

                    <div class="product-card">


                        <!-- PRODUCT IMAGE -->

                        <img
                            src="<?= htmlspecialchars($product['image'] ?? '') ?>"
                            alt="<?= htmlspecialchars($product['name']) ?>"
                        >


                        <div class="product-info">


                            <!-- PRODUCT CATEGORY -->

                            <p class="product-category">

                                <?= htmlspecialchars($product['category']) ?>

                            </p>


                            <!-- PRODUCT NAME -->

                            <h3>

                                <?= htmlspecialchars($product['name']) ?>

                            </h3>


                            <!-- PRODUCT PRICE -->

                            <p class="product-price">
                                <?php if (
                                    $product['max_price'] !== null &&
                                    $product['max_price'] > $product['price']
                                ): ?>
                                    Rp <?= number_format($product['price'], 0, ',', '.') ?>
                                    - Rp <?= number_format($product['max_price'], 0, ',', '.') ?>
                                <?php else: ?>
                                    Rp <?= number_format($product['price'], 0, ',', '.') ?>
                                <?php endif; ?>
                            </p>


                            <!-- PRODUCT RATING -->

                            <?php if ($product['rating'] !== null): ?>

                                <p class="product-rating">

                                    ★ <?= htmlspecialchars((string) $product['rating']) ?>

                                    <span>
                                        (<?= (int) $product['review_count'] ?>)
                                    </span>

                                </p>

                            <?php endif; ?>


                            <!-- PRODUCT DETAIL BUTTON -->

                            <a
                                href="product-detail.php?id=<?= (int) $product['id'] ?>"
                                class="btn-secondary"
                            >

                                View Details

                            </a>


                        </div>

                    </div>

                <?php endforeach; ?>

            </div>

        <?php else: ?>

            <div class="empty-state">

                <h3>No Products Available</h3>

                <p>
                    Products will appear here when they are available.
                </p>

            </div>

        <?php endif; ?>


    </div>

</section>


<!-- WHY CAMPUS ESSENTIALS -->

<section class="section">

    <div class="container">


        <div class="section-heading">

            <p class="eyebrow">
                WHY CHOOSE US
            </p>

            <h2>Why Campus Essentials?</h2>

        </div>


        <div class="feature-grid">


            <div class="feature-card">

                <h3>Curated Selection</h3>

                <p>
                    Products are selected based on their relevance
                    to students' academic needs.
                </p>

            </div>


            <div class="feature-card">

                <h3>Clear Information</h3>

                <p>
                    Find useful product information to help
                    you evaluate your options.
                </p>

            </div>


            <div class="feature-card">

                <h3>Student-Friendly Choices</h3>

                <p>
                    Discover various academic essentials
                    for everyday university activities.
                </p>

            </div>


        </div>

    </div>

</section>


<!-- FOOTER -->

<footer class="footer">

    <div class="container footer-content">


        <div>

            <h2>CAMPUS ESSENTIALS</h2>

            <p>Smart Academic Shopping Guide</p>

        </div>


        <div>

            <p>
                Campus Essentials is an affiliate-based
                product recommendation platform.
            </p>

            <p>
                Some links may generate commissions
                at no additional cost to buyers.
            </p>

        </div>


        <p class="copyright">

            &copy; <?= date('Y') ?> Campus Essentials.
            All rights reserved.

        </p>


    </div>

</footer>


</body>

</html>
