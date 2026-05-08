<?php
require_once __DIR__ . '/includes/config.php';
requireLogin();

$db   = getDB();
$user = currentUser();

// Stats
$totalNotifs    = $db->query("SELECT COUNT(*) FROM notifications")->fetchColumn();
$criticalCount  = $db->query("SELECT COUNT(*) FROM notifications WHERE priority='Critical'")->fetchColumn();
$importantCount = $db->query("SELECT COUNT(*) FROM notifications WHERE priority='Important'")->fetchColumn();
$filteredCount  = $db->query("SELECT COUNT(*) FROM notifications WHERE is_filtered=1")->fetchColumn();

// Recent notifications for this user (or all if admin)
if ($user['role'] === 'admin') {
    $stmt = $db->query("SELECT n.*, c.name AS cat_name, u.full_name AS sender
                        FROM notifications n
                        LEFT JOIN categories c ON n.category_id = c.id
                        LEFT JOIN users u ON n.created_by = u.id
                        ORDER BY n.created_at DESC LIMIT 8");
} else {
    $audience = $user['role'] === 'student' ? 'Students' : 'Staff';
    $stmt = $db->prepare("SELECT n.*, c.name AS cat_name, u.full_name AS sender
                          FROM notifications n
                          LEFT JOIN categories c ON n.category_id = c.id
                          LEFT JOIN users u ON n.created_by = u.id
                          WHERE n.target_audience IN ('All', ?) AND n.is_active = 1 AND n.is_filtered = 0
                          AND (n.scheduled_at IS NULL OR n.scheduled_at <= NOW())
                          ORDER BY FIELD(n.priority,'Critical','Important','General','Low Priority'), n.created_at DESC
                          LIMIT 8");
    $stmt->execute([$audience]);
}
$recentNotifs = $stmt->fetchAll();

// Priority distribution for chart
$priorities = $db->query("SELECT priority, COUNT(*) as cnt FROM notifications GROUP BY priority")->fetchAll();
$chartLabels = array_column($priorities, 'priority');
$chartData   = array_column($priorities, 'cnt');

include __DIR__ . '/includes/header.php';
?>
<script>const BASE_URL = '<?= BASE_URL ?>';</script>

<div class="dash-hero">
    <div class="row align-items-center">
        <div class="col">
            <h2>Welcome back, <?= clean($user['name']) ?> 👋</h2>
            <p>
                <?php if ($user['role'] === 'admin'): ?>
                    You have full system access. Monitor and manage all notification activity below.
                <?php else: ?>
                    Your personalized notification feed — filtered and prioritized for you.
                <?php endif; ?>
            </p>
        </div>
    </div>
    <i class="bi bi-bell-fill hero-icon"></i>
</div>

<!-- Stat Cards -->
<div class="row g-3 mb-4">
    <div class="col-6 col-md-4 col-lg-2">
        <div class="stat-card total h-100">
            <div class="stat-icon"><i class="bi bi-bell"></i></div>
            <div class="stat-value"><?= $totalNotifs ?></div>
            <div class="stat-label">Total Sent</div>
        </div>
    </div>
    <div class="col-6 col-md-4 col-lg-2">
        <div class="stat-card critical h-100">
            <div class="stat-icon"><i class="bi bi-exclamation-triangle"></i></div>
            <div class="stat-value"><?= $criticalCount ?></div>
            <div class="stat-label">Critical</div>
        </div>
    </div>
    <div class="col-6 col-md-4 col-lg-2">
        <div class="stat-card important h-100">
            <div class="stat-icon"><i class="bi bi-exclamation-circle"></i></div>
            <div class="stat-value"><?= $importantCount ?></div>
            <div class="stat-label">Important</div>
        </div>
    </div>
    <div class="col-6 col-md-4 col-lg-2">
        <div class="stat-card filtered h-100">
            <div class="stat-icon"><i class="bi bi-funnel"></i></div>
            <div class="stat-value"><?= $filteredCount ?></div>
            <div class="stat-label">Filtered Out</div>
        </div>
    </div>
    <div class="col-6 col-md-4 col-lg-2">
        <div class="stat-card general h-100">
            <div class="stat-icon"><i class="bi bi-info-circle"></i></div>
            <div class="stat-value"><?= $db->query("SELECT COUNT(*) FROM notifications WHERE priority='General'")->fetchColumn() ?></div>
            <div class="stat-label">General</div>
        </div>
    </div>
    <div class="col-6 col-md-4 col-lg-2">
        <div class="stat-card low h-100">
            <div class="stat-icon"><i class="bi bi-arrow-down-circle"></i></div>
            <div class="stat-value"><?= $db->query("SELECT COUNT(*) FROM notifications WHERE priority='Low Priority'")->fetchColumn() ?></div>
            <div class="stat-label">Low Priority</div>
        </div>
    </div>
</div>

<div class="row g-3">
    <!-- Recent Notifications -->
    <div class="col-lg-8">
        <div class="card h-100">
            <div class="card-header d-flex justify-content-between align-items-center">
                <span><i class="bi bi-bell me-2 text-primary"></i>Recent Notifications</span>
                <a href="<?= BASE_URL ?>/pages/notifications.php" class="btn btn-sm btn-outline-primary">View All</a>
            </div>
            <div class="card-body p-3">
                <?php if (empty($recentNotifs)): ?>
                    <div class="text-center py-4 text-muted">
                        <i class="bi bi-bell-slash fs-2 d-block mb-2"></i>
                        No notifications yet.
                    </div>
                <?php else: ?>
                    <?php foreach ($recentNotifs as $n): ?>
                    <div class="notif-item <?= strtolower(str_replace(' ', '', $n['priority'])) ?> <?= $n['is_filtered'] ? 'opacity-50' : '' ?>">
                        <div class="d-flex justify-content-between align-items-start">
                            <div class="flex-grow-1">
                                <div class="notif-title">
                                    <?php if ($n['is_filtered']): ?><s><?php endif; ?>
                                    <?= clean($n['title']) ?>
                                    <?php if ($n['is_filtered']): ?></s> <span class="text-danger small">(Filtered)</span><?php endif; ?>
                                </div>
                                <div class="notif-meta">
                                    <?= clean($n['source']) ?> &bull; <?= clean($n['cat_name'] ?? 'General') ?> &bull; <?= date('d M Y, H:i', strtotime($n['created_at'])) ?>
                                </div>
                            </div>
                            <div class="ms-3 flex-shrink-0">
                                <?= priorityBadge($n['priority']) ?>
                            </div>
                        </div>
                    </div>
                    <?php endforeach; ?>
                <?php endif; ?>
            </div>
        </div>
    </div>

</div>



<?php include __DIR__ . '/includes/footer.php'; ?>