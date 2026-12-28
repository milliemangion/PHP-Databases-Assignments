<?php

$pageTitle = 'Waste Search';

require_once __DIR__ . '/../config/database.php';

// Retrieve the search term from the URL
$search = trim($_GET['q'] ?? '');
$results = [];

// Search the database when a term is entered
if ($search !== '') {

    $sql = "
        SELECT DISTINCT
            w.item_id,
            w.item_name,
            w.description,
            c.category_name,
            c.colour_hex

        FROM waste_items w

        JOIN waste_categories c
            ON w.category_id = c.category_id

        LEFT JOIN waste_item_keywords k
            ON w.item_id = k.item_id

        WHERE w.item_name LIKE :name
           OR k.keyword LIKE :keyword

        ORDER BY w.item_name ASC
    ";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        'name' => '%' . $search . '%',
        'keyword' => '%' . $search . '%'
    ]);

    $results = $stmt->fetchAll();

    // Retrieve disposal instructions for each result
    $instructionStmt = $pdo->prepare("
        SELECT instruction_text
        FROM disposal_instructions
        WHERE item_id = :item_id
        ORDER BY display_order ASC
    ");

    foreach ($results as &$item) {

        $instructionStmt->execute([
            'item_id' => $item['item_id']
        ]);

        $item['instructions'] = $instructionStmt->fetchAll();
    }

    unset($item);
}

require_once __DIR__ . '/../includes/header.php';

?>

<section class="container">

    <h1>Waste Search</h1>

    <p>
        Find out how to dispose of your waste correctly.
    </p>

    <form method="GET" class="search-form">

        <label for="q">What are you throwing away?</label>

        <div class="search-input-group">

            <input
                type="search"
                id="q"
                name="q"
                value="<?= htmlspecialchars($search) ?>"
                placeholder="Search for an item..."
                maxlength="100"
                required
            >

            <button type="submit">Search</button>

        </div>

    </form>

    <?php if ($search === ''): ?>

        <div class="search-message">
            <h2>Not sure what goes where?</h2>
            <p>Try searching for coffee, cardboard or glass jars.</p>
        </div>

    <?php elseif (empty($results)): ?>

        <div class="search-message">
            <h2>No results found</h2>

            <p>
                We couldn't find any items matching
                "<?= htmlspecialchars($search) ?>".
                Try a different search term.
            </p>
        </div>

    <?php else: ?>

        <p class="result-count">
            <?= count($results) ?> result(s) found
            for "<?= htmlspecialchars($search) ?>"
        </p>

        <div class="results-grid">

            <?php foreach ($results as $item): ?>

                <article class="waste-card">

                    <div class="category-label">

                        <span
                            class="category-dot"
                            style="background-color:
                            <?= htmlspecialchars($item['colour_hex']) ?>;"
                        ></span>

                        <?= htmlspecialchars($item['category_name']) ?>

                    </div>

                    <h2>
                        <?= htmlspecialchars($item['item_name']) ?>
                    </h2>

                    <p>
                        <?= htmlspecialchars($item['description']) ?>
                    </p>

                    <h3>Disposal instructions</h3>

                    <?php if (!empty($item['instructions'])): ?>

                        <ol class="disposal-list">

                            <?php foreach ($item['instructions'] as $instruction): ?>

                                <li>
                                    <?= htmlspecialchars($instruction['instruction_text']) ?>
                                </li>

                            <?php endforeach; ?>

                        </ol>

                    <?php else: ?>

                        <p>No disposal instructions available.</p>

                    <?php endif; ?>

                </article>

            <?php endforeach; ?>

        </div>

    <?php endif; ?>

</section>

<?php
require_once __DIR__ . '/../includes/footer.php';
?>