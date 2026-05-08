<?php


define('DB_HOST', 'localhost');
define('DB_USER', 'root');        // Change to your phpMyAdmin username
define('DB_PASS', '');            // Change to your phpMyAdmin password
define('DB_NAME', 'notification_system');
define('APP_NAME', 'UniNotify - Notification Filtering System');
define('APP_VERSION', '1.0.0');
define('BASE_URL', 'http://localhost/notification_system');

// Create PDO connection
function getDB() {
    static $pdo = null;
    if ($pdo === null) {
        try {
            $dsn = "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=utf8mb4";
            $pdo = new PDO($dsn, DB_USER, DB_PASS, [
                PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                PDO::ATTR_EMULATE_PREPARES   => false,
            ]);
        } catch (PDOException $e) {
            die(json_encode(['error' => 'Database connection failed: ' . $e->getMessage()]));
        }
    }
    return $pdo;
}

// Start session if not started
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Auth helpers
function isLoggedIn() {
    return isset($_SESSION['user_id']);
}

function requireLogin() {
    if (!isLoggedIn()) {
        header('Location: ' . BASE_URL . '/login.php');
        exit();
    }
}

function requireAdmin() {
    requireLogin();
    if ($_SESSION['user_role'] !== 'admin') {
        header('Location: ' . BASE_URL . '/dashboard.php?error=unauthorized');
        exit();
    }
}

function requireAdminOrStaff() {
    requireLogin();
    if (!in_array($_SESSION['user_role'], ['admin', 'staff'])) {
        header('Location: ' . BASE_URL . '/dashboard.php?error=unauthorized');
        exit();
    }
}

function isAdmin() {
    return ($_SESSION['user_role'] ?? '') === 'admin';
}

function isStaff() {
    return ($_SESSION['user_role'] ?? '') === 'staff';
}

function currentUser() {
    return [
        'id'    => $_SESSION['user_id']   ?? null,
        'name'  => $_SESSION['user_name'] ?? '',
        'email' => $_SESSION['user_email'] ?? '',
        'role'  => $_SESSION['user_role'] ?? 'student',
    ];
}

// Sanitize input
function clean($input) {
    return htmlspecialchars(strip_tags(trim($input)));
}

// Audit log helper
function logAction($action, $table = null, $recordId = null, $details = null) {
    if (!isLoggedIn()) return;
    try {
        $db = getDB();
        $stmt = $db->prepare("INSERT INTO audit_logs (user_id, action, table_name, record_id, details, ip_address) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->execute([
            $_SESSION['user_id'],
            $action,
            $table,
            $recordId,
            $details,
            $_SERVER['REMOTE_ADDR'] ?? 'unknown'
        ]);
    } catch (Exception $e) { /* silent */ }
}

// Priority color helper
function priorityBadge($priority) {
    $map = [
        'Critical'     => 'danger',
        'Important'    => 'warning',
        'General'      => 'primary',
        'Low Priority' => 'secondary',
    ];
    $class = $map[$priority] ?? 'secondary';
    return "<span class=\"badge bg-{$class}\">{$priority}</span>";
}

// Flash message helper
function setFlash($type, $message) {
    $_SESSION['flash'] = ['type' => $type, 'message' => $message];
}

function getFlash() {
    if (isset($_SESSION['flash'])) {
        $flash = $_SESSION['flash'];
        unset($_SESSION['flash']);
        return $flash;
    }
    return null;
}
?>
