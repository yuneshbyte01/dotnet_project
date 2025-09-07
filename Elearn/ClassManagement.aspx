<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ClassManagement.aspx.cs" Inherits="Elearn.ClassManagement" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Class Management | SkillBoost</title>
    <link rel="stylesheet" href="CSS/Login_Singup.css" />
    <style>
        body { margin: 0; font-family: Arial, sans-serif; display: flex; }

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
.btnLogout {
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
.btnLogout:hover {
    background: #d83445;
    transform: scale(1.05);
}

        /* Main Content */
        .content { margin-left: 240px; padding: 20px; width: calc(100% - 240px); }
        h1 { text-align: center; color: #8B3DFF; margin-bottom: 25px; font-weight: bold; }

        /* Grid */
        .grid-style { width: 100%; border-collapse: collapse; margin: 15px 0; }
        .grid-style th, .grid-style td { border: 1px solid #ddd; padding: 10px; text-align: center; }
        .grid-style th { background-color: #8B3DFF; color: white; }

        /* Form */
        .form-section {
            margin-top: 30px; padding: 20px; background: #fff; border-radius: 10px;
            box-shadow: rgba(17,17,26,0.1) 0px 1px 0px, rgba(17,17,26,0.1) 0px 8px 24px;
        }
        .form-section table { margin: auto; width: 80%; border-spacing: 15px; }
        .form-section td { padding: 8px; }
        .btn {
            background: #8B3DFF; border: none; color: #fff;
            padding: 10px 30px; border-radius: 6px; cursor: pointer; font-size: 15px;
        }
        .btn:hover { background: #6b1fdc; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Sidebar -->
        <div class="sidebar">
            <h2>SkillBoost Admin</h2>
            <ul class="nav-list">
                <li><a href="Admin.aspx">Dashboard</a></li>
                <li><a href="UserManagement.aspx">User Management</a></li>
                <li><a href="CourseManagement.aspx">Course Management</a></li>
                <li><a href="ClassManagement.aspx" class="active">Class Management</a></li>
                <li><a href="ExamManagement.aspx">Exam Management</a></li>
            </ul>
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btnLogout" OnClick="btnLogout_Click" />
        </div>

        <!-- Main Content -->
        <div class="content">
            <h1>Class Management</h1>

            <!-- Class Grid -->
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                          DataKeyNames="class_id"
                          OnRowDeleting="GridView1_RowDeleting"
                          OnRowEditing="GridView1_RowEditing"
                          OnRowUpdating="GridView1_RowUpdating"
                          OnRowCancelingEdit="GridView1_RowCancelingEdit"
                          CssClass="grid-style">
                <Columns>
                    <asp:BoundField DataField="class_id" HeaderText="ID" ReadOnly="True" />
                    <asp:BoundField DataField="class_name" HeaderText="Class Name" />
                    <asp:BoundField DataField="teacher" HeaderText="Assigned Teacher" />
                    <asp:BoundField DataField="schedule" HeaderText="Schedule" />
                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                </Columns>
            </asp:GridView>

            <!-- Add New Class -->
            <div class="form-section">
                <h2 style="text-align:center; color:#8B3DFF;">➕ Add New Class</h2>
                <table>
                    <tr>
                        <td>Class Name:</td>
                        <td><asp:TextBox ID="txtClassName" runat="server" CssClass="input" /></td>
                    </tr>
                    <tr>
                        <td>Teacher Full Name:</td>
                        <td><asp:TextBox ID="txtTeacher" runat="server" CssClass="input" /></td>
                    </tr>
                    <tr>
                        <td>Schedule:</td>
                        <td><asp:TextBox ID="txtSchedule" runat="server" CssClass="input" /></td>
                    </tr>
                    <tr>
                        <td colspan="2" style="text-align:center;">
                            <asp:Button ID="btnAddClass" runat="server" Text="Add Class" CssClass="btn" OnClick="btnAddClass_Click" />
                        </td>
                    </tr>
                </table>
            </div>
        </div>
    </form>
</body>
</html>
