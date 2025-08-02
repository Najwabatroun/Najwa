<?php
require_once __DIR__ . '/includes/db_connection.php';

$pageTitle = 'Food Menu';

try {
    // Get all food categories from database
    $categories = $pdo->query("SELECT DISTINCT category FROM food ORDER BY category")->fetchAll(PDO::FETCH_COLUMN);
    
    // Get all food items grouped by category
    $foodItems = [];
    foreach ($categories as $category) {
        $stmt = $pdo->prepare("SELECT id, name, price FROM food WHERE category = ? ORDER BY name");
        $stmt->execute([$category]);
        $foodItems[$category] = $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
} catch (PDOException $e) {
    error_log("Error fetching food menu: " . $e->getMessage());
    $foodItems = [];
    $error = "We're having trouble loading our menu. Please try again later.";
}

require_once __DIR__ . '/includes/header.php';
?>

<div class="menu-container">
    <h1>Our Food Menu</h1>
    
    <?php if (isset($error)): ?>
        <div class="error-message"><?php echo $error; ?></div>
    <?php endif; ?>

    <?php foreach ($foodItems as $category => $items): ?>
        <div class="menu-category">
            <h2><?php echo htmlspecialchars($category); ?></h2>
            
            <?php foreach ($items as $item): ?>
                <div class="menu-item">
                    <div class="item-details">
                        <h3 class="item-name"><?php echo htmlspecialchars($item['name']); ?></h3>
                    </div>
                    <div class="item-price">$<?php echo number_format($item['price'], 2); ?></div>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endforeach; ?>
</div>

<?php require_once __DIR__ . '/includes/footer.php'; ?>