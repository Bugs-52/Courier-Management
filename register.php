<?php require '../Simply_Deliver_Courier_Management_System/backend/db_connect.php';

$success = $error = "";

// Initialize variables to retain form data
$first_name = $last_name = $email = $phone_number = "";

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $first_name = trim($_POST['first_name']);
    $last_name = trim($_POST['last_name']);
    $email = trim($_POST['email']);
    $password = $_POST['password'];
    $phone_number = trim($_POST['phone_number']);

    // Validate phone number format
    if (preg_match('/^07\d{8}$/', $phone_number)) {
        $phone_number = '+254' . substr($phone_number, 1);
    } elseif (preg_match('/^01\d{8}$/', $phone_number)) {
        $phone_number = '254' . substr($phone_number, 1);
    } elseif (!preg_match('/^\+?254[17]\d{8}$/', $phone_number)) {
        $error = "Invalid phone number format!";
        $phone_number = ""; // Clear only the invalid phone number
    }

    if (empty($error)) {
        // Check if email already exists
        $stmt = $conn->prepare("SELECT email FROM clients WHERE email = :email");
        $stmt->execute(['email' => $email]);

        if ($stmt->fetch()) {
            $error = "Email already registered!";
        } else {
            $hashedPassword = password_hash($password, PASSWORD_DEFAULT);
            $sql = "INSERT INTO clients (first_name, last_name, email, phone_number, password) 
                    VALUES (:first_name, :last_name, :email, :phone_number, :password)";
            $stmt = $conn->prepare($sql);
            $stmt->execute([
                'first_name' => $first_name, 
                'last_name' => $last_name, 
                'email' => $email, 
                'phone_number' => $phone_number, 
                'password' => $hashedPassword
            ]);

            $success = "Registration successful! You can now log in.";
            // Reset form fields after successful registration
            $first_name = $last_name = $email = $phone_number = "";
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Simply Deliver</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/js/all.min.js"></script>
</head>
<body class="d-flex justify-content-center align-items-center min-vh-100 bg-light">

<div class="container">
    <div class="card p-4 mx-auto shadow" style="max-width: 400px;">
         <!-- Back Button -->
         <a href="index.php" class="btn btn-outline-secondary mb-3">
         <i class="fa fa-arrow-left back-arrow"></i>Back Home
        </a>
        <h3 class="text-center">Register</h3>

        <?php if (!empty($success)): ?>
            <div class="alert alert-success text-center"><?php echo $success; ?></div>
        <?php endif; ?>

        <?php if (!empty($error)): ?>
            <div class="alert alert-danger text-center"><?php echo $error; ?></div>
        <?php endif; ?>

        <form method="POST">
            <div class="mb-3">
                <label class="form-label">First Name</label>
                <input type="text" class="form-control" name="first_name" placeholder="Enter your first name" required value="<?php echo htmlspecialchars($first_name); ?>">
            </div>
            <div class="mb-3">
                <label class="form-label">Last Name</label>
                <input type="text" class="form-control" name="last_name" placeholder="Enter your last name" required value="<?php echo htmlspecialchars($last_name); ?>">
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" class="form-control" name="email" placeholder="Enter your email" required value="<?php echo htmlspecialchars($email); ?>">
            </div>
            <div class="mb-3">
                <label class="form-label">Phone Number</label>
                <input type="text" class="form-control" name="phone_number" placeholder="07XXXXXXXX or 01XXXXXXXX" required value="<?php echo htmlspecialchars($phone_number); ?>">
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" class="form-control" name="password" placeholder="Enter your password" required>
            </div>
            <button type="submit" class="btn btn-success w-100">Register</button>
        </form>

        <p class="text-center mt-3">
            Already have an account? <a href="user_login.php">Log in</a>
        </p>
    </div>
</div>

</body>
</html>
