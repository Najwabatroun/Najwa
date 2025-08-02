<?php
require_once 'includes/db_connection.php';

// You can now use $pdo for database operations
// Example: Count items in each category for display
try {
    $foodCount = $pdo->query("SELECT COUNT(*) FROM food")->fetchColumn();
    $beverageCount = $pdo->query("SELECT COUNT(*) FROM beverage")->fetchColumn();
    $alcoholCount = $pdo->query("SELECT COUNT(*) FROM alcohol")->fetchColumn();
    $tobaccoCount = $pdo->query("SELECT COUNT(*) FROM tobacco")->fetchColumn();
} catch (PDOException $e) {
    // Handle query errors
    error_log("Database query failed: " . $e->getMessage());
    $foodCount = $beverageCount = $alcoholCount = $tobaccoCount = "N/A";
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Najwa Restaurant</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <img src="images/najwa-logo.jpg" alt="Najwa Restaurant Logo" class="logo">
            <h1>Najwa Restaurant</h1>
            <p class="tagline">Authentic Lebanese Cuisine & Hospitality</p>
        </header>
        
        <div class="main-menu">
    <div class="menu-card">
        <img src="images/food.jpeg" alt="Food Menu">
        <div class="menu-content">
            <h2>Food Menu</h2>
            <a href="food.php" class="btn">View Food Menu</a>
        </div>
    </div>
    
    <div class="menu-card">
        <img src="images/baverage.webp" alt="Beverage Menu">
        <div class="menu-content">
            <h2>Beverages</h2>
            <a href="beverage.php" class="btn">View Beverages</a>
        </div>
    </div>
    
    <div class="menu-card">
        <img src="images/drink.webp" alt="Beverage Menu">
        <div class="menu-content">
            <h2>Alcohol</h2>
            <a href="alcohol.php" class="btn">View Alcohol Menu</a>
        </div>
    </div>
    
    <div class="menu-card">
        <img src="images/arguile.webp" alt="Tobacco Menu">
        <div class="menu-content">
            <h2>Tobacco</h2>
            <a href="tobacco.php" class="btn">View Tobacco Menu</a>
        </div>
    </div>
</div>
        <footer>
            <p>&copy; <?php echo date('Y'); ?> Najwa Restaurant. All rights reserved.</p>
            <p>Address: [Your Restaurant Address] | Phone: 81 207 304</p>
        </footer>
    </div>

    <script src="js/script.js"></script>
</body>
</html>