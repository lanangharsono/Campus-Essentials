
<?php

// ==========================================
// DATABASE CONNECTION
// ==========================================

require_once 'config/database.php';


// ==========================================
// GET PRODUCT ID
// ==========================================

$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);


// ==========================================
// GET PRODUCT FROM DATABASE
// ==========================================

$product = null;

if ($id && $id > 0) {

    $sql = "
        SELECT
            p.id,
            p.name,
            p.brand,
            p.price,
            p.max_price,
            p.rating,
            p.review_count,
            p.image,
            p.description,
            p.specifications,
            p.affiliate_url,
            c.name AS category
        FROM products p
        INNER JOIN categories c
            ON p.category_id = c.id
        WHERE p.id = :id
        AND p.status = 'active'
        LIMIT 1
    ";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        'id' => $id
    ]);

    $product = $stmt->fetch();
}


// ==========================================
// PRODUCT NOT FOUND
// ==========================================

if (!$product) {
    http_response_code(404);
}


// ==========================================
// PRODUCT SPECIFICATIONS
// ==========================================

$specifications = [];

if ($product && !empty($product['specifications'])) {

    $specifications = preg_split(
        '/\r\n|\r|\n/',
        $product['specifications']
    );

    $specifications = array_filter(
        array_map('trim', $specifications)
    );

}

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>
        <?= $product
            ? htmlspecialchars($product['name'])
            : 'Product Not Found'
        ?>
        | Campus Essentials
    </title>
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
            <a href="index.php">Home</a>
            <a href="products.php" class="active">Products</a>
            <a href="guides.php">Shopping Guide</a>
            <a href="about.php">About</a>
        </nav>

    </div>

</header>


<?php if ($product): ?>


<!-- BREADCRUMB -->

<div class="container breadcrumb">

    <a href="index.php">Home</a>

    <span>/</span>

    <a href="products.php">Products</a>

    <span>/</span>

    <span>
        <?= htmlspecialchars($product['name']) ?>
    </span>

</div>


<!-- PRODUCT DETAIL -->

<section class="section">

    <div class="container detail-layout">


        <!-- PRODUCT IMAGE -->

        <div class="detail-image">

            <img
                src="<?= htmlspecialchars($product['image'] ?? '') ?>"
                alt="<?= htmlspecialchars($product['name']) ?>"
            >

        </div>


        <!-- PRODUCT INFORMATION -->

        <div class="detail-info">


            <!-- CATEGORY -->

            <p class="eyebrow">

                <?= htmlspecialchars($product['category']) ?>

            </p>


            <!-- PRODUCT NAME -->

            <h1>

                <?= htmlspecialchars($product['name']) ?>

            </h1>


            <!-- BRAND -->

            <p class="detail-brand">

                Brand:
                <?= htmlspecialchars($product['brand'] ?? 'Not specified') ?>

            </p>


            <!-- RATING -->

            <?php if ($product['rating'] !== null): ?>

                <div class="detail-rating">

                    ★ <?= htmlspecialchars((string) $product['rating']) ?>

                    <span>
                        (<?= number_format((int) $product['review_count']) ?> reviews)
                    </span>

                </div>

            <?php endif; ?>


            <!-- PRICE -->

<div class="detail-price">

    <?php if (
        $product['max_price'] !== null &&
        $product['max_price'] > $product['price']
    ): ?>

        Rp <?= number_format((float) $product['price'], 0, ',', '.') ?>
        - Rp <?= number_format((float) $product['max_price'], 0, ',', '.') ?>

    <?php else: ?>

        Rp <?= number_format((float) $product['price'], 0, ',', '.') ?>

    <?php endif; ?>

</div>


            <!-- DESCRIPTION -->

            <div class="detail-description">

                <h3>Product Description</h3>

                <p>

                    <?= htmlspecialchars(
                        $product['description'] ?? 'No description available.'
                    ) ?>

                </p>

            </div>


            <!-- SPECIFICATIONS -->

            <div class="detail-specifications">

                <h3>Specifications</h3>

                <?php if (!empty($specifications)): ?>

                    <ul>

                        <?php foreach ($specifications as $specification): ?>

                            <li>
                                <?= htmlspecialchars($specification) ?>
                            </li>

                        <?php endforeach; ?>

                    </ul>

                <?php else: ?>

                    <p>
                        Product specifications are not available yet.
                    </p>

                <?php endif; ?>

            </div>


            <!-- AFFILIATE BUTTON -->

            <a
                href="<?= htmlspecialchars($product['affiliate_url']) ?>"
                target="_blank"
                rel="noopener noreferrer sponsored"
                class="btn-primary affiliate-button"
            >

                Check Product on Shopee

            </a>


            <!-- AFFILIATE NOTE -->

            <p class="affiliate-note">

                You will be redirected to Shopee.

            </p>


        </div>

    </div>

</section>


<?php else: ?>


<!-- PRODUCT NOT FOUND -->

<section class="section">

    <div class="container empty-state">

        <h2>Product Not Found</h2>

        <p>
            The product you are looking for does not exist
            or is currently unavailable.
        </p>

        <a href="products.php" class="btn-primary">

            Back to Products

        </a>

    </div>

</section>


<?php endif; ?>


<!-- FOOTER -->

<footer class="footer">

    <div class="container footer-content">


        <div>

            <h2>CAMPUS ESSENTIALS</h2>

            <p>Smart Academic Shopping Guide</p>

        </div>


        <p>

            Some links may generate affiliate commissions
            at no additional cost to buyers.

        </p>


        <p class="copyright">

            &copy; <?= date('Y') ?> Campus Essentials.
            All rights reserved.

        </p>


    </div>

</footer>


</body>

</html>
