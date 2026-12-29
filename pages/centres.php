
<?php

$pageTitle = 'Recycling Centres';

require_once __DIR__ . '/../config/database.php';

// Get the user's search and selected category
$search = isset($_GET['search']) && is_string($_GET['search'])
    ? trim($_GET['search'])
    : '';

$selectedCategory = filter_input(
    INPUT_GET,
    'category',
    FILTER_VALIDATE_INT
) ?: 0;

// Retrieve all waste categories for the dropdown
$allCategories = $pdo->query("
    SELECT category_id, category_name
    FROM waste_categories
    ORDER BY category_name ASC
")->fetchAll();

// Retrieve recycling centres and locality names
$sql = "
    SELECT recycling_centres.*, localities.locality_name
    FROM recycling_centres
    JOIN localities
    ON recycling_centres.locality_id = localities.locality_id
    WHERE (
        recycling_centres.centre_name LIKE :name
        OR recycling_centres.address LIKE :address
        OR localities.locality_name LIKE :locality
    )
";

// Store the search parameters
$params = [
    'name' => '%' . $search . '%',
    'address' => '%' . $search . '%',
    'locality' => '%' . $search . '%'
];

// Filter by waste category if one is selected
if ($selectedCategory > 0) {

    $sql .= "
        AND EXISTS (
            SELECT 1
            FROM centre_accepted_categories
            WHERE centre_accepted_categories.centre_id
                = recycling_centres.centre_id
            AND centre_accepted_categories.category_id
                = :category_id
        )
    ";

    $params['category_id'] = $selectedCategory;
}

// Sort centres alphabetically
$sql .= " ORDER BY recycling_centres.centre_name ASC";

// Execute the search query
$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$centres = $stmt->fetchAll();

// Prepare the opening hours query
$hoursStmt = $pdo->prepare("
    SELECT *
    FROM centre_opening_hours
    WHERE centre_id = :centre_id
    ORDER BY weekday ASC
");

// Prepare the accepted categories query
$categoriesStmt = $pdo->prepare("
    SELECT waste_categories.category_name,
           waste_categories.colour_hex
    FROM centre_accepted_categories
    JOIN waste_categories
    ON centre_accepted_categories.category_id
        = waste_categories.category_id
    WHERE centre_accepted_categories.centre_id = :centre_id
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

    <p>
        Find recycling centres across Malta and Gozo
        and discover what waste they accept.
    </p>

    <!-- Search and filter form -->

    <form method="GET" class="centre-filters">

        <div class="filter-field">

            <label for="search">Search recycling centres</label>

            <input
                type="search"
                id="search"
                name="search"
                placeholder="Search by name or locality..."
                value="<?= htmlspecialchars($search) ?>"
            >

        </div>

        <div class="filter-field">

            <label for="category">Waste category</label>

            <select id="category" name="category">

                <option value="0">All categories</option>

                <?php foreach ($allCategories as $category): ?>

                    <option
                        value="<?= (int) $category['category_id'] ?>"
                        <?= $selectedCategory === (int) $category['category_id']
                            ? 'selected' : '' ?>
                    >

                        <?= htmlspecialchars($category['category_name']) ?>

                    </option>

                <?php endforeach; ?>

            </select>

        </div>

        <button type="submit">Search</button>

        <a href="centres.php" class="clear-filters">
            Clear filters
        </a>

    </form>

    <!-- Number of results -->

    <p class="result-count">

        <?= count($centres) ?> recycling
        <?= count($centres) === 1 ? 'centre' : 'centres' ?> found

    </p>

    <!-- Empty results message -->

    <?php if (empty($centres)): ?>

        <div class="search-message">

            <h2>No centres found</h2>

            <p>
                Try a different search term or waste category.
            </p>

        </div>

    <?php endif; ?>

    <!-- Recycling centre cards -->
    
    <h2>Find a recycling centre</h2>

    <div id="centres-map"></div>

    <div class="centres-grid">

        <?php foreach ($centres as $centre): ?>

            <?php

            // Retrieve opening hours
            $hoursStmt->execute([
                'centre_id' => $centre['centre_id']
            ]);

            $hours = $hoursStmt->fetchAll();

            // Retrieve accepted categories
            $categoriesStmt->execute([
                'centre_id' => $centre['centre_id']
            ]);

            $categories = $categoriesStmt->fetchAll();

            ?>

            <article class="centre-card">

                <h2>
                    <?= htmlspecialchars($centre['centre_name']) ?>
                </h2>

                <p>
                    <?= htmlspecialchars($centre['address']) ?>
                </p>

                <p>
                    <?= htmlspecialchars($centre['locality_name']) ?>
                </p>

                <!-- Opening hours -->

                <h3>Opening hours</h3>

                <?php if (empty($hours)): ?>

                    <p>Opening hours unavailable.</p>

                <?php endif; ?>

                <?php foreach ($hours as $hour): ?>

                    <p class="opening-hour">

                        <strong>
                            <?= $days[$hour['weekday']] ?? 'Unknown day' ?>:
                        </strong>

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

                <!-- Accepted waste categories -->

                <h3>Accepted waste</h3>

                <?php if (empty($categories)): ?>

                    <p>Accepted waste information unavailable.</p>

                <?php endif; ?>

                <div class="centre-categories">

                    <?php foreach ($categories as $category): ?>

                        <span class="category-label">

                            <span
                                class="category-dot"
                                style="background-color:
                                <?= htmlspecialchars($category['colour_hex']) ?>;"
                            ></span>

                            <?= htmlspecialchars($category['category_name']) ?>

                        </span>

                    <?php endforeach; ?>

                </div>

            </article>

        <?php endforeach; ?>

    </div>

    <p class="schedule-notice">
        Opening hours and accepted materials may change.
        Confirm information with the recycling centre before visiting.
    </p>

</section>

<script>

    // Create the map centred on Malta
    const map = L.map('centres-map')
        .setView([35.94, 14.40], 10);

    // Load the OpenStreetMap tiles
    L.tileLayer(
        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
        {
            attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors',
            maxZoom: 19
        }
    ).addTo(map);
    // Retrieve recycling centres from PHP
const centres = <?= json_encode(
    $centres,
    JSON_HEX_TAG | JSON_HEX_AMP |
    JSON_HEX_APOS | JSON_HEX_QUOT
) ?>;

// Create a marker for each recycling centre
centres.forEach(centre => {

    if (centre.latitude !== null &&
        centre.longitude !== null) {

        const marker = L.marker([
            Number(centre.latitude),
            Number(centre.longitude)
        ]).addTo(map);

        // Create the marker popup
        const popup = document.createElement('div');

        const name = document.createElement('strong');
        name.textContent = centre.centre_name;

        const address = document.createElement('p');
        address.textContent = centre.address;

        popup.append(name, address);

        marker.bindPopup(popup);
    }

});
</script>

<?php

require_once __DIR__ . '/../includes/footer.php';

?>
