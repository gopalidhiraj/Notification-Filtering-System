<?php
require_once __DIR__ . '/../includes/config.php';
requireLogin();

$db   = getDB();
$user = currentUser();

// Handle mark as read via AJAX (students only)
if (isset($_GET['mark_read']) && $user['role'] === 'student') {
    $readId = (int)$_GET['mark_read'];
    $db->prepare("INSERT INTO user_notifications (user_id, notification_id, is_read, read_at) VALUES (?,?,1,NOW())
                  ON DUPLICATE KEY UPDATE is_read=1, read_at=NOW()")->execute([$user['id'], $readId]);
    if (!empty($_SERVER['HTTP_X_REQUESTED_WITH'])) {
        echo json_encode(['success' => true]);
        exit();
    }
    header('Location: ' . BASE_URL . '/pages/notifications.php');
    exit();
}

// Filters
$filterPriority = clean($_GET['priority'] ?? '');
$filterSearch   = clean($_GET['search'] ?? '');
$filterCategory = (int)($_GET['category'] ?? 0);
$categories     = $db->query("SELECT * FROM categories ORDER BY name")->fetchAll();

if ($user['role'] === 'student') {

    $uid = $user['id'];

    $extraWhere  = "";
    $extraParams = [];
    if ($filterPriority) { $extraWhere .= " AND n.priority = ?";                       $extraParams[] = $filterPriority; }
    if ($filterSearch)   { $extraWhere .= " AND (n.title LIKE ? OR n.message LIKE ?)"; $extraParams[] = "%$filterSearch%"; $extraParams[] = "%$filterSearch%"; }
    if ($filterCategory) { $extraWhere .= " AND n.category_id = ?";                    $extraParams[] = $filterCategory; }

    // UNREAD — notifications delivered to this student that are not yet read
    // Covers: All, Students audience (auto-delivered) AND Specific (pre-inserted in user_notifications)
    // Excludes notifications still waiting for their scheduled_at delivery time
    $stmtU = $db->prepare("
        SELECT n.*, c.name AS cat_name, u.full_name AS sender
        FROM notifications n
        LEFT JOIN categories c ON n.category_id = c.id
        LEFT JOIN users u ON n.created_by = u.id
        INNER JOIN user_notifications un ON un.notification_id = n.id AND un.user_id = ? AND un.is_read = 0
        WHERE n.is_active = 1 AND n.is_filtered = 0
          AND (n.scheduled_at IS NULL OR n.scheduled_at <= NOW()) $extraWhere
        UNION
        SELECT n.*, c.name AS cat_name, u.full_name AS sender
        FROM notifications n
        LEFT JOIN categories c ON n.category_id = c.id
        LEFT JOIN users u ON n.created_by = u.id
        LEFT JOIN user_notifications un ON un.notification_id = n.id AND un.user_id = ?
        WHERE n.is_active = 1 AND n.is_filtered = 0
          AND n.target_audience IN ('All','Students') AND (un.id IS NULL)
          AND (n.scheduled_at IS NULL OR n.scheduled_at <= NOW()) $extraWhere
        ORDER BY FIELD(priority,'Critical','Important','General','Low Priority'), created_at DESC
    ");
    $stmtU->execute(array_merge([$uid], $extraParams, [$uid], $extraParams));
    $unread = $stmtU->fetchAll();

    // READ — notifications this student has read
    $stmtR = $db->prepare("
        SELECT n.*, c.name AS cat_name, u.full_name AS sender, un.read_at
        FROM notifications n
        LEFT JOIN categories c ON n.category_id = c.id
        LEFT JOIN users u ON n.created_by = u.id
        INNER JOIN user_notifications un ON un.notification_id = n.id AND un.user_id = ? AND un.is_read = 1
        WHERE n.is_active = 1 $extraWhere
        ORDER BY n.created_at DESC
    ");
    $stmtR->execute(array_merge([$uid], $extraParams));
    $read = $stmtR->fetchAll();

} else {
    $where = []; $params = [];
    if ($user['role'] === 'staff') { $where[] = "n.target_audience IN ('All','Staff')"; $where[] = "n.is_active = 1"; }
    if ($filterPriority) { $where[] = "n.priority = ?";                       $params[] = $filterPriority; }
    if ($filterSearch)   { $where[] = "(n.title LIKE ? OR n.message LIKE ?)"; $params[] = "%$filterSearch%"; $params[] = "%$filterSearch%"; }
    if ($filterCategory) { $where[] = "n.category_id = ?";                    $params[] = $filterCategory; }
    $sql = "SELECT n.*, c.name AS cat_name, u.full_name AS sender
            FROM notifications n
            LEFT JOIN categories c ON n.category_id = c.id
            LEFT JOIN users u ON n.created_by = u.id"
         . ($where ? ' WHERE ' . implode(' AND ', $where) : '')
         . " ORDER BY FIELD(n.priority,'Critical','Important','General','Low Priority'), n.created_at DESC";
    $stmt = $db->prepare($sql);
    $stmt->execute($params);
    $notifications = $stmt->fetchAll();
}

include __DIR__ . '/../includes/header.php';
?>
<script>const BASE_URL = '<?= BASE_URL ?>';</script>

<div class="page-header d-flex justify-content-between align-items-start flex-wrap gap-3">
    <div>
        <h1><i class="bi bi-bell me-2"></i>Notifications</h1>
        <p>Browse and manage university notifications, prioritized and filtered by the rule engine.</p>
    </div>
    <?php if ($user['role'] === 'admin' || $user['role'] === 'staff'): ?>
    <a href="<?= BASE_URL ?>/pages/manage_notifications.php" class="btn btn-primary">
        <i class="bi bi-plus-lg me-1"></i>New Notification
    </a>
    <?php endif; ?>
</div>

<!-- Filter Bar -->
<div class="card mb-4">
    <div class="card-body py-3">
        <form method="GET" class="row g-2 align-items-end">
            <div class="col-md-4">
                <label class="form-label">Search</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-search"></i></span>
                    <input type="text" name="search" class="form-control" placeholder="Search notifications…" value="<?= $filterSearch ?>">
                </div>
            </div>
            <div class="col-md-3">
                <label class="form-label">Priority</label>
                <select name="priority" class="form-select">
                    <option value="">All Priorities</option>
                    <?php foreach (['Critical','Important','General','Low Priority'] as $p): ?>
                    <option value="<?= $p ?>" <?= $filterPriority === $p ? 'selected' : '' ?>><?= $p ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="col-md-3">
                <label class="form-label">Category</label>
                <select name="category" class="form-select">
                    <option value="">All Categories</option>
                    <?php foreach ($categories as $cat): ?>
                    <option value="<?= $cat['id'] ?>" <?= $filterCategory == $cat['id'] ? 'selected' : '' ?>><?= clean($cat['name']) ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="col-md-2 d-flex gap-2">
                <button type="submit" class="btn btn-primary flex-grow-1"><i class="bi bi-filter me-1"></i>Filter</button>
                <a href="<?= BASE_URL ?>/pages/notifications.php" class="btn btn-outline-secondary"><i class="bi bi-x"></i></a>
            </div>
        </form>
    </div>
</div>

<?php if ($user['role'] === 'student'): ?>

<!-- STUDENT: Unread / Read Tabs -->
<ul class="nav nav-tabs mb-0" id="notifTabs">
    <li class="nav-item">
        <button class="nav-link active fw-semibold" data-bs-toggle="tab" data-bs-target="#unreadTab">
            <i class="bi bi-envelope me-1"></i>Unread
            <?php if (count($unread) > 0): ?>
            <span class="badge bg-danger ms-1" id="unreadBadge"><?= count($unread) ?></span>
            <?php endif; ?>
        </button>
    </li>
    <li class="nav-item">
        <button class="nav-link fw-semibold" data-bs-toggle="tab" data-bs-target="#readTab">
            <i class="bi bi-envelope-open me-1"></i>Read
            <span class="badge bg-secondary ms-1"><?= count($read) ?></span>
        </button>
    </li>
</ul>

<div class="tab-content">

    <!-- UNREAD TAB -->
    <div class="tab-pane fade show active" id="unreadTab">
        <div class="card" style="border-top-left-radius:0;border-top-right-radius:0">
            <div class="card-header d-flex justify-content-between align-items-center">
                <span><i class="bi bi-envelope me-2 text-danger"></i><span id="unreadCount"><?= count($unread) ?></span> Unread Notification(s)</span>
                <span class="text-muted small">Sorted by priority</span>
            </div>
            <div class="card-body p-3" id="unreadList">
                <?php if (empty($unread)): ?>
                <div class="text-center py-5 text-muted">
                    <i class="bi bi-check-circle fs-1 d-block mb-3 opacity-25 text-success"></i>
                    <h5>All caught up!</h5>
                    <p class="small">You have no unread notifications.</p>
                </div>
                <?php else: ?>
                <?php foreach ($unread as $n): ?>
                <div class="notif-item <?= strtolower(str_replace(' ', '', $n['priority'])) ?>" id="notif-<?= $n['id'] ?>">
                    <div class="d-flex justify-content-between align-items-start gap-3">
                        <div class="flex-grow-1">
                            <div class="d-flex align-items-center gap-2 flex-wrap mb-1">
                                <?= priorityBadge($n['priority']) ?>
                                <?php if ($n['is_filtered']): ?>
                                    <span class="badge bg-secondary"><i class="bi bi-funnel me-1"></i>Filtered</span>
                                <?php endif; ?>
                                <span class="badge" style="background:#e2e8f0;color:#475569"><?= clean($n['cat_name'] ?? 'General') ?></span>
                                <span class="badge bg-warning text-dark"><i class="bi bi-envelope me-1"></i>Unread</span>
                            </div>
                            <div class="notif-title fw-semibold mb-1"><?= clean($n['title']) ?></div>
                            <div class="text-muted small mb-1"><?= nl2br(clean(substr($n['message'], 0, 160))) ?>...</div>
                            <div class="notif-meta">
                                <i class="bi bi-person me-1"></i><?= clean($n['sender']) ?> &bull;
                                <i class="bi bi-building me-1"></i><?= clean($n['source']) ?> &bull;
                                <i class="bi bi-clock me-1"></i><?= date('d M Y, H:i', strtotime($n['created_at'])) ?>
                            </div>
                        </div>
                        <div class="d-flex gap-1 flex-shrink-0">
                            <button class="btn btn-sm btn-outline-primary btn-mark-read"
                                data-id="<?= $n['id'] ?>"
                                data-bs-toggle="modal" data-bs-target="#viewModal"
                                data-title="<?= htmlspecialchars($n['title'], ENT_QUOTES) ?>"
                                data-message="<?= htmlspecialchars($n['message'], ENT_QUOTES) ?>"
                                data-priority="<?= $n['priority'] ?>"
                                data-source="<?= htmlspecialchars($n['source'], ENT_QUOTES) ?>"
                                data-created="<?= date('d M Y, H:i', strtotime($n['created_at'])) ?>"
                                title="Click to view and mark as read">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                    </div>
                </div>
                <?php endforeach; ?>
                <?php endif; ?>
            </div>
        </div>
    </div>

    <!-- READ TAB -->
    <div class="tab-pane fade" id="readTab">
        <div class="card" style="border-top-left-radius:0;border-top-right-radius:0">
            <div class="card-header d-flex justify-content-between align-items-center">
                <span><i class="bi bi-envelope-open me-2 text-success"></i><?= count($read) ?> Read Notification(s)</span>
                <span class="text-muted small">Sorted by date received</span>
            </div>
            <div class="card-body p-3">
                <?php if (empty($read)): ?>
                <div class="text-center py-5 text-muted">
                    <i class="bi bi-envelope-open fs-1 d-block mb-3 opacity-25"></i>
                    <h5>No read notifications yet</h5>
                    <p class="small">Notifications you view will appear here.</p>
                </div>
                <?php else: ?>
                <?php foreach ($read as $n): ?>
                <div class="notif-item opacity-75 <?= strtolower(str_replace(' ', '', $n['priority'])) ?>">
                    <div class="d-flex justify-content-between align-items-start gap-3">
                        <div class="flex-grow-1">
                            <div class="d-flex align-items-center gap-2 flex-wrap mb-1">
                                <?= priorityBadge($n['priority']) ?>
                                <span class="badge" style="background:#e2e8f0;color:#475569"><?= clean($n['cat_name'] ?? 'General') ?></span>
                                <span class="badge bg-success"><i class="bi bi-check me-1"></i>Read</span>
                            </div>
                            <div class="notif-title fw-semibold mb-1"><?= clean($n['title']) ?></div>
                            <div class="text-muted small mb-1"><?= nl2br(clean(substr($n['message'], 0, 160))) ?>...</div>
                            <div class="notif-meta">
                                <i class="bi bi-person me-1"></i><?= clean($n['sender']) ?> &bull;
                                <i class="bi bi-building me-1"></i><?= clean($n['source']) ?> &bull;
                                <i class="bi bi-clock me-1"></i><?= date('d M Y, H:i', strtotime($n['created_at'])) ?>
                            </div>
                        </div>
                        <div class="d-flex gap-1 flex-shrink-0">
                            <button class="btn btn-sm btn-outline-secondary"
                                data-bs-toggle="modal" data-bs-target="#viewModal"
                                data-title="<?= htmlspecialchars($n['title'], ENT_QUOTES) ?>"
                                data-message="<?= htmlspecialchars($n['message'], ENT_QUOTES) ?>"
                                data-priority="<?= $n['priority'] ?>"
                                data-source="<?= htmlspecialchars($n['source'], ENT_QUOTES) ?>"
                                data-created="<?= date('d M Y, H:i', strtotime($n['created_at'])) ?>">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                    </div>
                </div>
                <?php endforeach; ?>
                <?php endif; ?>
            </div>
        </div>
    </div>

</div>

<?php else: ?>
<!-- ADMIN / STAFF: Original single list -->
<div class="card">
    <div class="card-header d-flex justify-content-between align-items-center">
        <span><i class="bi bi-list-ul me-2 text-primary"></i><?= count($notifications) ?> Notification(s) Found</span>
        <span class="text-muted small">Sorted by priority then date</span>
    </div>
    <div class="card-body p-3">
        <?php if (empty($notifications)): ?>
        <div class="text-center py-5 text-muted">
            <i class="bi bi-bell-slash fs-1 d-block mb-3 opacity-25"></i>
            <h5>No notifications found</h5>
            <p class="small">Try adjusting your filters.</p>
        </div>
        <?php else: ?>
        <?php foreach ($notifications as $n): ?>
        <div class="notif-item <?= strtolower(str_replace(' ', '', $n['priority'])) ?> <?= $n['is_filtered'] ? 'opacity-50' : '' ?>">
            <div class="d-flex justify-content-between align-items-start gap-3">
                <div class="flex-grow-1">
                    <div class="d-flex align-items-center gap-2 flex-wrap mb-1">
                        <?= priorityBadge($n['priority']) ?>
                        <?php if ($n['is_filtered']): ?>
                            <span class="badge bg-secondary"><i class="bi bi-funnel me-1"></i>Filtered</span>
                        <?php endif; ?>
                        <span class="badge" style="background:#e2e8f0;color:#475569"><?= clean($n['cat_name'] ?? 'General') ?></span>
                    </div>
                    <div class="notif-title fw-semibold mb-1"><?= clean($n['title']) ?></div>
                    <div class="text-muted small mb-1"><?= nl2br(clean(substr($n['message'], 0, 160))) ?>...</div>
                    <div class="notif-meta">
                        <i class="bi bi-person me-1"></i><?= clean($n['sender']) ?> &bull;
                        <i class="bi bi-building me-1"></i><?= clean($n['source']) ?> &bull;
                        <i class="bi bi-people me-1"></i><?= $n['target_audience'] ?> &bull;
                        <i class="bi bi-clock me-1"></i><?= date('d M Y, H:i', strtotime($n['created_at'])) ?>
                    </div>
                    <?php if ($n['is_filtered'] && $n['filter_reason']): ?>
                    <div class="mt-1 text-danger small"><i class="bi bi-info-circle me-1"></i>Filter reason: <?= clean($n['filter_reason']) ?></div>
                    <?php endif; ?>
                </div>
                <div class="d-flex gap-1 flex-shrink-0">
                    <button class="btn btn-sm btn-outline-secondary" data-bs-toggle="modal" data-bs-target="#viewModal"
                        data-title="<?= htmlspecialchars($n['title'], ENT_QUOTES) ?>"
                        data-message="<?= htmlspecialchars($n['message'], ENT_QUOTES) ?>"
                        data-priority="<?= $n['priority'] ?>"
                        data-source="<?= htmlspecialchars($n['source'], ENT_QUOTES) ?>"
                        data-created="<?= date('d M Y, H:i', strtotime($n['created_at'])) ?>">
                        <i class="bi bi-eye"></i>
                    </button>
                    <?php if ($user['role'] === 'admin'): ?>
                    <a href="<?= BASE_URL ?>/pages/manage_notifications.php?action=edit&id=<?= $n['id'] ?>" class="btn btn-sm btn-outline-primary"><i class="bi bi-pencil"></i></a>
                    <a href="<?= BASE_URL ?>/pages/manage_notifications.php?action=delete&id=<?= $n['id'] ?>" class="btn btn-sm btn-outline-danger btn-delete"><i class="bi bi-trash"></i></a>
                    <?php endif; ?>
                </div>
            </div>
        </div>
        <?php endforeach; ?>
        <?php endif; ?>
    </div>
</div>
<?php endif; ?>

<!-- View Modal -->
<div class="modal fade" id="viewModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="modalTitle"></h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="d-flex gap-2 mb-3" id="modalMeta"></div>
                <p id="modalMessage" class="mb-0"></p>
            </div>
            <div class="modal-footer">
                <small class="text-muted me-auto" id="modalDate"></small>
                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {

    // Modal populate
    document.getElementById('viewModal').addEventListener('show.bs.modal', function (e) {
        const btn = e.relatedTarget;
        document.getElementById('modalTitle').textContent   = btn.dataset.title;
        document.getElementById('modalMessage').textContent = btn.dataset.message;
        document.getElementById('modalDate').textContent    = 'Sent: ' + btn.dataset.created;
        document.getElementById('modalMeta').innerHTML =
            `<span class="badge bg-primary">${btn.dataset.priority}</span><span class="badge bg-secondary">${btn.dataset.source}</span>`;
    });

    // Mark as read on eye click (students only)
    document.querySelectorAll('.btn-mark-read').forEach(function(btn) {
        btn.addEventListener('click', function() {
            const id      = this.dataset.id;
            const notifEl = document.getElementById('notif-' + id);
            fetch(BASE_URL + '/pages/notifications.php?mark_read=' + id, {
                headers: { 'X-Requested-With': 'XMLHttpRequest' }
            }).then(function() {
                if (notifEl) {
                    notifEl.style.transition = 'opacity 0.5s';
                    notifEl.style.opacity    = '0';
                    setTimeout(function() {
                        notifEl.remove();
                        // Update badge count
                        const badge = document.getElementById('unreadBadge');
                        const countEl = document.getElementById('unreadCount');
                        if (badge) {
                            let c = parseInt(badge.textContent) - 1;
                            if (c <= 0) badge.remove();
                            else badge.textContent = c;
                        }
                        if (countEl) {
                            let c = parseInt(countEl.textContent) - 1;
                            countEl.textContent = c < 0 ? 0 : c;
                        }
                    }, 500);
                }
            });
        });
    });
});
</script>

<?php include __DIR__ . '/../includes/footer.php'; ?>