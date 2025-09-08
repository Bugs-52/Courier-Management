<?php 
require_once "includes/session.php";
require_once "backend/db_connect.php";

// Fetch user details
$user_id = $_SESSION['user_id']; 
$query = $conn->prepare("SELECT * FROM users WHERE id = ?");
$query->execute([$user_id]);
$user = $query->fetch(PDO::FETCH_ASSOC);

// Handle form submission
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $first_name = $_POST['first_name'];
    $last_name = $_POST['last_name'];
    $email = $_POST['email'];
    $username = $_POST['username'];

    $updateQuery = $conn->prepare("UPDATE users SET first_name = ?, last_name = ?, email = ?, username = ? WHERE id = ?");
    $updateQuery->execute([$first_name,$last_name, $email, $username, $user_id]);

    // Redirect back to profile to reflect changes
    header("Location: profile.php?updated=true");
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>

    <div class="container">
        <h2 class="mb-4">Edit Profile</h2>

        <?php if (isset($_GET['updated'])): ?>
            <div class="alert alert-success">Profile updated successfully!</div>
        <?php endif; ?>

        <div class="card shadow-sm p-4 mx-auto" style="max-width: 400px; background-color: #f8f9fa; border:1px solid;">
            <form method="post">
                <div class="mb-3">
                    <label class="form-label">First Name</label>
                    <input type="text" name="first_name" class="form-control" value="<?= htmlspecialchars($user['first_name']) ?>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Last Name</label>
                    <input type="text" name="last_name" class="form-control" value="<?= htmlspecialchars($user['last_name']) ?>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" name="email" class="form-control" value="<?= htmlspecialchars($user['email']) ?>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Username</label>
                    <input type="text" name="username" class="form-control" value="<?= htmlspecialchars($user['username']) ?>" required>
                </div>
                <button type="submit" class="btn btn-success w-100">Update Profile</button>
            </form>

            <!-- Back to Dashboard Button -->
            <div class="mt-3 text-center">
                <a href="/Simply_Deliver_Courier_Management_System/pages/admin.php" class="btn btn-primary w-100">Back to Dashboard</a>
            </div>
        </div>
    </div>

</body>
</html>
