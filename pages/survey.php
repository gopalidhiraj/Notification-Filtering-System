<?php
require_once __DIR__ . '/../includes/config.php';
requireLogin();

$db   = getDB();
$user = currentUser();

// Submit response
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $surveyId  = (int)($_POST['survey_id'] ?? 1);
    $freq      = clean($_POST['notif_frequency'] ?? '');
    $fatigue   = (int)($_POST['fatigue_level'] ?? 0);
    $useful    = (int)($_POST['usefulness_rating'] ?? 0);
    $preferred = clean($_POST['preferred_priority'] ?? '');
    $comments  = clean($_POST['comments'] ?? '');

    // Check duplicate
    $exists = $db->prepare("SELECT id FROM survey_responses WHERE survey_id=? AND user_id=?");
    $exists->execute([$surveyId, $user['id']]);
    if ($exists->fetchColumn()) {
        setFlash('warning', 'You have already submitted a response to this survey.');
    } else {
        $db->prepare("INSERT INTO survey_responses (survey_id,user_id,notif_frequency,fatigue_level,usefulness_rating,preferred_priority,comments) VALUES (?,?,?,?,?,?,?)")
           ->execute([$surveyId,$user['id'],$freq,$fatigue,$useful,$preferred,$comments]);
        logAction('SURVEY_SUBMIT', 'survey_responses', null, 'Survey submitted');
        setFlash('success', 'Thank you! Your response has been recorded.');
    }
    header('Location: ' . BASE_URL . '/pages/survey.php');
    exit();
}

$survey = $db->query("SELECT * FROM surveys WHERE is_active=1 LIMIT 1")->fetch();
$hasResponded = false;
if ($survey) {
    $chk = $db->prepare("SELECT id FROM survey_responses WHERE survey_id=? AND user_id=?");
    $chk->execute([$survey['id'], $user['id']]);
    $hasResponded = (bool)$chk->fetchColumn();
}

// Results for admin
$results = [];
if ($user['role'] === 'admin' && $survey) {
    $results = $db->prepare("SELECT r.*, u.full_name FROM survey_responses r LEFT JOIN users u ON r.user_id=u.id WHERE r.survey_id=? ORDER BY r.submitted_at DESC")->execute([$survey['id']]) ? null : null;
    $stmt = $db->prepare("SELECT r.*, u.full_name FROM survey_responses r LEFT JOIN users u ON r.user_id=u.id WHERE r.survey_id=? ORDER BY r.submitted_at DESC");
    $stmt->execute([$survey['id']]);
    $results = $stmt->fetchAll();

    // Averages
    $avg = $db->prepare("SELECT AVG(fatigue_level) AS avg_fatigue, AVG(usefulness_rating) AS avg_useful, COUNT(*) AS total FROM survey_responses WHERE survey_id=?");
    $avg->execute([$survey['id']]);
    $avgData = $avg->fetch();

    // Frequency distribution
    $freqDist = $db->prepare("SELECT notif_frequency, COUNT(*) as cnt FROM survey_responses WHERE survey_id=? GROUP BY notif_frequency");
    $freqDist->execute([$survey['id']]);
    $freqData = $freqDist->fetchAll();
}

include __DIR__ . '/../includes/header.php';
?>
<script>const BASE_URL = '<?= BASE_URL ?>';</script>

<div class="page-header">
    <h1><i class="bi bi-clipboard-data me-2"></i>Notification Fatigue Survey</h1>
    <p>Part of the BSc Final Year Project – your responses help evaluate the notification filtering system.</p>
</div>

<?php if (!$survey): ?>
<div class="alert alert-warning">No active survey at the moment.</div>

<?php elseif ($hasResponded && $user['role'] !== 'admin'): ?>
<div class="card survey-card text-center py-5">
    <i class="bi bi-check-circle-fill text-success fs-1 mb-3 d-block"></i>
    <h4>Response Submitted!</h4>
    <p class="text-muted">Thank you for participating in this study. Your feedback helps improve the notification filtering system.</p>
</div>

<?php elseif ($user['role'] !== 'admin'): ?>
<div class="row justify-content-center">
    <div class="col-lg-8">
        <div class="survey-card">
            <h5 class="fw-bold mb-1"><?= clean($survey['title']) ?></h5>
            <p class="text-muted small mb-4"><?= clean($survey['description']) ?></p>

            <form method="POST">
                <input type="hidden" name="survey_id" value="<?= $survey['id'] ?>">

                <!-- Q1 -->
                <div class="mb-4">
                    <label class="form-label fw-semibold">1. How often do you receive university mobile notifications?</label>
                    <div class="d-flex flex-wrap gap-2">
                        <?php foreach (['Very Often','Often','Sometimes','Rarely','Never'] as $opt): ?>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="notif_frequency" value="<?= $opt ?>" id="freq_<?= $opt ?>" required>
                            <label class="form-check-label" for="freq_<?= $opt ?>"><?= $opt ?></label>
                        </div>
                        <?php endforeach; ?>
                    </div>
                </div>

                <!-- Q2 -->
                <div class="mb-4">
                    <label class="form-label fw-semibold">2. How often do you experience notification fatigue? <span class="text-muted small">(1=Low, 5=High)</span></label>
                    <div class="d-flex gap-3">
                        <?php for ($i=1; $i<=5; $i++): ?>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="fatigue_level" value="<?= $i ?>" id="fatigue_<?= $i ?>" required>
                            <label class="form-check-label" for="fatigue_<?= $i ?>"><?= $i ?></label>
                        </div>
                        <?php endfor; ?>
                    </div>
                </div>

                <!-- Q3 -->
                <div class="mb-4">
                    <label class="form-label fw-semibold">3. How useful do you find university notifications? <span class="text-muted small">(1=Not Useful, 5=Very Useful)</span></label>
                    <div class="d-flex gap-3">
                        <?php for ($i=1; $i<=5; $i++): ?>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="usefulness_rating" value="<?= $i ?>" id="useful_<?= $i ?>" required>
                            <label class="form-check-label" for="useful_<?= $i ?>"><?= $i ?></label>
                        </div>
                        <?php endfor; ?>
                    </div>
                </div>

                <!-- Q4 -->
                <div class="mb-4">
                    <label class="form-label fw-semibold">4. Which notification priority do you prefer to receive most?</label>
                    <select name="preferred_priority" class="form-select" required>
                        <option value="">— Select —</option>
                        <option value="Critical only">Critical only (emergencies & exams)</option>
                        <option value="Critical and Important">Critical + Important</option>
                        <option value="All except Low">All except Low Priority</option>
                        <option value="All notifications">All notifications</option>
                    </select>
                </div>

                <!-- Q5 -->
                <div class="mb-4">
                    <label class="form-label fw-semibold">5. Any additional comments or suggestions?</label>
                    <textarea name="comments" class="form-control" rows="3" placeholder="Your thoughts…"></textarea>
                </div>

                <button type="submit" class="btn btn-primary px-4"><i class="bi bi-send me-2"></i>Submit Response</button>
            </form>
        </div>
    </div>
</div>

<?php else: /* Admin view */ ?>
<div class="row g-3 mb-4">
    <div class="col-md-4">
        <div class="stat-card total"><div class="stat-icon"><i class="bi bi-people"></i></div><div class="stat-value"><?= $avgData['total'] ?? 0 ?></div><div class="stat-label">Total Responses</div></div>
    </div>
    <div class="col-md-4">
        <div class="stat-card critical"><div class="stat-icon"><i class="bi bi-emoji-dizzy"></i></div><div class="stat-value"><?= number_format($avgData['avg_fatigue'] ?? 0, 1) ?>/5</div><div class="stat-label">Avg Fatigue Level</div></div>
    </div>
    <div class="col-md-4">
        <div class="stat-card general"><div class="stat-icon"><i class="bi bi-star"></i></div><div class="stat-value"><?= number_format($avgData['avg_useful'] ?? 0, 1) ?>/5</div><div class="stat-label">Avg Usefulness</div></div>
    </div>
</div>

<div class="card">
    <div class="card-header"><i class="bi bi-table me-2 text-primary"></i>Survey Responses</div>
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead><tr><th>User</th><th>Frequency</th><th>Fatigue</th><th>Usefulness</th><th>Preferred</th><th>Comments</th><th>Date</th></tr></thead>
                <tbody>
                <?php foreach ($results as $r): ?>
                <tr>
                    <td><?= clean($r['full_name'] ?? 'Anonymous') ?></td>
                    <td><?= clean($r['notif_frequency'] ?? '—') ?></td>
                    <td><div class="d-flex gap-1"><?php for($i=1;$i<=5;$i++) echo "<i class='bi bi-star".($i<=$r['fatigue_level']?'-fill text-warning':'')."'></i>"; ?></div></td>
                    <td><div class="d-flex gap-1"><?php for($i=1;$i<=5;$i++) echo "<i class='bi bi-star".($i<=$r['usefulness_rating']?'-fill text-warning':'')."'></i>"; ?></div></td>
                    <td class="small"><?= clean($r['preferred_priority'] ?? '—') ?></td>
                    <td class="small text-muted"><?= clean(substr($r['comments'] ?? '', 0, 60)) ?>…</td>
                    <td class="small text-muted"><?= date('d M Y', strtotime($r['submitted_at'])) ?></td>
                </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </div>
</div>
<?php endif; ?>

<?php include __DIR__ . '/../includes/footer.php'; ?>
