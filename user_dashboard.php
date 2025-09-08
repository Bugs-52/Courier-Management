<?php
session_start();
if (!isset($_SESSION['user_email'])) {
    header("Location: login.php");
    exit;
}

$username = $_SESSION['user_email'];
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard</title>
    
    <!-- Bootstrap & FontAwesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script> 
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <style>
        /* Sidebar */
        .sidebar {
            width: 250px;
            height: 100vh;
            background-color: #00b4d8;
            color: white;
            padding: 20px;
            position: fixed;
            top: 70px;
            left: 0;
        }
        .sidebar a {
            color: white;
            display: block;
            padding: 10px;
            text-decoration: none;
        }
        .sidebar a:hover {
            background-color: #caf0f8;
            color: #1a1a1a;
            border-radius: 5px;
        }

        /* Header */
        .header {
            position: fixed;
            top: 0;
            width: 100%;
            background: #03045e;
            color: white;
            padding: 15px;
            height: 70px;
            display: flex;
            align-items: center;
            z-index: 1000;
        }

        /* Content */
        .content {
            margin-top: 70px;
            margin-left: 260px;
            padding: 20px;
        }
    </style>
</head>
<body>

<!-- Header -->
<div class="header">
    <h3 class="ms-3">User Dashboard</h3>
</div>

<!-- Sidebar -->
<div class="sidebar">
    <h4>User Menu</h4>
    <a href="#" class="nav-link" data-page="pages/view_my_parcels.php">
        <i class="fas fa-list"></i> View My Parcels
    </a>

    <a href="#" class="nav-link" data-page="pages/book_parcel.php">
        <i class="fas fa-box"></i> Book Parcel
    </a>
    <a href="#" class="nav-link" data-page="pages/track_waybill.php">
        <i class="fas fa-truck"></i> Track Waybill
    </a>
    <a href="logout.php" class="nav-link text-danger">
        <i class="fas fa-sign-out-alt"></i> Logout
    </a>
</div>

<!-- Main Content -->
<div class="content">
    <div id="content-area">
        <?php if (isset($_GET['message'])): ?>
            <div class="alert alert-success">
                <?php echo htmlspecialchars($_GET['message']); ?>
            </div>
        <?php endif; ?>
        
        <h2>Welcome, <?php echo $username; ?>!</h2>
        <p>Select an option from the sidebar.</p>
    </div>
</div>

<!-- Load Pages Dynamically -->
<script>
$(document).ready(function(){
    $(".nav-link").click(function(e){
        var page = $(this).data("page");

        // Allow normal navigation for logout
        if ($(this).attr("href") === "logout.php") {
            return true;
        }

        e.preventDefault(); // Prevents default for other links
        if (page) {
            $("#content-area").html("<h3>Loading...</h3>");
            $("#content-area").load(page);
        }
    });
});
</script>

</body>
</html>
