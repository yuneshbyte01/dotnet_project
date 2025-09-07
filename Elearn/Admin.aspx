<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="Elearn.AdminDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard | SkillBoost</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="CSS/Login_Singup.css" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body {
    margin: 0;
    display: flex;
    font-family: Arial, sans-serif;
    overflow-x: hidden; /* stop sideways zoom */
}

/* Sidebar */
.sidebar {
    width: 240px;
    background: #8B3DFF;
    color: #fff;
    height: 100vh;
    padding: 20px 0;
    position: fixed;
    top: 0;
    left: 0;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}

/* Title */
.sidebar h2 {
    text-align: center;
    margin-bottom: 20px;
    font-size: 20px;
    letter-spacing: 1px;
}

/* Navigation */
.nav-list {
    list-style: none;
    padding: 0;
    margin: 0;
}
.nav-list li {
    margin: 5px 0;
}
.nav-list a {
    display: block;
    padding: 14px 20px;
    margin: 5px 15px;
    text-decoration: none;
    font-size: 15px;
    font-weight: 500;
    color: #fff;
    border-radius: 6px;
    transition: all 0.3s ease;
}
.nav-list a:hover {
    background: #6b1fdc;
    transform: translateX(5px); /* slight slide effect */
}
.nav-list a.active {
    background: #fff;
    color: #8B3DFF;
    font-weight: bold;
}

/* Logout button */
.logout-btn {
    margin: 15px auto 20px;
    width: 80%;
    padding: 12px 0;
    border-radius: 6px;
    border: none;
    background: #ff4b5c;
    color: #fff;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
    text-transform: uppercase;
    transition: all 0.3s ease;
}
.logout-btn:hover {
    background: #d83445;
    transform: scale(1.05);
}


/* Main content */
.content {
    margin-left: 220px; /* match sidebar */
    padding: 20px;
    width: calc(100% - 220px); /* ✅ prevents auto-zoom */
    box-sizing: border-box;
}

/* Cards */
.cards {
    display: flex;
    flex-wrap: wrap; /* ✅ allows wrapping instead of forcing zoom */
    gap: 20px;
    margin-bottom: 20px;
}
.card {
    flex: 1 1 200px; /* ✅ responsive min width */
    background: #fff;
    padding: 20px;
    border-radius: 8px;
    text-align: center;
    box-shadow: rgba(17,17,26,0.1) 0px 1px 0px,
                rgba(17,17,26,0.1) 0px 8px 24px;
}

/* Graphs */
.graphs {
    display: flex;
    flex-wrap: wrap; /* ✅ prevents overflow */
    gap: 20px;
}
.graph-box {
    flex: 1 1 300px; /* ✅ responsive min width */
    background: #fff;
    padding: 20px;
    border-radius: 8px;
    box-shadow: rgba(17,17,26,0.1) 0px 1px 0px,
                rgba(17,17,26,0.1) 0px 8px 24px;
}

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Sidebar -->
        <div class="sidebar">
        <h2>SkillBoost Admin</h2>
        <ul class="nav-list">
        <li><a href="Admin.aspx" class="active">Dashboard</a></li>
        <li><a href="UserManagement.aspx">User Management</a></li>
        <li><a href="CourseManagement.aspx">Course Management</a></li>
        <li><a href="ClassManagement.aspx">Class Management</a></li>
        <li><a href="ExamManagement.aspx">Exam Management</a></li>
    </ul>
    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />
</div>

        <!-- Main content -->
        <div class="content">
            <h1>Admin Dashboard</h1>

            <!-- Cards with quick stats -->
            <div class="cards">
                <div class="card">
                    <h2>120</h2>
                    <p>Total Users</p>
                </div>
                <div class="card">
                    <h2>15</h2>
                    <p>Total Courses</p>
                </div>
                <div class="card">
                    <h2>8</h2>
                    <p>Total Classes</p>
                </div>
                <div class="card">
                    <h2>20</h2>
                    <p>Total Exams</p>
                </div>
            </div>

            <!-- Graphs -->
            <div class="graphs">
                <div class="graph-box">
                    <h3>User Growth</h3>
                    <canvas id="userChart"></canvas>
                </div>
                <div class="graph-box">
                    <h3>Course Enrollments</h3>
                    <canvas id="courseChart"></canvas>
                </div>
            </div>
        </div>
    </form>

    <script>
        // User Growth Chart
        const ctx1 = document.getElementById('userChart').getContext('2d');
        const userChart = new Chart(ctx1, {
            type: 'line',
            data: {
                labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May'],
                datasets: [{
                    label: 'Users',
                    data: [10, 30, 50, 70, 120],
                    borderColor: '#8B3DFF',
                    fill: false,
                    tension: 0.1
                }]
            }
        });

        // Course Enrollments Chart
        const ctx2 = document.getElementById('courseChart').getContext('2d');
        const courseChart = new Chart(ctx2, {
            type: 'bar',
            data: {
                labels: ['Web Dev', 'AI', 'Business', 'Design', 'Marketing'],
                datasets: [{
                    label: 'Enrollments',
                    data: [50, 80, 40, 30, 60],
                    backgroundColor: '#8B3DFF'
                }]
            }
        });
    </script>
</body>
</html>
