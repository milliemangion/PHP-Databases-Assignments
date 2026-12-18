<?php

$pageTitle = 'Home';

require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/includes/header.php';

?>

<section class="container">

    <h1>Waste management made simple.</h1>

    <p>
        Find out what goes where, discover your
        collection schedule and recycle with confidence.
    </p>

    <form action="pages/search.php" method="GET">

        <label for="search">What are you throwing away?</label>

        <input
            type="search"
            id="search"
            name="q"
            placeholder="Search for a waste item..."
            required
        >

        <button type="submit">Search</button>

    </form>

</section>

<?php
require_once __DIR__ . '/includes/footer.php';
?>