<?php
require_once __DIR__ . '/includes/db_connection.php';

$pageTitle = 'Tobacco Menu';

try {
    // Your existing tobacco menu code
    $categories = $pdo->query("SELECT DISTINCT category FROM tobacco")->fetchAll(PDO::FETCH_COLUMN);
    $tobaccoItems = [];
    foreach ($categories as $category) {
        $stmt = $pdo->prepare("SELECT name, price FROM tobacco WHERE category = ? ORDER BY name");
        $stmt->execute([$category]);
        $tobaccoItems[$category] = $stmt->fetchAll();
    }
} catch (PDOException $e) {
    error_log("Error fetching tobacco menu: " . $e->getMessage());
    $tobaccoItems = [];
}

require_once __DIR__ . '/includes/header.php';
?>

<h1>Tobacco Menu</h1>

<?php foreach ($tobaccoItems as $category => $items): ?>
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