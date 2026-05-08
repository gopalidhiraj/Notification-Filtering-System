<?php
require_once __DIR__ . '/../includes/config.php';
requireAdmin();

$db = getDB();
$error = '';

// DELETE
if (isset($_GET['delete']) && (int)$_GET['delete']) {
    $db->prepare("DELETE FROM filter_rules WHERE id = ?")->execute([(int)$_GET['delete']]);
    logAction('DELETE_RULE', 'filter_rules', (int)$_GET['delete']);
    setFlash('success', 'Filter rule deleted.');
    header('Location: ' . BASE_URL . '/pages/filter_rules.php');
    exit();
}

// TOGGLE
if (isset($_GET['toggle']) && (int)$_GET['toggle']) {
    $rule = $db->prepare("SELECT is_active FROM filter_rules WHERE id = ?");
    $rule->execute([(int)$_GET['toggle']]);
    $current = $rule->fetchColumn();
    $db->prepare("UPDATE filter_rules SET is_active = ? WHERE id = ?")->execute([!$current, (int)$_GET['toggle']]);
    setFlash('success', 'Rule status toggled.');
    header('Location: ' . BASE_URL . '/pages/filter_rules.php');
    exit();
}

// SAVE
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $ruleId    = (int)($_POST['id'] ?? 0);
    $name      = clean($_POST['rule_name'] ?? '');
    $desc      = clean($_POST['description'] ?? '');
    $condType  = clean($_POST['condition_type'] ?? '');
    $condVal   = clean($_POST['condition_value'] ?? '');
    $action    = clean($_POST['action'] ?? '');
    $actionVal = clean($_POST['action_value'] ?? '');

    if (!$name || !$condType || !$condVal || !$action) {
        $error = 'All required fields must be filled.';
    } else {
        if ($ruleId) {
            $db->prepare("UPDATE filter_rules SET rule_name=?,description=?,condition_type=?,condition_value=?,action=?,action_value=? WHERE id=?")
               ->execute([$name,$desc,$condType,$condVal,$action,$actionVal,$ruleId]);
            setFlash('success', 'Rule updated.');
        } else {
            $db->prepare("INSERT INTO filter_rules (rule_name,description,condition_type,condition_value,action,action_value,created_by) VALUES (?,?,?,?,?,?,?)")
               ->execute([$name,$desc,$condType,$condVal,$action,$actionVal,$_SESSION['user_id']]);
            setFlash('success', 'New filter rule created.');
        }
        header('Location: ' . BASE_URL . '/pages/filter_rules.php');
        exit();
    }
}

$rules = $db->query("SELECT r.*, u.full_name AS creator FROM filter_rules r LEFT JOIN users u ON r.created_by = u.id ORDER BY r.created_at DESC")->fetchAll();

$actionIcons = ['block'=>'bi-slash-circle','downgrade'=>'bi-arrow-down-circle','upgrade'=>'bi-arrow-up-circle','delay'=>'bi-clock'];

include __DIR__ . '/../includes/header.php';
?>
<script>const BASE_URL = '<?= BASE_URL ?>';</script>

<div class="page-header d-flex justify-content-between align-items-start flex-wrap gap-3">
    <div>
        <h1><i class="bi bi-funnel me-2"></i>Filter Rules Engine</h1>
        <p>Define rules to block, upgrade, downgrade, or delay notifications based on keywords, source, priority, or timing.</p>
    </div>
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#ruleModal" onclick="openCreate()">
        <i class="bi bi-plus-lg me-1"></i>New Rule
    </button>
</div>

<?php if ($error): ?>
<div class="alert alert-danger"><?= $error ?></div>
<?php endif; ?>

<!-- Rules Grid -->
<?php if (empty($rules)): ?>
<div class="text-center py-5 text-muted">
    <i class="bi bi-funnel fs-1 d-block mb-3 opacity-25"></i>
    <h5>No filter rules yet</h5>
    <p class="small">Create your first rule to start filtering notifications.</p>
</div>
<?php else: ?>
<?php foreach ($rules as $r): ?>
<div class="rule-card">
    <div class="rule-icon <?= $r['is_active'] ? '' : 'opacity-50' ?>">
        <i class="bi <?= $actionIcons[$r['action']] ?? 'bi-gear' ?>"></i>
    </div>
    <div class="rule-info">
        <div class="d-flex align-items-center gap-2 mb-1 flex-wrap">
            <span class="rule-name"><?= clean($r['rule_name']) ?></span>
            <?php if (!$r['is_active']): ?>
                <span class="badge bg-secondary">Inactive</span>
            <?php endif; ?>
        </div>
        <div class="rule-desc"><?= clean($r['description'] ?: '—') ?></div>
        <div class="mt-1 small text-muted">
            Condition: <strong><?= $r['condition_type'] ?></strong> → <code><?= clean($r['condition_value']) ?></code>
            &bull; Created by: <?= clean($r['creator']) ?>
        </div>
    </div>
    <div class="d-flex align-items-center gap-2 flex-shrink-0 flex-wrap">
        <span class="rule-action-badge action-<?= $r['action'] ?>">
            <?= ucfirst($r['action']) ?><?= $r['action_value'] ? ': ' . clean($r['action_value']) : '' ?>
        </span>
        <button class="btn btn-icon btn-sm btn-outline-primary" onclick="openEdit(<?= htmlspecialchars(json_encode($r), ENT_QUOTES) ?>)" title="Edit">
            <i class="bi bi-pencil"></i>
        </button>
        <a href="?toggle=<?= $r['id'] ?>" class="btn btn-icon btn-sm btn-outline-<?= $r['is_active'] ? 'warning' : 'success' ?>" title="<?= $r['is_active'] ? 'Disable' : 'Enable' ?>">
            <i class="bi bi-<?= $r['is_active'] ? 'pause' : 'play' ?>-circle"></i>
        </a>
        <a href="?delete=<?= $r['id'] ?>" class="btn btn-icon btn-sm btn-outline-danger btn-delete" title="Delete">
            <i class="bi bi-trash"></i>
        </a>
    </div>
</div>
<?php endforeach; ?>
<?php endif; ?>

<!-- Rule Modal -->
<div class="modal fade" id="ruleModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0 shadow">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="ruleModalTitle">New Filter Rule</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST">
                <input type="hidden" name="id" id="ruleId">
                <div class="modal-body">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label">Rule Name <span class="text-danger">*</span></label>
                            <input type="text" name="rule_name" id="rName" class="form-control" required placeholder="e.g. Block Promotional Alerts">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Description</label>
                            <input type="text" name="description" id="rDesc" class="form-control" placeholder="Short explanation…">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Condition Type <span class="text-danger">*</span></label>
                            <select name="condition_type" id="rCondType" class="form-select" required>
                                <option value="keyword">Keyword Match</option>
                                <option value="source">Source</option>
                                <option value="priority">Priority Level</option>
                                <option value="time_based">Time-Based</option>
                                <option value="category">Category</option>
                            </select>
                        </div>
                        <div class="col-md-8">
                            <label class="form-label">Condition Value <span class="text-danger">*</span></label>
                            <input type="text" name="condition_value" id="rCondVal" class="form-control" required placeholder="e.g. promo,discount,sale (comma-separated for keywords)">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Action <span class="text-danger">*</span></label>
                            <select name="action" id="rAction" class="form-select" required onchange="updateActionHint(this.value)">
                                <option value="block">Block (filter out)</option>
                                <option value="downgrade">Downgrade Priority</option>
                                <option value="upgrade">Upgrade Priority</option>
                                <option value="delay">Delay Until</option>
                            </select>
                        </div>
                        <div class="col-md-8">
                            <label class="form-label">Action Value <span class="text-muted" id="actionHint">(optional)</span></label>
                            <input type="text" name="action_value" id="rActionVal" class="form-control" placeholder="e.g. Low Priority / Critical / 08:00">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary"><i class="bi bi-save me-1"></i>Save Rule</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function openCreate() {
    document.getElementById('ruleModalTitle').textContent = 'New Filter Rule';
    ['ruleId','rName','rDesc','rCondVal','rActionVal'].forEach(id => document.getElementById(id).value = '');
    document.getElementById('rCondType').value = 'keyword';
    document.getElementById('rAction').value = 'block';
}
function openEdit(r) {
    document.getElementById('ruleModalTitle').textContent = 'Edit Rule';
    document.getElementById('ruleId').value    = r.id;
    document.getElementById('rName').value     = r.rule_name;
    document.getElementById('rDesc').value     = r.description || '';
    document.getElementById('rCondType').value = r.condition_type;
    document.getElementById('rCondVal').value  = r.condition_value;
    document.getElementById('rAction').value   = r.action;
    document.getElementById('rActionVal').value= r.action_value || '';
    bootstrap.Modal.getOrCreateInstance(document.getElementById('ruleModal')).show();
}
function updateActionHint(val) {
    const hints = {
        block: '(no value needed)', downgrade: 'New priority: e.g. Low Priority',
        upgrade: 'New priority: e.g. Critical', delay: 'Time to send: e.g. 08:00'
    };
    document.getElementById('actionHint').textContent = hints[val] || '';
}
</script>

<?php include __DIR__ . '/../includes/footer.php'; ?>
