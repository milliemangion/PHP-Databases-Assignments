
<?php

$pageTitle = 'Recycling Centres';

require_once __DIR__ . '/../config/database.php';

// Retrieve recycling centres and locality names
$sql = "
    SELECT recycling_centres.*, localities.locality_name
    FROM recycling_centres
    JOIN localities
    ON recycling_centres.locality_id = localities.locality_id
";

$stmt = $pdo->query($sql);
$centres = $stmt->fetchAll();

// Prepare the opening hours query
$hoursStmt = $pdo->prepare("
    SELECT *
    FROM centre_opening_hours
    WHERE centre_id = :centre_id
    ORDER BY weekday ASC
");

// Convert weekday numbers into day names
$days = [
    1 => 'Monday',
    2 => 'Tuesday',
    3 => 'Wednesday',
    4 => 'Thursday',
    5 => 'Friday',
    6 => 'Saturday',
    7 => 'Sunday'
];

require_once __DIR__ . '/../includes/header.php';

?>

<section class="container">

    <h1>Recycling Centres</h1>

    <?php foreach ($centres as $centre): ?>

        <?php
        // Retrieve opening hours for the current centre
        $hoursStmt->execute([
            'centre_id' => $centre['centre_id']
        ]);

        $hours = $hoursStmt->fetchAll();
        ?>

        <h2><?= htmlspecialchars($centre['centre_name']) ?></h2>

        <p><?= htmlspecialchars($centre['address']) ?></p>

        <p><?= htmlspecialchars($centre['locality_name']) ?></p>

        <h3>Opening hours</h3>

        <?php foreach ($hours as $hour): ?>

            <p>
                <?= $days[$hour['weekday']] ?>:

                <?php if ($hour['is_closed']): ?>

                    Closed

                <?php elseif ($hour['opens_at'] && $hour['closes_at']): ?>

                    <?= htmlspecialchars(substr($hour['opens_at'], 0, 5)) ?>
                    -
                    <?= htmlspecialchars(substr($hour['closes_at'], 0, 5)) ?>

                <?php else: ?>

                    Hours unavailable

                <?php endif; ?>
            </p>

        <?php endforeach; ?>

    <?php endforeach; ?>

</section>

<?php

require_once __DIR__ . '/../includes/footer.php';

?>
