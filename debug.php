<?php
require_once __DIR__ . '/includes/config.php';
requireAdmin();
$db = getDB();

$rules = $db->query("SELECT * FROM filter_rules WHERE is_active = 1")->fetchAll();
$now = date('H:i');
$serverTime = date('Y-m-d H:i:s');
?>
<!DOCTYPE html>
<html>
<head>
    <title>Delay Rule Debug</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">
<h3>🔍 Delay Rule Debugger</h3>

<div class="alert alert-info">
    <strong>Server Time:</strong> <?= $serverTime ?><br>
    <strong>Current H:i:</strong> <?= $now ?>
</div>

<h5>Active Rules:</h5>
<table class="table table-bordered">
    <thead><tr><th>ID</th><th>Name</th><th>Type</th><th>Condition Value</th><th>Action</th><th>Action Value</th><th>Time Match Now?</th><th>Parsed</th></tr></thead>
    <tbody>
    <?php foreach ($rules as $r): ?>
    <?php
        $match = false;
        $parsed = '—';
        if ($r['condition_type'] === 'time_based') {
            $val = trim($r['condition_value']);
            $parsed = "Raw: '" . $val . "'";
            if (preg_match('/^(\d{2}:\d{2})-(\d{2}:\d{2})$/', $val, $m)) {
                $start = $m[1];
                $end   = $m[2];
                $parsed = "Start=$start End=$end Now=$now";
                if ($start > $end) {
                    $match = ($now >= $start || $now < $end);
                } else {
                    $match = ($now >= $start && $now < $end);
                }
            } else {
                $parsed .= " ❌ REGEX FAILED - check format is HH:MM-HH:MM";
            }
        }
    ?>
    <tr class="<?= $r['action']==='delay' ? 'table-warning' : '' ?>">
        <td><?= $r['id'] ?></td>
        <td><?= htmlspecialchars($r['rule_name']) ?></td>
        <td><?= $r['condition_type'] ?></td>
        <td><code><?= htmlspecialchars($r['condition_value']) ?></code></td>
        <td><?= $r['action'] ?></td>
        <td><?= htmlspecialchars($r['action_value']) ?></td>
        <td><?= $r['condition_type']==='time_based' ? ($match ? '✅ YES' : '❌ NO') : '—' ?></td>
        <td><small><?= $parsed ?></small></td>
    </tr>
    <?php endforeach; ?>
    </tbody>
</table>

<h5>Recent Notifications (last 5):</h5>
<table class="table table-bordered">
    <thead><tr><th>ID</th><th>Title</th><th>scheduled_at</th><th>filter_reason</th><th>is_filtered</th><th>In user_notifications?</th></tr></thead>
    <tbody>
    <?php
    $notifs = $db->query("SELECT * FROM notifications ORDER BY id DESC LIMIT 5")->fetchAll();
    foreach ($notifs as $n):
        $unCount = $db->prepare("SELECT COUNT(*) FROM user_notifications WHERE notification_id=?");
        $unCount->execute([$n['id']]);
        $cnt = $unCount->fetchColumn();
    ?>
    <tr>
        <td><?= $n['id'] ?></td>
        <td><?= htmlspecialchars($n['title']) ?></td>
        <td><?= $n['scheduled_at'] ?? '<span class="text-muted">NULL</span>' ?></td>
        <td><?= htmlspecialchars($n['filter_reason'] ?? '—') ?></td>
        <td><?= $n['is_filtered'] ? '✅ Yes' : 'No' ?></td>
        <td><?= $cnt > 0 ? "✅ Yes ($cnt rows)" : '❌ No rows' ?></td>
    </tr>
    <?php endforeach; ?>
    </tbody>
</table>

<a href="<?= BASE_URL ?>/pages/manage_notifications.php" class="btn btn-secondary">← Back</a>
</body>
</html>
