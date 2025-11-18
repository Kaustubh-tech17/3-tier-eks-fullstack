<?php
include 'config.php';

echo "<!doctype html><html><head><meta charset='utf-8'><title>3-Tier EKS App</title>
<link rel='stylesheet' href='assets/css/style.css'></head><body>";

echo "<div class='container'>";
echo "<h1>3-Tier PHP App on AWS EKS</h1>";

$conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME, DB_PORT ?: 3306);

if ($conn->connect_error) {
    echo "<div class='error'>DB Connection Failed: " . $conn->connect_error . "</div>";
    exit;
}

$query = "SELECT message FROM demo_table LIMIT 1";
$result = $conn->query($query);

if ($result && $result->num_rows > 0) {
    $row = $result->fetch_assoc();
    echo "<div class='message'>Message: " . htmlentities($row['message']) . "</div>";
} else {
    echo "<div class='notice'>No message found in DB.</div>";
}

$conn->close();
echo "</div></body></html>";
?>
