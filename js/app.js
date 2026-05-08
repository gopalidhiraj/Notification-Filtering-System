/* ============================================================
   UniNotify - Main JavaScript
   ============================================================ */

document.addEventListener('DOMContentLoaded', function () {

    // Auto-dismiss flash alerts
    const flashAlert = document.querySelector('.flash-toast');
    if (flashAlert) {
        setTimeout(() => {
            const bsAlert = bootstrap.Alert.getOrCreateInstance(flashAlert);
            bsAlert.close();
        }, 4500);
    }

    // Mark active nav link
    const currentPath = window.location.pathname;
    document.querySelectorAll('.nav-link').forEach(link => {
        if (link.getAttribute('href') && currentPath.includes(link.getAttribute('href').split('/').pop())) {
            link.classList.add('active');
        }
    });

    // Unread notification count badge
    fetchUnreadCount();

    // Confirm delete dialogs
    document.querySelectorAll('.btn-delete').forEach(btn => {
        btn.addEventListener('click', function (e) {
            if (!confirm('Are you sure you want to delete this record? This action cannot be undone.')) {
                e.preventDefault();
            }
        });
    });

    // Priority color hint on form select
    const prioritySelect = document.getElementById('priority');
    if (prioritySelect) {
        prioritySelect.addEventListener('change', function () {
            const map = { 'Critical': '#ef4444', 'Important': '#f59e0b', 'General': '#3b82f6', 'Low Priority': '#94a3b8' };
            this.style.borderColor = map[this.value] || '';
        });
    }
});

function fetchUnreadCount() {
    // If student is on the notifications page, hide badge immediately
    if (window.location.pathname.includes('notifications.php')) {
        const badge = document.querySelector('.notif-count');
        if (badge) { badge.style.display = 'none'; badge.textContent = '0'; }
        return;
    }
    fetch(BASE_URL + '/api/unread_count.php')
        .then(r => r.json())
        .then(data => {
            const badge = document.querySelector('.notif-count');
            if (!badge) return;
            if (data.count > 0) {
                badge.textContent = data.count;
                badge.style.display = 'inline-block';
            } else {
                badge.style.display = 'none';
                badge.textContent = '0';
            }
        }).catch(() => {});
}

// Utility: format date nicely
function timeAgo(dateString) {
    const date = new Date(dateString);
    const now = new Date();
    const diff = Math.floor((now - date) / 1000);
    if (diff < 60) return 'just now';
    if (diff < 3600) return Math.floor(diff / 60) + 'm ago';
    if (diff < 86400) return Math.floor(diff / 3600) + 'h ago';
    return Math.floor(diff / 86400) + 'd ago';
}

// BASE_URL injected inline from PHP

// Auto-close mobile navbar when a nav link is tapped
document.querySelectorAll('#navMain .nav-link').forEach(link => {
    link.addEventListener('click', function () {
        const navCollapse = document.getElementById('navMain');
        if (navCollapse.classList.contains('show')) {
            const toggler = document.querySelector('.navbar-toggler');
            toggler.click();
        }
    });
});