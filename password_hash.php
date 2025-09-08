<?php
require_once "../Simply_Deliver_Courier_Management_System/backend/db_connect.php"; 

$users = [
    ['Daniel', 'Mboya', 'danielMboya', 'Courier', 'mboya1234'],
    ['Mark', 'Peter', 'markPeter', 'Courier', 'peter1234'],
    ['Eliakim', 'Ogamba', 'eliakimOgamba', 'Courier', 'ogamba1234'],
    ['Daniel', 'Kibet', 'danielKibet', 'Courier', 'kibet1234'],
    ['Florence', 'Akoth', 'florenceAkoth', 'Courier', 'akoth1234'],
    ['Mark', 'Oliech', 'markOliech', 'Courier', 'oliech1234'],
    ['David', 'Kioko', 'davidKioko', 'Courier', 'kioko1234'],
    ['Vincent', 'Were', 'vincentWere', 'Courier', 'were1234'],
    ['Cleo', 'Kibet', 'cleoKibet', 'Courier', 'cleo1234'],
    ['Tony', 'Ananda', 'tonyAnanda', 'Courier', 'tony1234'],
    ['Felix', 'Wafula', 'felixWafula', 'Courier', 'wafula1234'],
    ['Dennis', 'Khaniri', 'dennisKhaniri', 'Courier', 'denno1234'],
    ['Wolde', 'Dawe', 'woldeDawe', 'Floor_Manager', 'dawe1234'],
    ['Paul', 'Muiruri', 'paulMuiruri', 'Floor_Manager', 'muiruri1234'],
    ['Martin', 'Shikuku', 'martinShikuku', 'Floor_Manager', 'shikuku1234'],
    ['Mercy', 'Wanini', 'mercyWanini', 'Floor_Manager', 'wanini1234'],
    ['Cheryl', 'Airo', 'cherylairo', 'Floor_Manager', 'airo1234']
];

try {
    $stmt = $conn->prepare("INSERT INTO users (first_name, last_name, username, email, password, role) VALUES (?, ?, ?, ?, ?, ?)");

    foreach ($users as $user) {
        $hashed_password = password_hash($user[4], PASSWORD_BCRYPT);
        $email = $user[2] . "@gmail.com";
        $stmt->execute([$user[0], $user[1], $user[2], $email, $hashed_password, $user[3]]);
    }

    echo "Users inserted successfully!";
} catch (PDOException $e) {
    echo "Error: " . $e->getMessage();
}
?>
<?php
require_once "db_connect.php"; // Connect to the database

try {
    // 1️⃣ Fetch all unique senders from the parcels table
    $stmt = $conn->query("SELECT DISTINCT sender_firstname, sender_lastname, sender_contact, sender_email FROM parcels");
    $senders = $stmt->fetchAll(PDO::FETCH_ASSOC);

    foreach ($senders as $sender) {
        $first_name = $sender['sender_firstname'];
        $last_name = $sender['sender_lastname'];
        $phone_number = $sender['sender_contact'];
        $email = $sender['sender_email'] ?? null; // Some senders may not have an email
        $password = password_hash($last_name . "1234", PASSWORD_BCRYPT); // Generate hashed password

        // 2️⃣ Check if the sender already exists in the clients table
        $checkStmt = $conn->prepare("SELECT id FROM clients WHERE phone_number = :phone_number OR email = :email");
        $checkStmt->bindParam(":phone_number", $phone_number, PDO::PARAM_STR);
        $checkStmt->bindParam(":email", $email, PDO::PARAM_STR);
        $checkStmt->execute();
        $existingClient = $checkStmt->fetch(PDO::FETCH_ASSOC);

        if (!$existingClient) {
            // 3️⃣ If the sender doesn't exist, insert them into the clients table
            $insertStmt = $conn->prepare("INSERT INTO clients (first_name, last_name, phone_number, email, password, created_at) 
                                          VALUES (:first_name, :last_name, :phone_number, :email, :password, NOW())");
            $insertStmt->bindParam(":first_name", $first_name, PDO::PARAM_STR);
            $insertStmt->bindParam(":last_name", $last_name, PDO::PARAM_STR);
            $insertStmt->bindParam(":phone_number", $phone_number, PDO::PARAM_STR);
            $insertStmt->bindParam(":email", $email, PDO::PARAM_STR);
            $insertStmt->bindParam(":password", $password, PDO::PARAM_STR);
            $insertStmt->execute();

            echo "✅ Client added: $first_name $last_name ($phone_number) <br>";
        } else {
            echo "⚠️ Client already exists: $first_name $last_name ($phone_number) <br>";
        }
    }

    echo "<br>🎉 Clients migration completed successfully!";
} catch (PDOException $e) {
    echo "❌ Error: " . $e->getMessage();
}
?>
