<?php
require_once __DIR__ . '/includes/db_connection.php';

$pageTitle = 'Alcohol Menu';

try {
    // Your existing alcohol menu code
    $categories = $pdo->query("SELECT DISTINCT category FROM alcohol")->fetchAll(PDO::FETCH_COLUMN);
    $alcoholItems = [];
    foreach ($categories as $category) {
        $stmt = $pdo->prepare("SELECT name, price FROM alcohol WHERE category = ? ORDER BY name");
        $stmt->execute([$category]);
        $alcoholItems[$category] = $stmt->fetchAll();
    }
} catch (PDOException $e) {
    error_log("Error fetching alcohol menu: " . $e->getMessage());
    $alcoholItems = [];
}

require_once __DIR__ . '/includes/header.php';
?>

<h1>Alcohol Menu</h1>

<?php foreach ($alcoholItems as $category => $items): ?>
    <div class="menu-category">
        <h2><?php echo htmlspecialchars($category); ?></h2>
        <?php foreach ($items as $item): ?>
            <div class="menu-item">
                <span class="item-name"><?php echo htmlspecialchars($item['name']); ?></span>
                <span class="item-price">$<?php echo number_format($item['price'], 2); ?></span>
            </div>
        <?php endforeach; ?>
    </div>
<?php endforeach; ?>

<?php require_once __DIR__ . '/includes/footer.php'; ?>