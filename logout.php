<?php
session_start();
session_destroy();

// Prevent back button from accessing cached pages
header("Cache-Control: no-store, no-cache, must-revalidate, max-age=0");
header("Pragma: no-cache");
header("Expires: 0");

// Redirect to the landing page
header("Location: index.php");
exit();
?>
