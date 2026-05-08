# UniNotify – Notification Filtering System
## BSc (Hons) Computer Science – Final Year Project
**Student:** Dhiraj Gopali | P2837467
**Supervisor:** Eugene L. B Badzongoly
**Date:** January 2026

---

## 🚀 Installation Guide (XAMPP + VS Code)

### Step 1 – Copy Project Files
Copy the `notification_system` folder to your XAMPP htdocs directory:
```
C:\xampp\htdocs\notification_system\
```

### Step 2 – Start XAMPP
Open XAMPP Control Panel and start:
- ✅ Apache
- ✅ MySQL

### Step 3 – Create Database
1. Open your browser and go to: `http://localhost/phpmyadmin`
2. Click **"New"** to create a new database
3. Name it: `notification_system` and click **Create**
4. Click the **Import** tab
5. Choose the file: `notification_system/database.sql`
6. Click **Go** to import

### Step 4 – Configure Database (if needed)
Open `includes/config.php` and update if your MySQL credentials differ:
```php
define('DB_USER', 'root');   // your phpMyAdmin username
define('DB_PASS', '');       // your phpMyAdmin password (blank by default in XAMPP)
```

### Step 5 – Launch the App
Open your browser and visit:
```
http://localhost/notification_system
```

---

## 🔑 Login Credentials

| Role    | Email                          | Password  |
|---------|-------------------------------_|-----------|
| Admin   | admin@university.edu           | password  |
| Student | 48767@gmail.com  
| Student | lama@gmail.com                 | password  |
| Staff   | supervisor@university.edu      | password  |

---

## 📁 Project Structure

```
notification_system/
├── index.php                  ← Entry point (redirects)
├── login.php                  ← Login page
├── logout.php                 ← Logout handler
├── dashboard.php              ← Main dashboard
├── database.sql               ← Full database schema + seed data
|── notification_system.sql    ← My current database schema
│
├── includes/
│   ├── config.php             ← DB connection, helpers
│   ├── header.php             ← Navbar + head
│   └── footer.php             ← Footer + scripts
│
├── pages/
│   ├── notifications.php      ← Browse & filter notifications (CRUD)
│   ├── manage_notifications.php ← Admin: create/edit/delete/broadcast
│   ├── filter_rules.php       ← Admin: rule-based filter engine CRUD
│   ├── users.php              ← Admin: user management CRUD
│   └── profile.php            ← User profile & password
│
├── api/
│   └── unread_count.php       ← AJAX: unread notification count
│
├── css/
│   └── style.css              ← Full custom stylesheet
│
└── js/
    └── app.js                 ← JavaScript utilities
```

---

## ✨ Features

### Core CRUD Operations
- **Notifications** — Create, Read, Update, Delete, Filter toggle
- **Filter Rules** — Create, Edit, Delete, Enable/Disable rules
- **Users** — Add, Edit, Delete, Toggle active status

### Rule-Based Filtering Engine
The system automatically applies filter rules when notifications are created:
- **Block** — Removes notification from delivery (keyword matching)
- **Upgrade** — Increases priority (e.g. Emergency Office → Critical)
- **Downgrade** — Reduces priority (e.g. social events → Low Priority)
- **Delay** — Schedules delivery to a later time

### Priority Levels (from project contract)
- 🔴 **Critical** — Exams, emergencies, urgent deadlines
- 🟡 **Important** — Admin notices, IT maintenance
- 🔵 **General** — Library hours, regular announcements
- ⚪ **Low Priority** — Social events, promotions

- Admin view with aggregate statistics (avg fatigue, usefulness ratings)
- Prevents duplicate responses per user

### Analytics Dashboard
- Priority distribution chart (doughnut)
- Filtered vs. delivered (pie)
- Notifications over time (line chart)
- By category (horizontal bar)
- By audience & top sources

---

## 🛠 Technology Stack

| Layer      | Technology         |
|------------|--------------------|
| Server     | XAMPP (Apache)     |
| Language   | PHP 8+             |
| Database   | MySQL (phpMyAdmin) |
| Frontend   | HTML5, CSS3        |
| CSS Framework | Bootstrap 5.3  |
| Charts     | Chart.js 4.4       |
| Icons      | Bootstrap Icons    |
| Fonts      | Google Fonts (Inter) |

---

## 🔒 Security Features
- Password hashing with `password_hash()` (bcrypt)
- PDO prepared statements (SQL injection prevention)
- Session-based authentication
- Role-based access control (Admin / Student / Staff)
- Input sanitization with `htmlspecialchars`
- Audit logging for all key actions
