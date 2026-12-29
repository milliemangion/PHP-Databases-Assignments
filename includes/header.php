<?php
$pageTitle = $pageTitle ?? 'Sortly';
$baseUrl = '/PHP-Databases-Assignments/';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title><?= htmlspecialchars($pageTitle) ?> | Sortly</title>

<link rel="stylesheet"
      href="<?= $baseUrl ?>assets/css/style.css?v=<?= filemtime(__DIR__ . '/../assets/css/style.css') ?>">
</head>

<body>

<a class="skip-link" href="#main-content">
    Skip to content
</a>

<header class="site-header">
    <nav class="navbar" aria-label="Main navigation">

        <a class="logo" href="<?= $baseUrl ?>index.php">
            Sortly
        </a>

        <ul class="nav-links">
            <li><a href="<?= $baseUrl ?>index.php">Home</a></li>
            <li><a href="<?= $baseUrl ?>pages/search.php">Waste Search</a></li>
            <li><a href="<?= $baseUrl ?>pages/schedule.php">Collection Schedule</a></li>
            <li><a href="<?= $baseUrl ?>pages/centres.php">Recycling Centres</a></li>
            <li><a href="<?= $baseUrl ?>pages/guidance.php">Guidance</a></li>
            <li><a href="<?= $baseUrl ?>pages/fines.php">Fines</a></li>
            <li><a href="<?= $baseUrl ?>pages/login.php">Log In</a></li>
        </ul>

    </nav>

    <!-- Leaflet map library -->

<link rel="stylesheet"
    href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css">

<script
    src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js">
</script>

</header>

<main id="main-content">