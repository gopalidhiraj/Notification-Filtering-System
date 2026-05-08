<?php
require_once __DIR__ . '/../includes/config.php';
requireLogin();

$db   = getDB();
$user = currentUser();

// Charts data
$byPriority  = $db->query("SELECT priority, COUNT(*) as cnt FROM notifications GROUP BY priority")->fetchAll();
$byCategory  = $db->query("SELECT c.name, COUNT(n.id) as cnt FROM notifications n LEFT JOIN categories c ON n.category_id=c.id GROUP BY c.name ORDER BY cnt DESC LIMIT 6")->fetchAll();
$filtered    = $db->query("SELECT is_filtered, COUNT(*) as cnt FROM notifications GROUP BY is_filtered")->fetchAll();
$byMonth     = $db->query("SELECT DATE_FORMAT(created_at,'%b %Y') as month, COUNT(*) as cnt FROM notifications GROUP BY DATE_FORMAT(created_at,'%Y-%m') ORDER BY created_at ASC LIMIT 12")->fetchAll();
$byAudience  = $db->query("SELECT target_audience, COUNT(*) as cnt FROM notifications GROUP BY target_audience")->fetchAll();
$topSources  = $db->query("SELECT source, COUNT(*) as cnt FROM notifications GROUP BY source ORDER BY cnt DESC LIMIT 5")->fetchAll();

include __DIR__ . '/../includes/header.php';
?>
<script>const BASE_URL = '<?= BASE_URL ?>';</script>

<div class="page-header">
    <h1><i class="bi bi-bar-chart-line me-2"></i>Analytics & Insights</h1>
    <p>Visualize notification data and evaluate the filtering system's performance.</p>
</div>

<div class="row g-3 mb-4">
    <div class="col-md-6"><div class="stat-card total h-100"><div class="stat-icon"><i class="bi bi-bell"></i></div><div class="stat-value"><?= $db->query("SELECT COUNT(*) FROM notifications")->fetchColumn() ?></div><div class="stat-label">Total Notifications</div></div></div>
    <div class="col-md-6"><div class="stat-card filtered h-100"><div class="stat-icon"><i class="bi bi-funnel"></i></div><div class="stat-value"><?= $db->query("SELECT COUNT(*) FROM notifications WHERE is_filtered=1")->fetchColumn() ?></div><div class="stat-label">Filtered Out</div></div></div>
</div>

<div class="row g-3 mb-3">
    <!-- Priority Distribution -->
    <div class="col-lg-4">
        <div class="card h-100">
            <div class="card-header"><i class="bi bi-pie-chart me-2 text-primary"></i>Priority Distribution</div>
            <div class="card-body"><div class="chart-container"><canvas id="chartPriority"></canvas></div></div>
        </div>
    </div>
    <!-- Filtered vs Delivered -->
    <div class="col-lg-4">
        <div class="card h-100">
            <div class="card-header"><i class="bi bi-funnel me-2 text-primary"></i>Filtered vs Delivered</div>
            <div class="card-body"><div class="chart-container"><canvas id="chartFiltered"></canvas></div></div>
        </div>
    </div>
    <!-- Audience -->
    <div class="col-lg-4">
        <div class="card h-100">
            <div class="card-header"><i class="bi bi-people me-2 text-primary"></i>By Target Audience</div>
            <div class="card-body"><div class="chart-container"><canvas id="chartAudience"></canvas></div></div>
        </div>
    </div>
</div>

<div class="row g-3 mb-3">
    <!-- Notifications Over Time -->
    <div class="col-lg-8">
        <div class="card h-100">
            <div class="card-header"><i class="bi bi-graph-up me-2 text-primary"></i>Notifications Over Time</div>
            <div class="card-body"><div class="chart-container"><canvas id="chartTime"></canvas></div></div>
        </div>
    </div>
    <!-- Top Sources -->
    <div class="col-lg-4">
        <div class="card h-100">
            <div class="card-header"><i class="bi bi-building me-2 text-primary"></i>Top Sources</div>
            <div class="card-body">
                <?php foreach ($topSources as $i => $s): ?>
                <div class="mb-3">
                    <div class="d-flex justify-content-between mb-1">
                        <span class="small fw-medium"><?= clean($s['name'] ?? 'Unknown') ?></span>
                        <span class="small text-muted"><?= $s['cnt'] ?></span>
                    </div>
                    <div class="progress" style="height:6px">
                        <div class="progress-bar" style="width:<?= ($topSources[0]['cnt'] ? round($s['cnt']/$topSources[0]['cnt']*100) : 0) ?>%;background:<?= ['#4f46e5','#3b82f6','#10b981','#f59e0b','#ef4444'][$i] ?>"></div>
                    </div>
                </div>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
</div>

<!-- Category Breakdown -->
<div class="card">
    <div class="card-header"><i class="bi bi-tags me-2 text-primary"></i>Notifications by Category</div>
    <div class="card-body"><div class="chart-container" style="height:200px"><canvas id="chartCategory"></canvas></div></div>
</div>

<script>
const priorityLabels = <?= json_encode(array_column($byPriority, 'priority')) ?>;
const priorityData   = <?= json_encode(array_column($byPriority, 'cnt')) ?>;
const filteredLabels = ['Delivered', 'Filtered Out'];
const filteredData   = [
    <?= array_sum(array_column(array_filter($filtered, fn($f) => $f['is_filtered']==0), 'cnt')) ?>,
    <?= array_sum(array_column(array_filter($filtered, fn($f) => $f['is_filtered']==1), 'cnt')) ?>
];
const audienceLabels = <?= json_encode(array_column($byAudience, 'target_audience')) ?>;
const audienceData   = <?= json_encode(array_column($byAudience, 'cnt')) ?>;
const timeLabels     = <?= json_encode(array_column($byMonth, 'month')) ?>;
const timeData       = <?= json_encode(array_column($byMonth, 'cnt')) ?>;
const catLabels      = <?= json_encode(array_column($byCategory, 'name')) ?>;
const catData        = <?= json_encode(array_column($byCategory, 'cnt')) ?>;

const COLORS = ['#ef4444','#f59e0b','#3b82f6','#94a3b8','#10b981','#8b5cf6'];

new Chart(document.getElementById('chartPriority'), {
    type: 'doughnut',
    data: { labels: priorityLabels, datasets: [{ data: priorityData, backgroundColor: COLORS, borderWidth: 2 }] },
    options: { responsive:true, maintainAspectRatio:false, plugins: { legend: { position:'bottom' } } }
});

new Chart(document.getElementById('chartFiltered'), {
    type: 'pie',
    data: { labels: filteredLabels, datasets: [{ data: filteredData, backgroundColor: ['#10b981','#ef4444'], borderWidth: 2 }] },
    options: { responsive:true, maintainAspectRatio:false, plugins: { legend: { position:'bottom' } } }
});

new Chart(document.getElementById('chartAudience'), {
    type: 'bar',
    data: { labels: audienceLabels, datasets: [{ label:'Count', data: audienceData, backgroundColor: COLORS }] },
    options: { responsive:true, maintainAspectRatio:false, plugins:{legend:{display:false}}, scales:{y:{beginAtZero:true}} }
});

new Chart(document.getElementById('chartTime'), {
    type: 'line',
    data: { labels: timeLabels, datasets: [{ label:'Notifications', data: timeData, fill: true, tension: 0.4, backgroundColor:'rgba(79,70,229,0.1)', borderColor:'#4f46e5' }] },
    options: { responsive:true, maintainAspectRatio:false, plugins:{legend:{display:false}}, scales:{y:{beginAtZero:true}} }
});

new Chart(document.getElementById('chartCategory'), {
    type: 'bar',
    data: { labels: catLabels, datasets: [{ label:'Notifications', data: catData, backgroundColor: COLORS }] },
    options: { responsive:true, maintainAspectRatio:false, indexAxis:'y', plugins:{legend:{display:false}}, scales:{x:{beginAtZero:true}} }
});
</script>

<?php include __DIR__ . '/../includes/footer.php'; ?>
