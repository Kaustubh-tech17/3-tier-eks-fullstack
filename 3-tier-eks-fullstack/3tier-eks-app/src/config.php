<?php
// Read DB settings from ENV; set sensible defaults for local dev
define('DB_HOST', getenv('DB_HOST') ?: 'localhost');
define('DB_USER', getenv('DB_USER') ?: 'root');
define('DB_PASS', getenv('DB_PASS') ?: '');
define('DB_NAME', getenv('DB_NAME') ?: 'demo');
define('DB_PORT', getenv('DB_PORT') ?: '3306');
?>
