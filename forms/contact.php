<?php
/**
 * Formulario de Contacto - CODEX
 * Este archivo procesa el formulario de contacto
 */

// Configuración
$receiving_email_address = 'somoscodex2023@gmail.com';

// Verificar que el formulario fue enviado por POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Obtener y limpiar los datos del formulario
    $name = strip_tags(trim($_POST["name"]));
    $email = filter_var(trim($_POST["email"]), FILTER_SANITIZE_EMAIL);
    $subject = strip_tags(trim($_POST["subject"]));
    $message = strip_tags(trim($_POST["message"]));
    
    // Validar los datos
    if (empty($name) OR empty($message) OR !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        http_response_code(400);
        echo "Por favor completa todos los campos correctamente.";
        exit;
    }
    
    // Configurar el email
    $email_subject = "Nuevo mensaje de contacto: $subject";
    $email_body = "Has recibido un nuevo mensaje desde el formulario de contacto de CODEX.\n\n";
    $email_body .= "Nombre: $name\n";
    $email_body .= "Email: $email\n\n";
    $email_body .= "Asunto: $subject\n\n";
    $email_body .= "Mensaje:\n$message\n";
    
    // Configurar los headers
    $headers = "From: $name <$email>\r\n";
    $headers .= "Reply-To: $email\r\n";
    $headers .= "Content-Type: text/plain; charset=UTF-8\r\n";
    
    // Enviar el email
    if (mail($receiving_email_address, $email_subject, $email_body, $headers)) {
        http_response_code(200);
        echo "¡Tu mensaje ha sido enviado exitosamente! Gracias por contactarnos.";
    } else {
        http_response_code(500);
        echo "Oops! Algo salió mal y no pudimos enviar tu mensaje. Por favor intenta nuevamente.";
    }
    
} else {
    http_response_code(403);
    echo "Hubo un problema con tu envío, por favor intenta nuevamente.";
}
?>
