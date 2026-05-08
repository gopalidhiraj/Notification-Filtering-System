<?php
require_once __DIR__ . '/../includes/config.php';
requireAdmin();

$db    = getDB();
$error = '';

// DELETE
if (isset($_GET['delete']) && (int)$_GET['delete'] !== $_SESSION['user_id']) {
    $db->prepare("DELETE FROM users WHERE id = ?")->execute([(int)$_GET['delete']]);
    logAction('DELETE_USER', 'users', (int)$_GET['delete']);
    setFlash('success', 'User deleted.');
    header('Location: ' . BASE_URL . '/pages/users.php');
    exit();
}

// TOGGLE ACTIVE
if (isset($_GET['toggle']) && (int)$_GET['toggle']) {
    $u = $db->prepare("SELECT is_active FROM users WHERE id = ?");
    $u->execute([(int)$_GET['toggle']]);
    $cur = $u->fetchColumn();
    $db->prepare("UPDATE users SET is_active = ? WHERE id = ?")->execute([!$cur, (int)$_GET['toggle']]);
    setFlash('success', 'User status updated.');
    header('Location: ' . BASE_URL . '/pages/users.php');
    exit();
}

// SAVE
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $uid        = (int)($_POST['id'] ?? 0);
    $fullName   = clean($_POST['full_name'] ?? '');
    $email      = clean($_POST['email'] ?? '');
    $role       = clean($_POST['role'] ?? 'student');
    $studentId  = clean($_POST['student_id'] ?? '');
    $programme  = clean($_POST['programme'] ?? '');
    $password   = $_POST['password'] ?? '';

    if (!$fullName || !$email) {
        $error = 'Full name and email are required.';
    } else {
        if ($uid) {
            $params = [$fullName, $email, $role, $studentId, $programme];
            $sql    = "UPDATE users SET full_name=?,email=?,role=?,student_id=?,programme=?";
            if ($password) { $sql .= ",password=?"; $params[] = password_hash($password, PASSWORD_DEFAULT); }
            $sql .= " WHERE id=?";
            $params[] = $uid;
            $db->prepare($sql)->execute($params);
            setFlash('success', 'User updated.');
        } else {
            if (!$password) { $error = 'Password is required for new users.'; }
            else {
                $db->prepare("INSERT INTO users (full_name,email,password,role,student_id,programme) VALUES (?,?,?,?,?,?)")
                   ->execute([$fullName,$email,password_hash($password,PASSWORD_DEFAULT),$role,$studentId,$programme]);
                setFlash('success', 'User created.');
            }
        }
        if (!$error) { header('Location: ' . BASE_URL . '/pages/users.php'); exit(); }
    }
}

$users = $db->query("SELECT * FROM users ORDER BY role, full_name")->fetchAll();

include __DIR__ . '/../includes/header.php';
?>
<script>const BASE_URL = '<?= BASE_URL ?>';</script>

<div class="page-header d-flex justify-content-between align-items-start flex-wrap gap-3">
    <div>
        <h1><i class="bi bi-people me-2"></i>User Management</h1>
        <p>Manage system users: admins, students, and staff.</p>
    </div>
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#userModal" onclick="openCreate()">
        <i class="bi bi-person-plus me-1"></i>Add User
    </button>
</div>

<?php if ($error): ?><div class="alert alert-danger"><?= $error ?></div><?php endif; ?>

<div class="card">
    <div class="card-header"><i class="bi bi-people me-2 text-primary"></i>All Users (<?= count($users) ?>)</div>
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead>
                    <tr>
                        <th>#</th><th>Name</th><th>Email</th><th>Role</th><th>Student ID</th><th>Programme</th><th>Status</th><th>Joined</th><th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <?php foreach ($users as $u): ?>
                <tr>
                    <td class="text-muted"><?= $u['id'] ?></td>
                    <td>
                        <div class="d-flex align-items-center gap-2">
                            <div class="avatar-mini" style="background:#4f46e5;color:#fff;width:34px;height:34px;font-size:14px;">
                                <?= strtoupper(substr($u['full_name'],0,1)) ?>
                            </div>
                            <strong><?= clean($u['full_name']) ?></strong>
                        </div>
                    </td>
                    <td><?= clean($u['email']) ?></td>
                    <td>
                        <span class="badge <?= $u['role']==='admin'?'bg-danger':($u['role']==='staff'?'bg-primary':'bg-secondary') ?>">
                            <?= ucfirst($u['role']) ?>
                        </span>
                    </td>
                    <td><?= clean($u['student_id'] ?? '—') ?></td>
                    <td class="small text-muted"><?= clean($u['programme'] ?? '—') ?></td>
                    <td>
                        <span class="badge <?= $u['is_active']?'bg-success':'bg-secondary' ?>">
                            <?= $u['is_active']?'Active':'Inactive' ?>
                        </span>
                    </td>
                    <td class="text-muted small"><?= date('d M Y', strtotime($u['created_at'])) ?></td>
                    <td>
                        <div class="d-flex gap-1">
                            <button class="btn btn-icon btn-sm btn-outline-primary" onclick="openEdit(<?= htmlspecialchars(json_encode($u), ENT_QUOTES) ?>)"><i class="bi bi-pencil"></i></button>
                            <?php if ($u['id'] != $_SESSION['user_id']): ?>
                            <a href="?toggle=<?= $u['id'] ?>" class="btn btn-icon btn-sm btn-outline-<?= $u['is_active']?'warning':'success' ?>" title="Toggle">
                                <i class="bi bi-<?= $u['is_active']?'pause':'play' ?>-circle"></i>
                            </a>
                            <a href="?delete=<?= $u['id'] ?>" class="btn btn-icon btn-sm btn-outline-danger btn-delete"><i class="bi bi-trash"></i></a>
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

<!-- User Modal -->
<div class="modal fade" id="userModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0 shadow">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="userModalTitle">Add New User</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST">
                <input type="hidden" name="id" id="userId">
                <div class="modal-body">
                    <div class="row g-3">
                        <div class="col-md-6"><label class="form-label">Full Name *</label><input type="text" name="full_name" id="uName" class="form-control" required></div>
                        <div class="col-md-6"><label class="form-label">Email *</label><input type="email" name="email" id="uEmail" class="form-control" required></div>
                        <div class="col-md-4">
                            <label class="form-label">Role</label>
                            <select name="role" id="uRole" class="form-select">
                                <option value="student">Student</option>
                                <option value="staff">Staff</option>
                                <option value="admin">Admin</option>
                            </select>
                        </div>
                        <div class="col-md-4"><label class="form-label">Student ID</label><input type="text" name="student_id" id="uStudId" class="form-control" placeholder="e.g. P2837467"></div>
                        <div class="col-md-4"><label class="form-label">Password <span id="pwdHint" class="text-muted small">(required for new)</span></label><input type="password" name="password" id="uPwd" class="form-control"></div>
                        <div class="col-12"><label class="form-label">Programme</label><input type="text" name="programme" id="uProg" class="form-control" placeholder="e.g. BSc (Hons) Computer Science"></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary"><i class="bi bi-save me-1"></i>Save User</button>
                </div>
            </form>
        </div>
    </div>
</div>
<script>
function openCreate() {
    document.getElementById('userModalTitle').textContent = 'Add New User';
    ['userId','uName','uEmail','uStudId','uPwd','uProg'].forEach(id => document.getElementById(id).value = '');
    document.getElementById('uRole').value = 'student';
    document.getElementById('pwdHint').textContent = '(required)';
}
function openEdit(u) {
    document.getElementById('userModalTitle').textContent = 'Edit User';
    document.getElementById('userId').value  = u.id;
    document.getElementById('uName').value   = u.full_name;
    document.getElementById('uEmail').value  = u.email;
    document.getElementById('uRole').value   = u.role;
    document.getElementById('uStudId').value = u.student_id || '';
    document.getElementById('uProg').value   = u.programme || '';
    document.getElementById('uPwd').value    = '';
    document.getElementById('pwdHint').textContent = '(leave blank to keep)';
    bootstrap.Modal.getOrCreateInstance(document.getElementById('userModal')).show();
}
</script>
<?php include __DIR__ . '/../includes/footer.php'; ?>
