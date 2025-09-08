<?php
require 'vendor/autoload.php';
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

$mail = new PHPMailer(true);
try {
    $mail->isSMTP();
    $mail->Host = 'smtp.gmail.com';
    $mail->SMTPAuth = true;
    $mail->Username = 'musumbacarlin@gmail.com';
    $mail->Password = 'xcih iawa ogbw gylm';
    $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
    $mail->Port = 587;

    $mail->setFrom('musumbacarlin@gmail.com', 'Test Sender');
    $mail->addAddress('musumbacarlin@gmail.com', 'Test Receiver');
    $mail->Subject = 'Test Email';
    $mail->Body = 'Checking if SMTP is working.';

    $mail->send();
    echo "✅ Test email sent successfully!";
} catch (Exception $e) {
    echo "❌ Email Error: " . $mail->ErrorInfo;
}
?>
