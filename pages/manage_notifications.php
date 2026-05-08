<?php
require_once __DIR__ . '/../includes/config.php';
requireAdminOrStaff();

$db     = getDB();
$action = clean($_GET['action'] ?? 'list');
$id     = (int)($_GET['id'] ?? 0);
$error  = '';

// ── DELETE ──────────────────────────────────────────────────
if ($action === 'delete' && $id) {
    if (!isAdmin()) {
        setFlash('danger', 'Only admins can delete notifications.');
        header('Location: ' . BASE_URL . '/pages/manage_notifications.php');
        exit();
    }
    $db->prepare("DELETE FROM notifications WHERE id = ?")->execute([$id]);
    logAction('DELETE_NOTIFICATION', 'notifications', $id);
    setFlash('success', 'Notification deleted successfully.');
    header('Location: ' . BASE_URL . '/pages/manage_notifications.php');
    exit();
}

// ── TOGGLE FILTER ────────────────────────────────────────────
if ($action === 'toggle_filter' && $id) {
    if (!isAdmin()) {
        setFlash('danger', 'Only admins can toggle filter status.');
        header('Location: ' . BASE_URL . '/pages/manage_notifications.php');
        exit();
    }
    $n = $db->prepare("SELECT is_filtered FROM notifications WHERE id = ?");
    $n->execute([$id]);
    $current = $n->fetchColumn();
    $db->prepare("UPDATE notifications SET is_filtered = ? WHERE id = ?")->execute([!$current, $id]);
    setFlash('success', 'Notification filter status updated.');
    header('Location: ' . BASE_URL . '/pages/manage_notifications.php');
    exit();
}

// ── SAVE (CREATE / UPDATE) ────────────────────────────────────
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $title         = clean($_POST['title'] ?? '');
    $message       = clean($_POST['message'] ?? '');
    $priority      = clean($_POST['priority'] ?? 'General');
    $catId         = (int)($_POST['category_id'] ?? 0) ?: null;
    $source        = clean($_POST['source'] ?? 'System');
    $audience      = clean($_POST['target_audience'] ?? 'All');
    $isActive      = isset($_POST['is_active']) ? 1 : 0;
    $specificUsers = $_POST['specific_students'] ?? [];

    if (!$title || !$message) {
        $error = 'Title and message are required.';
    } else {
        // Apply filter rules
        $rules        = $db->query("SELECT * FROM filter_rules WHERE is_active = 1")->fetchAll();
        $isFiltered   = 0;
        $filterReason = null;
        $scheduledAt  = null;  // for delay action

        foreach ($rules as $rule) {
            $match = false;
            switch ($rule['condition_type']) {
                case 'keyword':
                    $keywords = explode(',', strtolower($rule['condition_value']));
                    foreach ($keywords as $kw) {
                        if (stripos($title . ' ' . $message, trim($kw)) !== false) { $match = true; break; }
                    }
                    break;
                case 'source':
                    $match = (strtolower($source) === strtolower($rule['condition_value']));
                    break;
                case 'priority':
                    $match = ($priority === $rule['condition_value']);
                    break;
                case 'time_based':
                    // Format: "HH:MM-HH:MM" e.g. "23:00-06:00"
                    if (preg_match('/^(\d{2}:\d{2})-(\d{2}:\d{2})$/', trim($rule['condition_value']), $m)) {
                        $now      = date('H:i');
                        $start    = $m[1];
                        $end      = $m[2];
                        // Handle overnight ranges (e.g. 23:00-06:00)
                        if ($start > $end) {
                            $match = ($now >= $start || $now < $end);
                        } else {
                            $match = ($now >= $start && $now < $end);
                        }
                    }
                    break;
                case 'category':
                    $catName = '';
                    if ($catId) {
                        $catRow = $db->prepare("SELECT name FROM categories WHERE id = ?");
                        $catRow->execute([$catId]);
                        $catName = $catRow->fetchColumn() ?: '';
                    }
                    $match = (strtolower($catName) === strtolower(trim($rule['condition_value'])));
                    break;
            }

            if ($match) {
                if ($rule['action'] === 'block') {
                    $isFiltered   = 1;
                    $filterReason = 'Blocked by rule: ' . $rule['rule_name'];
                    break; // block wins, stop processing
                } elseif ($rule['action'] === 'upgrade' && $rule['action_value']) {
                    $priority = $rule['action_value'];
                } elseif ($rule['action'] === 'downgrade' && $rule['action_value']) {
                    $priority = $rule['action_value'];
                } elseif ($rule['action'] === 'delay' && $rule['action_value']) {
                    // action_value is a time like "08:00" — schedule for that time today (or tomorrow if passed)
                    $deliverTime = $rule['action_value']; // e.g. "08:00"
                    $todayDeliver = date('Y-m-d') . ' ' . $deliverTime . ':00';
                    if (strtotime($todayDeliver) <= time()) {
                        // Time already passed today — schedule for tomorrow
                        $todayDeliver = date('Y-m-d', strtotime('+1 day')) . ' ' . $deliverTime . ':00';
                    }
                    $scheduledAt  = $todayDeliver;
                    $filterReason = 'Delayed by rule: ' . $rule['rule_name'] . ' (delivers at ' . $deliverTime . ')';
                }
            }
        }

        if ($id) {
            if (!isAdmin()) {
                $error = 'Only admins can edit existing notifications.';
            } else {
                $db->prepare("UPDATE notifications SET title=?,message=?,priority=?,category_id=?,source=?,target_audience=?,is_active=?,is_filtered=?,filter_reason=? WHERE id=?")
                   ->execute([$title,$message,$priority,$catId,$source,$audience,$isActive,$isFiltered,$filterReason,$id]);
                logAction('UPDATE_NOTIFICATION', 'notifications', $id, "Updated: $title");
                setFlash('success', 'Notification updated successfully.');
                header('Location: ' . BASE_URL . '/pages/manage_notifications.php');
                exit();
            }
        } else {
            $stmt = $db->prepare("INSERT INTO notifications (title,message,priority,category_id,source,target_audience,is_active,is_filtered,filter_reason,created_by,scheduled_at) VALUES (?,?,?,?,?,?,?,?,?,?,?)");
            $stmt->execute([$title,$message,$priority,$catId,$source,$audience,$isActive,$isFiltered,$filterReason,$_SESSION['user_id'],$scheduledAt]);
            $newId = $db->lastInsertId();

            // Only deliver immediately if NOT filtered and NOT delayed
            if (!$isFiltered && !$scheduledAt) {
                if ($audience === 'Specific' && !empty($specificUsers)) {
                    foreach ($specificUsers as $uid) {
                        $db->prepare("INSERT IGNORE INTO user_notifications (user_id, notification_id) VALUES (?,?)")->execute([(int)$uid, $newId]);
                    }
                } else {
                    if ($audience === 'All')          $audience_q = "1=1";
                    elseif ($audience === 'Students') $audience_q = "role = 'student'";
                    elseif ($audience === 'Staff')    $audience_q = "role = 'staff'";
                    elseif ($audience === 'Admin')    $audience_q = "role = 'admin'";
                    else                              $audience_q = "1=1";

                    $users = $db->query("SELECT id FROM users WHERE $audience_q AND is_active=1")->fetchAll();
                    foreach ($users as $u) {
                        $db->prepare("INSERT IGNORE INTO user_notifications (user_id, notification_id) VALUES (?,?)")->execute([$u['id'], $newId]);
                    }
                }
            }

            logAction('CREATE_NOTIFICATION', 'notifications', $newId, "Created: $title | Filtered: $isFiltered | Delayed: " . ($scheduledAt ?? 'no'));

            if ($isFiltered) {
                setFlash('success', 'Notification created but was FILTERED OUT by a rule.');
            } elseif ($scheduledAt) {
                setFlash('info', '⏰ Notification DELAYED — will be delivered at ' . date('d M Y, H:i', strtotime($scheduledAt)) . '. It is hidden from students until then.');
            } else {
                setFlash('success', 'Notification broadcast successfully!');
            }
        }
        header('Location: ' . BASE_URL . '/pages/manage_notifications.php');
        exit();
    }
}

// ── LOAD EXISTING FOR EDIT ────────────────────────────────────
$editData = null;
if ($action === 'edit' && $id) {
    $stmt = $db->prepare("SELECT * FROM notifications WHERE id = ?");
    $stmt->execute([$id]);
    $editData = $stmt->fetch();
}

// ── LIST ALL ──────────────────────────────────────────────────
$notifications = $db->query("SELECT n.*, c.name AS cat_name, u.full_name AS sender
    FROM notifications n
    LEFT JOIN categories c ON n.category_id = c.id
    LEFT JOIN users u ON n.created_by = u.id
    ORDER BY n.created_at DESC")->fetchAll();

$categories = $db->query("SELECT * FROM categories ORDER BY name")->fetchAll();

// ── LOAD ALL STUDENTS ─────────────────────────────────────────
$students = $db->query("SELECT id, full_name, email FROM users WHERE role='student' AND is_active=1 ORDER BY full_name")->fetchAll();

include __DIR__ . '/../includes/header.php';
?>
<script>const BASE_URL = '<?= BASE_URL ?>';</script>

<div class="page-header d-flex justify-content-between align-items-start flex-wrap gap-3">
    <div>
        <h1><i class="bi bi-send me-2"></i>Broadcast Notifications</h1>
        <p>Create and broadcast notifications to the university community. Filter rules are applied automatically.</p>
    </div>
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#notifModal" onclick="openCreate()">
        <i class="bi bi-plus-lg me-1"></i>New Notification
    </button>
</div>

<?php if ($error): ?>
<div class="alert alert-danger"><?= $error ?></div>
<?php endif; ?>

<div class="card">
    <div class="card-header"><i class="bi bi-table me-2 text-primary"></i>All Notifications (<?= count($notifications) ?>)</div>
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Title</th>
                        <th>Priority</th>
                        <th>Category</th>
                        <th>Source</th>
                        <th>Audience</th>
                        <th>Status</th>
                        <th>Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <?php foreach ($notifications as $n): ?>
                <tr>
                    <td class="text-muted"><?= $n['id'] ?></td>
                    <td>
                        <strong><?= clean($n['title']) ?></strong>
                        <?php if ($n['filter_reason']): ?>
                        <br><small class="text-danger"><i class="bi bi-funnel me-1"></i><?= clean($n['filter_reason']) ?></small>
                        <?php endif; ?>
                    </td>
                    <td><?= priorityBadge($n['priority']) ?></td>
                    <td><?= clean($n['cat_name'] ?? '—') ?></td>
                    <td><?= clean($n['source']) ?></td>
                    <td><span class="badge bg-light text-dark"><?= $n['target_audience'] ?></span></td>
                    <td>
                        <?php if ($n['is_filtered']): ?>
                            <span class="badge bg-warning text-dark"><i class="bi bi-funnel me-1"></i>Filtered</span>
                        <?php elseif ($n['is_active']): ?>
                            <span class="badge bg-success">Active</span>
                        <?php else: ?>
                            <span class="badge bg-secondary">Inactive</span>
                        <?php endif; ?>
                    </td>
                    <td class="text-muted small"><?= date('d M Y', strtotime($n['created_at'])) ?></td>
                    <td>
                        <div class="d-flex gap-1">
                            <?php if (isAdmin()): ?>
                            <button class="btn btn-icon btn-sm btn-outline-primary" onclick="openEdit(<?= htmlspecialchars(json_encode($n), ENT_QUOTES) ?>)" title="Edit">
                                <i class="bi bi-pencil"></i>
                            </button>
                            <a href="?action=toggle_filter&id=<?= $n['id'] ?>" class="btn btn-icon btn-sm btn-outline-<?= $n['is_filtered'] ? 'success' : 'warning' ?>" title="<?= $n['is_filtered'] ? 'Unfilter' : 'Filter' ?>">
                                <i class="bi bi-funnel<?= $n['is_filtered'] ? '-fill' : '' ?>"></i>
                            </a>
                            <a href="?action=delete&id=<?= $n['id'] ?>" class="btn btn-icon btn-sm btn-outline-danger btn-delete" title="Delete">
                                <i class="bi bi-trash"></i>
                            </a>
                            <?php else: ?>
                            <span class="text-muted small">—</span>
                            <?php endif; ?>
                        </div>
                    </td>
                </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Create/Edit Modal -->
<div class="modal fade" id="notifModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="modalHeading">New Notification</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST">
                <input type="hidden" name="_id" id="formId">
                <div class="modal-body">
                    <div class="alert alert-info small py-2"><i class="bi bi-cpu me-2"></i>Filter rules are applied automatically when you save.</div>
                    <div class="row g-3">
                        <div class="col-12">
                            <label class="form-label">Title <span class="text-danger">*</span></label>
                            <input type="text" name="title" id="formTitle" class="form-control" required placeholder="Notification title…">
                        </div>
                        <div class="col-12">
                            <label class="form-label">Message <span class="text-danger">*</span></label>
                            <textarea name="message" id="formMessage" class="form-control" rows="4" required placeholder="Full notification message…"></textarea>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Priority</label>
                            <select name="priority" id="formPriority" class="form-select">
                                <option value="Critical">🔴 Critical</option>
                                <option value="Important">🟡 Important</option>
                                <option value="General" selected>🔵 General</option>
                                <option value="Low Priority">⚪ Low Priority</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Category</label>
                            <select name="category_id" id="formCat" class="form-select">
                                <option value="">— Select —</option>
                                <?php foreach ($categories as $cat): ?>
                                <option value="<?= $cat['id'] ?>"><?= clean($cat['name']) ?></option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Target Audience</label>
                            <select name="target_audience" id="formAudience" class="form-select" onchange="toggleSpecific(this.value)">
                                <option value="All">All</option>
                                <option value="Students">All Students</option>
                                <option value="Staff">Staff</option>
                                <option value="Admin">Admin</option>
                                <option value="Specific">Specific Student(s)</option>
                            </select>
                        </div>

                        <!-- Specific Students Selection -->
                        <div class="col-12" id="specificStudentsDiv" style="display:none">
                            <label class="form-label fw-semibold"><i class="bi bi-person-check me-1"></i>Select Specific Student(s)</label>
                            <div class="mb-2">
                                <input type="text" id="studentSearch" class="form-control form-control-sm" placeholder="Search student by name or email…" oninput="filterStudents()">
                            </div>
                            <div class="border rounded p-2" style="max-height:200px;overflow-y:auto;" id="studentList">
                                <?php foreach ($students as $s): ?>
                                <div class="form-check student-item" data-name="<?= strtolower($s['full_name']) ?>" data-email="<?= strtolower($s['email']) ?>">
                                    <input class="form-check-input" type="checkbox" name="specific_students[]" value="<?= $s['id'] ?>" id="student_<?= $s['id'] ?>">
                                    <label class="form-check-label" for="student_<?= $s['id'] ?>">
                                        <strong><?= clean($s['full_name']) ?></strong>
                                        <span class="text-muted small ms-1"><?= clean($s['email']) ?></span>
                                    </label>
                                </div>
                                <?php endforeach; ?>
                            </div>
                            <div class="mt-1">
                                <button type="button" class="btn btn-sm btn-outline-secondary" onclick="selectAll()">Select All</button>
                                <button type="button" class="btn btn-sm btn-outline-secondary ms-1" onclick="clearAll()">Clear All</button>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Source</label>
                            <input type="text" name="source" id="formSource" class="form-control" placeholder="e.g. Academic Registry">
                        </div>
                        <div class="col-md-6 d-flex align-items-end">
                            <div class="form-check">
                                <input type="checkbox" name="is_active" id="formActive" class="form-check-input" value="1" checked>
                                <label class="form-check-label" for="formActive">Mark as Active</label>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary"><i class="bi bi-send me-1"></i>Save & Broadcast</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function toggleSpecific(val) {
    document.getElementById('specificStudentsDiv').style.display = val === 'Specific' ? 'block' : 'none';
}

function filterStudents() {
    const q = document.getElementById('studentSearch').value.toLowerCase();
    document.querySelectorAll('.student-item').forEach(function(item) {
        const match = item.dataset.name.includes(q) || item.dataset.email.includes(q);
        item.style.display = match ? 'block' : 'none';
    });
}

function selectAll() {
    document.querySelectorAll('#studentList input[type=checkbox]').forEach(function(cb) { cb.checked = true; });
}

function clearAll() {
    document.querySelectorAll('#studentList input[type=checkbox]').forEach(function(cb) { cb.checked = false; });
}

function openCreate() {
    document.getElementById('modalHeading').textContent = 'New Notification';
    document.getElementById('formId').value    = '';
    document.getElementById('formTitle').value = '';
    document.getElementById('formMessage').value = '';
    document.getElementById('formPriority').value = 'General';
    document.getElementById('formSource').value = '';
    document.getElementById('formAudience').value = 'All';
    document.getElementById('formCat').value = '';
    document.getElementById('formActive').checked = true;
    document.getElementById('specificStudentsDiv').style.display = 'none';
    clearAll();
}

function openEdit(n) {
    document.getElementById('modalHeading').textContent = 'Edit Notification';
    document.getElementById('formId').value      = n.id;
    document.getElementById('formTitle').value   = n.title;
    document.getElementById('formMessage').value = n.message;
    document.getElementById('formPriority').value = n.priority;
    document.getElementById('formSource').value  = n.source;
    document.getElementById('formAudience').value = n.target_audience;
    document.getElementById('formCat').value     = n.category_id || '';
    document.getElementById('formActive').checked = n.is_active == 1;
    toggleSpecific(n.target_audience);
    const modal = bootstrap.Modal.getOrCreateInstance(document.getElementById('notifModal'));
    modal.show();
}

// Handle form submission with ID
document.querySelector('#notifModal form').addEventListener('submit', function() {
    const idVal = document.getElementById('formId').value;
    if (idVal) {
        const url = new URL(window.location.href);
        url.searchParams.set('action', 'edit');
        url.searchParams.set('id', idVal);
        this.action = url.toString();
    }
});
</script>

<?php include __DIR__ . '/../includes/footer.php'; ?>