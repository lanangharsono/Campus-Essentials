
<?php

// DATABASE CONNECTION
require_once 'config/database.php';


// GET CATEGORIES FROM DATABASE
$categoryQuery = $pdo->query("
    SELECT name
    FROM categories
    ORDER BY name ASC
");

$categories = $categoryQuery->fetchAll(PDO::FETCH_COLUMN);


// SEARCH
$search = trim($_GET['search'] ?? '');


// CATEGORY FILTER
$selectedCategory = trim($_GET['category'] ?? '');


// SORT
$sort = $_GET['sort'] ?? 'default';


// SORTING OPTIONS
$sortOptions = [
    'default' => 'p.id ASC',
    'low' => 'p.price ASC',
    'high' => 'p.price DESC',
    'name' => 'p.name ASC'
];

$orderBy = $sortOptions[$sort] ?? $sortOptions['default'];


// BUILD QUERY
$sql = "
    SELECT
        p.id,
        p.name,
        p.price,
        p.max_price,
        p.rating,
        p.image,
        c.name AS category
    FROM products p
    INNER JOIN categories c
        ON p.category_id = c.id
    WHERE p.status = 'active'
";

$params = [];


// SEARCH FILTER
if ($search !== '') {
    $sql .= " AND p.name LIKE :search";
    $params['search'] = '%' . $search . '%';
}


// CATEGORY FILTER
if ($selectedCategory !== '') {
    $sql .= " AND c.name = :category";
    $params['category'] = $selectedCategory;
}


// SORT PRODUCTS
$sql .= " ORDER BY " . $orderBy;


// EXECUTE QUERY
$stmt = $pdo->prepare($sql);
$stmt->execute($params);

$filteredProducts = $stmt->fetchAll();

?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Products | Campus Essentials</title>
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


<!-- PAGE HEADER -->
<section class="catalog-header">
    <div class="container">
        <p class="eyebrow">FIND YOUR ACADEMIC ESSENTIALS</p>
        <h1>Product Catalog</h1>
        <p>
            Explore our curated selection of products
            for your academic journey.
        </p>
    </div>
</section>


<!-- PRODUCT CATALOG -->
<section class="section">
    <div class="container">

        <!-- FILTER -->
        <form method="GET" action="products.php" class="catalog-filter">

            <input
                type="text"
                name="search"
                placeholder="Search products..."
                value="<?= htmlspecialchars($search) ?>"
            >

            <select name="category">
                <option value="">All Categories</option>

                <?php foreach ($categories as $category): ?>
                    <option
                        value="<?= htmlspecialchars($category) ?>"
                        <?= $selectedCategory === $category ? 'selected' : '' ?>
                    >
                        <?= htmlspecialchars($category) ?>
                    </option>
                <?php endforeach; ?>

            </select>

            <select name="sort">
                <option value="default">Default</option>

                <option value="low" <?= $sort === 'low' ? 'selected' : '' ?>>
                    Price: Low to High
                </option>

                <option value="high" <?= $sort === 'high' ? 'selected' : '' ?>>
                    Price: High to Low
                </option>

                <option value="name" <?= $sort === 'name' ? 'selected' : '' ?>>
                    Name: A to Z
                </option>
            </select>

            <button type="submit" class="btn-primary">
                Apply
            </button>

        </form>


        <!-- PRODUCT COUNT -->
        <div class="catalog-info">
            <h2>All Products</h2>

            <p>
                <?= count($filteredProducts) ?> products found
            </p>
        </div>


        <!-- PRODUCT GRID -->
        <?php if (count($filteredProducts) > 0): ?>

            <div class="product-grid">

                <?php foreach ($filteredProducts as $product): ?>

                    <div class="product-card">

                        <img
                            src="<?= htmlspecialchars($product['image'] ?? '') ?>"
                            alt="<?= htmlspecialchars($product['name']) ?>"
                        >

                        <div class="product-info">

                            <p class="product-category">
                                <?= htmlspecialchars($product['category']) ?>
                            </p>

                            <h3>
                                <?= htmlspecialchars($product['name']) ?>
                            </h3>

                            <p class="product-price">
    <?php if (
        $product['max_price'] !== null &&
        $product['max_price'] > $product['price']
    ): ?>
        Rp <?= number_format((float) $product['price'], 0, ',', '.') ?>
        - Rp <?= number_format((float) $product['max_price'], 0, ',', '.') ?>
    <?php else: ?>
        Rp <?= number_format((float) $product['price'], 0, ',', '.') ?>
    <?php endif; ?>
</p>

                            <?php if ($product['rating'] !== null): ?>
                                <p class="product-rating">
                                    ★ <?= htmlspecialchars((string) $product['rating']) ?>
                                    
                                </p>
                            <?php endif; ?>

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
                <h3>No Products Found</h3>
                <p>Try another keyword or category.</p>

                <a href="products.php" class="btn-primary">
                    Reset Filters
                </a>
            </div>

        <?php endif; ?>

    </div>
</section>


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
