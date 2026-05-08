<?php
/**
 * Delayed Notification Scheduler
 * --------------------------------
 * Finds notifications whose scheduled_at time has arrived
 * and delivers them to their target audience.
 *
 * Called automatically from footer.php on every page load.
 * Safe to call repeatedly — uses is_filtered=0 AND scheduled_at check
 * to avoid double-delivery.
 */

require_once __DIR__ . '/../includes/config.php';

function runScheduler() {
    try {
        $db = getDB();

        // Find notifications that are due: scheduled_at has passed, not filtered,
        // not yet delivered (no rows in user_notifications for this notification)
        $due = $db->query("
            SELECT n.*
            FROM notifications n
            WHERE n.scheduled_at IS NOT NULL
              AND n.scheduled_at <= NOW()
              AND n.is_filtered = 0
              AND n.is_active = 1
              AND NOT EXISTS (
                  SELECT 1 FROM user_notifications un WHERE un.notification_id = n.id
              )
        ")->fetchAll();

        foreach ($due as $n) {
            $audience = $n['target_audience'];

            if ($audience === 'All')          $audience_q = "1=1";
            elseif ($audience === 'Students') $audience_q = "role = 'student'";
            elseif ($audience === 'Staff')    $audience_q = "role = 'staff'";
            elseif ($audience === 'Admin')    $audience_q = "role = 'admin'";
            else                              $audience_q = "1=1";

            $users = $db->query("SELECT id FROM users WHERE $audience_q AND is_active = 1")->fetchAll();
            foreach ($users as $u) {
                $db->prepare("INSERT IGNORE INTO user_notifications (user_id, notification_id) VALUES (?, ?)")
                   ->execute([$u['id'], $n['id']]);
            }

            // Mark sent_at so we know it was processed
            $db->prepare("UPDATE notifications SET sent_at = NOW() WHERE id = ?")
               ->execute([$n['id']]);
        }

    } catch (Exception $e) {
        // Silent — scheduler must never break page load
    }
}

runScheduler();