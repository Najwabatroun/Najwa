<?php
// Simple database connection
$host = 'localhost';
$db   = 'restaurantdb';
$user = 'root';
$pass = ''; // Empty password

try {
    $pdo = new PDO("mysql:host=$host;dbname=$db", $user, $pass);
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

} catch (PDOException $e) {
    die("Database connection failed: " . $e->getMessage());
}