<?php
require_once __DIR__ . '/includes/db_connection.php';

$pageTitle = 'Beverage Menu';

try {
    // Get all beverage categories
    $categories = $pdo->query("SELECT DISTINCT category FROM beverage ORDER BY category")->fetchAll(PDO::FETCH_COLUMN);
    
    // Get all beverage items grouped by category
    $beverageItems = [];
    foreach ($categories as $category) {
        $stmt = $pdo->prepare("SELECT name, price FROM beverage WHERE category = ? ORDER BY name");
        $stmt->execute([$category]);
        $beverageItems[$category] = $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
} catch (PDOException $e) {
    error_log("Error fetching beverage menu: " . $e->getMessage());
    $beverageItems = [];
    $error = "We're having trouble loading our beverage menu. Please try again later.";
}

require_once __DIR__ . '/includes/header.php';
?>

<div class="menu-container">
    <h1>Our Beverage Selection</h1>
    
    <?php if (isset($error)): ?>
        <div class="error-message"><?php echo $error; ?></div>
    <?php endif; ?>

    <?php foreach ($beverageItems as $category => $items): ?>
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