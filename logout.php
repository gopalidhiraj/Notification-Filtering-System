<?php
require_once __DIR__ . '/includes/config.php';
if (isLoggedIn()) {
    logAction('LOGOUT', 'users', $_SESSION['user_id'], 'User logged out');
}
session_destroy();
header('Location: ' . BASE_URL . '/login.php');
exit();
?>
