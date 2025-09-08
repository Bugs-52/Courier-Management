<?php
session_start();

// If user is logged in, redirect based on role
if (isset($_SESSION['user_id'])) {
    if ($_SESSION['role'] == 'Admin') {
        header("Location: admin_dashboard.php");
        exit();
    } else {
        header("Location: dashboard.php");
        exit();
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Simply Deliver - Courier Management</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="landing-page">  
<!-- Header -->
<header class="landing-header p-4 bg-light">
    <img src="assets/images/logo.png" alt="Simply Deliver Logo" class="landing-logo">
    <h2 class="banner">Simply Deliver - Courier Management</h2>
</header>

<!-- Main Content -->
<div class="container text-center mt-5">
    
    <h5>Manage your deliveries efficiently with our self-service tools.</h5>

    <div class="row mt-4">
        <div class="col-md-4">
            <a href="pages/book_parcel.php?source=guest" class="card p-4 shadow-sm text-decoration-none">
                <i class="fa-solid fa-box fa-3x text-primary"></i>
                <h5 class="mt-3 text-dark">Book a Parcel</h5>
                <p>Send a parcel with ease.</p>
            </a>
        </div>

        <div class="col-md-4">
            <a href="pages/track_waybill.php" class="card p-4 shadow-sm text-decoration-none">
                <i class="fa-solid fa-truck fa-3x text-success"></i>
                <h5 class="mt-3 text-dark">Track Waybill</h5>
                <p>Check the status of your delivery.</p>
            </a>
        </div>

        <div class="col-md-4">
            <a href="../Simply_Deliver_Courier_Management_System/user_login.php" class="card p-4 shadow-sm text-decoration-none">
                <i class="fa-solid fa-user fa-3x text-primary"></i>
                <h5 class="mt-3 text-dark">Customer Login Portal</h5>
                <p>Login or Register to manage shipments.</p>
            </a>
        </div>


    <div class="row mt-4">
        <div class="col-md-6">
            <a href="pages/login.php" class="card p-4 shadow-sm text-decoration-none">
                <i class="fa-solid fa-user-shield fa-3x text-warning"></i>
                <h5 class="mt-3 text-dark">Admin & Staff Login</h5>
                <p>Manage operations and deliveries.</p>
            </a>
        </div>

        <div class="col-md-6">
            <a href="pages/contact_us.php" class="card p-4 shadow-sm text-decoration-none">
                <i class="fa-solid fa-phone fa-3x text-info"></i>
                <h5 class="mt-3 text-dark">Contact Us</h5>
                <p>Need help? Get in touch.</p>
            </a>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="text-center mt-5 p-3 bg-light">
    <p>Version 1.0.0 | Simply Deliver &copy; <?= date("Y"); ?></p>
</footer>

</body>

<script>
document.addEventListener("DOMContentLoaded", function () {
    var page = new URLSearchParams(window.location.search).get("page") || "admin_dashboard";

    document.querySelectorAll(".nav-link").forEach(link => {
        if (link.getAttribute("href").includes("index.php?page=" + page)) {
            link.classList.add("active");
            let parentCollapse = link.closest(".collapse");
            if (parentCollapse) {
                parentCollapse.classList.add("show");
                let parentNav = parentCollapse.previousElementSibling;
                if (parentNav) parentNav.classList.add("active");
            }
        }
    });
});
</script>

</html>
