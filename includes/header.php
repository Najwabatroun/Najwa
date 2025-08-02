<?php
// Start output buffering to prevent header issues
ob_start();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo htmlspecialchars($pageTitle ?? 'Najwa Restaurant'); ?></title>
    <link rel="stylesheet" href="/najwa/css/style.css">
</head>
<body>
    <div class="container">
        <header>
           <img src="images/najwa-logo.jpg" alt="Najwa Restaurant Logo" class="logo">
            <h1>Najwa Restaurant</h1>
            <p class="tagline">Authentic Lebanese Cuisine & Hospitality</p>
        </header>