<?php
require_once __DIR__ . '/../includes/config.php';
header('Content-Type: application/json');
if (!isLoggedIn()) { echo json_encode(['count' => 0]); exit(); }

$db   = getDB();
$user = currentUser();

if ($user['role'] === 'student') {
    // Count: specific notifications sent to this student that are unread and not delayed
    $stmt = $db->prepare("SELECT COUNT(*) FROM user_notifications un
        INNER JOIN notifications n ON n.id = un.notification_id
        WHERE un.user_id = ? AND un.is_read = 0 AND n.is_filtered = 0
          AND (n.scheduled_at IS NULL OR n.scheduled_at <= NOW())");
    $stmt->execute([$user['id']]);
    $specific = (int)$stmt->fetchColumn();

    // Count: All/Students notifications not yet interacted with, not filtered, not delayed
    $stmt2 = $db->prepare("SELECT COUNT(*) FROM notifications n
        LEFT JOIN user_notifications un ON un.notification_id = n.id AND un.user_id = ?
        WHERE n.is_active = 1 AND n.is_filtered = 0
          AND n.target_audience IN ('All','Students')
          AND un.id IS NULL
          AND (n.scheduled_at IS NULL OR n.scheduled_at <= NOW())");
    $stmt2->execute([$user['id']]);
    $general = (int)$stmt2->fetchColumn();

    echo json_encode(['count' => $specific + $general]);
} else {
    $stmt = $db->prepare("SELECT COUNT(*) FROM user_notifications WHERE user_id=? AND is_read=0");
    $stmt->execute([$user['id']]);
    echo json_encode(['count' => (int)$stmt->fetchColumn()]);
}
?>