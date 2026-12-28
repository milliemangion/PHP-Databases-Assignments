
<?php

$pageTitle = 'Collection Schedule';

require_once __DIR__ . '/../config/database.php';

date_default_timezone_set('Europe/Malta');

// Retrieve all localities
$localities = $pdo->query("
    SELECT locality_id, locality_name
    FROM localities
    ORDER BY locality_name ASC
")->fetchAll();

// Retrieve and validate the selected locality
$localityId = (int) ($_GET['locality']
    ?? $_COOKIE['sortly_locality']
    ?? 0);

$validIds = array_map(
    'intval',
    array_column($localities, 'locality_id')
);

if (!in_array($localityId, $validIds, true)) {
    $localityId = 0;
}

// Remember the selected locality for 30 days
if (isset($_GET['locality']) && $localityId > 0) {
    setcookie('sortly_locality', (string) $localityId, [
        'expires' => time() + (30 * 24 * 60 * 60),
        'path' => '/',
        'httponly' => true,
        'samesite' => 'Lax'
    ]);
}

// Determine the selected month and year
$today = new DateTimeImmutable('today');

$month = (int) ($_GET['month'] ?? $today->format('n'));
$year = (int) ($_GET['year'] ?? $today->format('Y'));

if ($month < 1 || $month > 12) {
    $month = (int) $today->format('n');
}

if ($year < 1900 || $year > 2100) {
    $year = (int) $today->format('Y');
}

$firstDay = $today->setDate($year, $month, 1);
$daysInMonth = (int) $firstDay->format('t');
$startWeekday = (int) $firstDay->format('N');

$previousMonth = $firstDay->modify('-1 month');
$nextMonth = $firstDay->modify('+1 month');

$schedules = [];
$overrides = [];
$nextCollection = [];
$nextCollectionDate = null;

if ($localityId > 0) {

    // Retrieve collection rules
    $stmt = $pdo->prepare("
        SELECT
            s.schedule_id,
            s.weekday,
            s.week_of_month,
            s.collection_time,
            c.category_name,
            c.colour_hex
        FROM collection_schedules s
        JOIN waste_categories c
            ON s.category_id = c.category_id
        WHERE s.locality_id = :locality
        AND s.active = 1
        ORDER BY c.category_name
    ");

    $stmt->execute(['locality' => $localityId]);
    $schedules = $stmt->fetchAll();

    // Retrieve collection exceptions
    $stmt = $pdo->prepare("
        SELECT
            o.schedule_id,
            o.override_date,
            o.is_cancelled,
            o.notes
        FROM collection_date_overrides o
        JOIN collection_schedules s
            ON o.schedule_id = s.schedule_id
        WHERE s.locality_id = :locality
    ");

    $stmt->execute(['locality' => $localityId]);

    foreach ($stmt->fetchAll() as $override) {
        $key = $override['schedule_id']
            . '_' . $override['override_date'];

        $overrides[$key] = $override;
    }
}

// Find collections for a particular date
function getCollections($date, $schedules, $overrides) {

    $weekday = (int) $date->format('N');
    $day = (int) $date->format('j');
    $weekOfMonth = (int) ceil($day / 7);

    $collections = [];

    foreach ($schedules as $schedule) {

        if ((int) $schedule['weekday'] !== $weekday) {
            continue;
        }

        if (
            $schedule['week_of_month'] !== null
            && (int) $schedule['week_of_month'] !== $weekOfMonth
        ) {
            continue;
        }

        $key = $schedule['schedule_id']
            . '_' . $date->format('Y-m-d');

        $override = $overrides[$key] ?? null;

        if ($override && $override['is_cancelled']) {
            continue;
        }

        $schedule['notes'] = $override['notes'] ?? null;

        $collections[] = $schedule;
    }

    return $collections;
}

// Find the next scheduled collection
if ($localityId > 0) {

    for ($i = 0; $i < 62; $i++) {

        $date = $today->modify("+$i days");

        $collections = getCollections(
            $date,
            $schedules,
            $overrides
        );

        // Exclude today's collections with known elapsed times
        if ($i === 0) {
            $collections = array_values(array_filter(
                $collections,
                function ($collection) {
                    return empty($collection['collection_time'])
                        || $collection['collection_time'] >= date('H:i:s');
                }
            ));
        }

        if (!empty($collections)) {
            $nextCollection = $collections;
            $nextCollectionDate = $date;
            break;
        }
    }
}

require_once __DIR__ . '/../includes/header.php';

?>

<section class="container">

    <h1>Collection Schedule</h1>

    <p>Find out when your household waste is collected.</p>

    <form method="GET" class="locality-form">

        <label for="locality">Select your locality</label>

        <div class="search-input-group">

            <select id="locality" name="locality" required>

                <option value="">Choose your locality</option>

                <?php foreach ($localities as $locality): ?>

                    <option
                        value="<?= (int) $locality['locality_id'] ?>"
                        <?= $localityId === (int) $locality['locality_id']
                            ? 'selected' : '' ?>
                    >
                        <?= htmlspecialchars($locality['locality_name']) ?>
                    </option>

                <?php endforeach; ?>

            </select>

            <button type="submit">View schedule</button>

        </div>

    </form>

    <?php if ($localityId === 0): ?>

        <div class="search-message">
            <h2>Choose your locality</h2>
            <p>Select where you live to view your collection calendar.</p>
        </div>

    <?php else: ?>

        <section class="next-collection-card">

            <h2>Next scheduled collection</h2>

            <?php if ($nextCollectionDate): ?>

                <p class="collection-date">
                    <?= $nextCollectionDate->format('l, j F Y') ?>
                </p>

                <?php foreach ($nextCollection as $collection): ?>

                    <div class="collection-label">

                        <span
                            class="category-dot"
                            style="background-color:
                            <?= htmlspecialchars($collection['colour_hex']) ?>"
                        ></span>

                        <?= htmlspecialchars($collection['category_name']) ?>

                    </div>

                    <?php if ($collection['notes']): ?>
                        <p><?= htmlspecialchars($collection['notes']) ?></p>
                    <?php endif; ?>

                <?php endforeach; ?>

                <?php if ($nextCollectionDate == $today): ?>
                    <p>Today's collection may already have taken place
                       if no collection time is available.</p>
                <?php endif; ?>

            <?php else: ?>

                <p>No upcoming collections found.</p>

            <?php endif; ?>

        </section>

        <section class="calendar">

            <div class="calendar-header">

                <a class="calendar-arrow"
                   aria-label="Previous month"
                   href="?locality=<?= $localityId ?>&month=<?= $previousMonth->format('n') ?>&year=<?= $previousMonth->format('Y') ?>">
                    &larr;
                </a>

                <h2><?= $firstDay->format('F Y') ?></h2>

                <a class="calendar-arrow"
                   aria-label="Next month"
                   href="?locality=<?= $localityId ?>&month=<?= $nextMonth->format('n') ?>&year=<?= $nextMonth->format('Y') ?>">
                    &rarr;
                </a>

            </div>

            <div class="calendar-grid">

                <?php foreach (
                    ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                    as $weekday
                ): ?>

                    <div class="calendar-weekday">
                        <?= $weekday ?>
                    </div>

                <?php endforeach; ?>

                <?php for ($i = 1; $i < $startWeekday; $i++): ?>

                    <div class="calendar-empty"></div>

                <?php endfor; ?>

                <?php for ($day = 1; $day <= $daysInMonth; $day++): ?>

                    <?php
                    $date = $firstDay->setDate($year, $month, $day);

                    $collections = getCollections(
                        $date,
                        $schedules,
                        $overrides
                    );

                    $isToday = $date->format('Y-m-d')
                        === $today->format('Y-m-d');
                    ?>

                    <div class="calendar-day <?= $isToday ? 'today' : '' ?>">

                        <span class="day-number"
                              aria-label="<?= $date->format('j F Y') ?>">
                            <?= $day ?>
                        </span>

                        <?php foreach ($collections as $collection): ?>

                            <div class="calendar-collection">

                                <span
                                    class="category-dot"
                                    style="background-color:
                                    <?= htmlspecialchars($collection['colour_hex']) ?>"
                                ></span>

                                <span>
                                    <?= htmlspecialchars($collection['category_name']) ?>
                                </span>

                            </div>

                            <?php if ($collection['notes']): ?>
                                <small>
                                    <?= htmlspecialchars($collection['notes']) ?>
                                </small>
                            <?php endif; ?>

                        <?php endforeach; ?>

                    </div>

                <?php endfor; ?>

            </div>

        </section>

        <p class="schedule-notice">
            Collection schedules may change during public holidays.
            Always confirm arrangements with your local council.
        </p>

    <?php endif; ?>

</section>

<?php
require_once __DIR__ . '/../includes/footer.php';
?>
