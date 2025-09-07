<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="Elearn.Admin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Usermanagement</title>
    <link rel="stylesheet" href="CSS/Login_Singup.css" />
    <style>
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
        h1 {
            text-align: center;
            color: #8B3DFF;
            margin-bottom: 25px;
            font-weight: bold;
        }
        .dashboard-wrapper {
            width: 900px;
            margin: auto;
            background: #fff;
            border-radius: 15px;
            padding: 30px;
            box-shadow: rgba(17, 17, 26, 0.1) 0px 1px 0px, rgba(17, 17, 26, 0.1) 0px 8px 24px, rgba(17, 17, 26, 0.1) 0px 16px 48px;
        }
        .Add-btn {
            display: block;
            margin: 20px auto 10px;
            padding: 10px 40px;
            border-radius: 5px;
            background: #8B3DFF;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            text-transform: uppercase;
        }
        .logout-btn:hover {

        }
        .grid-style {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0;
        }
        .grid-style th, .grid-style td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }
        .grid-style th {
            background-color: #8B3DFF;
            color: white;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
                <!-- Sidebar -->
        <div class="sidebar">
        <h2>SkillBoost Admin</h2>
        <ul class="nav-list">
        <li><a href="Admin.aspx" >Dashboard</a></li>
        <li><a href="UserManagement.aspx"class="active">User Management</a></li>
        <li><a href="CourseManagement.aspx">Course Management</a></li>
        <li><a href="ClassManagement.aspx">Class Management</a></li>
        <li><a href="ExamManagement.aspx">Exam Management</a></li>
    </ul>
    <asp:Button ID="Button1" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />
</div>
        <h1>User management</h1>
        <div class="dashboard-wrapper">
            <h1>Edit/Delete</h1>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                          DataKeyNames="id" 
                          OnRowDeleting="GridView1_RowDeleting"
                          OnRowEditing="GridView1_RowEditing"
                          OnRowUpdating="GridView1_RowUpdating"
                          OnRowCancelingEdit="GridView1_RowCancelingEdit"
                          CssClass="grid-style">
                <Columns>
                    <asp:BoundField DataField="id" HeaderText="ID" ReadOnly="True" />
                    <asp:BoundField DataField="email" HeaderText="Email" />
                    <asp:BoundField DataField="password" HeaderText="Password" />
                    <asp:BoundField DataField="usertype" HeaderText="User Type" />

                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                </Columns>
            </asp:GridView>
            <h2 style="text-align:center; color:#8B3DFF; margin-top:30px;">➕ Add New User</h2>

<table style="margin:auto; width:80%; border-spacing:15px;">
    <tr>
        <td>Email:</td>
        <td>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input" />
        </td>
    </tr>
    <tr>
        <td>Password:</td>
        <td>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="input" TextMode="Password" />
        </td>
    </tr>
    <tr>
        <td>User Type:</td>
        <td>
            <asp:DropDownList ID="ddlUserType" runat="server" CssClass="input">
                <asp:ListItem Text="Admin" Value="1"></asp:ListItem>
                <asp:ListItem Text="User" Value="2"></asp:ListItem>
            </asp:DropDownList>
        </td>
    </tr>
    <tr>
        <td colspan="2" style="text-align:center;">
            <asp:Button ID="btnAddUser" runat="server" Text="Add User" CssClass="Add-btn" OnClick="btnAddUser_Click"/>
        </td>
    </tr>
</table>

        </div>
    </form>
</body>
</html>
