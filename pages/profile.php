<?php
require_once __DIR__ . '/../includes/config.php';
requireLogin();

$db   = getDB();
$user = currentUser();

$stmt = $db->prepare("SELECT * FROM users WHERE id = ?");
$stmt->execute([$user['id']]);
$profile = $stmt->fetch();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $fullName   = clean($_POST['full_name'] ?? '');
    $email      = clean($_POST['email'] ?? '');
    $programme  = clean($_POST['programme'] ?? '');
    $newPwd     = $_POST['new_password'] ?? '';
    $confirmPwd = $_POST['confirm_password'] ?? '';

    $error = '';
    if (!$fullName || !$email) $error = 'Name and email are required.';
    if ($newPwd && $newPwd !== $confirmPwd) $error = 'Passwords do not match.';

    if (!$error) {
        $params = [$fullName, $email, $programme];
        $sql = "UPDATE users SET full_name=?,email=?,programme=?";
        if ($newPwd) { $sql .= ",password=?"; $params[] = password_hash($newPwd, PASSWORD_DEFAULT); }
        $sql .= " WHERE id=?";
        $params[] = $user['id'];
        $db->prepare($sql)->execute($params);
        $_SESSION['user_name']  = $fullName;
        $_SESSION['user_email'] = $email;
        setFlash('success', 'Profile updated successfully.');
        header('Location: ' . BASE_URL . '/pages/profile.php');
        exit();
    }
    setFlash('error', $error);
}

$myNotifs = $db->prepare("SELECT COUNT(*) FROM user_notifications WHERE user_id=?")->execute([$user['id']]) ? 0 : 0;
$stmt2 = $db->prepare("SELECT COUNT(*) FROM user_notifications WHERE user_id=?"); $stmt2->execute([$user['id']]); $totalDelivered = $stmt2->fetchColumn();
$stmt3 = $db->prepare("SELECT COUNT(*) FROM user_notifications WHERE user_id=? AND is_read=1"); $stmt3->execute([$user['id']]); $totalRead = $stmt3->fetchColumn();

include __DIR__ . '/../includes/header.php';
?>
<script>const BASE_URL = '<?= BASE_URL ?>';</script>

<div class="page-header"><h1><i class="bi bi-person-circle me-2"></i>My Profile</h1><p>Manage your account details and password.</p></div>

<div class="row g-3">
    <div class="col-md-4">
        <div class="card text-center p-4">
            <div style="width:80px;height:80px;background:linear-gradient(135deg,#4f46e5,#7c3aed);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:32px;color:#fff;font-weight:700;margin:0 auto 16px;">
                <?= strtoupper(substr($profile['full_name'],0,1)) ?>
            </div>
            <h5 class="fw-bold"><?= clean($profile['full_name']) ?></h5>
            <p class="text-muted small"><?= clean($profile['email']) ?></p>
            <span class="badge <?= $profile['role']==='admin'?'bg-danger':($profile['role']==='staff'?'bg-primary':'bg-secondary') ?> mb-3"><?= ucfirst($profile['role']) ?></span>
            <?php if ($profile['student_id']): ?>
            <p class="small text-muted mb-1">Student ID: <strong><?= clean($profile['student_id']) ?></strong></p>
            <?php endif; ?>
            <?php if ($profile['programme']): ?>
            <p class="small text-muted mb-0"><?= clean($profile['programme']) ?></p>
            <?php endif; ?>
            <hr>
            <div class="row g-2 text-center">
                <div class="col-6"><div class="fw-bold text-primary"><?= $totalDelivered ?></div><div class="small text-muted">Delivered</div></div>
                <div class="col-6"><div class="fw-bold text-success"><?= $totalRead ?></div><div class="small text-muted">Read</div></div>
            </div>
        </div>
    </div>
    <div class="col-md-8">
        <div class="card">
            <div class="card-header"><i class="bi bi-pencil me-2 text-primary"></i>Edit Profile</div>
            <div class="card-body">
                <form method="POST">
                    <div class="row g-3">
                        <div class="col-md-6"><label class="form-label">Full Name *</label><input type="text" name="full_name" class="form-control" value="<?= clean($profile['full_name']) ?>" required></div>
                        <div class="col-md-6"><label class="form-label">Email *</label><input type="email" name="email" class="form-control" value="<?= clean($profile['email']) ?>" required></div>
                        <div class="col-12"><label class="form-label">Programme</label><input type="text" name="programme" class="form-control" value="<?= clean($profile['programme'] ?? '') ?>"></div>
                        <div class="col-md-6"><label class="form-label">New Password <span class="text-muted small">(leave blank to keep)</span></label><input type="password" name="new_password" class="form-control"></div>
                        <div class="col-md-6"><label class="form-label">Confirm Password</label><input type="password" name="confirm_password" class="form-control"></div>
                        <div class="col-12"><button type="submit" class="btn btn-primary"><i class="bi bi-save me-2"></i>Save Changes</button></div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<?php include __DIR__ . '/../includes/footer.php'; ?>
