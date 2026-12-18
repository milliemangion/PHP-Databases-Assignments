<?php

require_once __DIR__ . '/config/database.php';

// Test the database connection
$stmt = $pdo->query("SELECT COUNT(*) FROM localities");
$total = $stmt->fetchColumn();

echo "Sortly database connected";
echo "<br>";
echo "Total localities: " . $total;