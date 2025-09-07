<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CourseDetails.aspx.cs" Inherits="Elearn.CourseDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Course Details - TrueLearn</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f4f6f9;
            display: flex;
        }
        .sidebar {
            width: 240px;
            height: 100vh;
            background: #f4f6f9;
            display: flex;
            flex-direction: column;
            justify-content: space-around;
            padding: 20px 10px;
            position: fixed;
            text-align: left;
            left: 0;
            top: 0;
            box-shadow: 2px 0px 8px rgba(0,0,0,0.15); /* Drop Shadow Added */
        }
        .nav-links {
            display: flex;
            flex-direction: column;
            margin-top: 50px;
        }
        .nav-links a {
            text-decoration: none;
            color: #8e44ff;
            font-size: 16px;
            padding: 12px;
            border-radius: 8px;
            margin: 6px 0;
            text-align: left;
            transition: 0.3s;
        }
        .nav-links a:hover, .nav-links a.active {
            background: #6b1fdc;
            color: floralwhite;
            font-weight: bold;
        }
        .logout-btn {
            text-align: center;
            background: #e74c3c;
            color: white;
            padding: 12px;
            border-radius: 8px;
            font-weight: bold;
            text-decoration: none;
            transition: 0.3s;
        }
        .logout-btn:hover {
            background: #c0392b;
        }
        .main-content {
            margin-left: 260px;
            padding: 30px;
            width: calc(100% - 260px);
        }
        h2 {
            color: #2c3e50;
            margin-bottom: 15px;
        }
        .grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        .grid th, .grid td {
            padding: 10px;
            border: 1px solid #ddd;
        }
        .grid th {
            background: #8e44ff;
            color: white;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <!-- Sidebar -->
        <div class="sidebar">
            <div class="nav-links">
                <h2>Skill Boost</h2>
                <a href="Home.aspx">Dashboard</a>
                <a href="MyCourses.aspx">My Courses</a>
                <a href="CourseDetails.aspx" class="active">Course Details</a>
                <a href="Quiz.aspx">Quiz</a>
                <a href="Certificate.aspx">Certificate</a>
                <a href="UserProfile.aspx">Profile</a>
            </div>
            <asp:Button ID="btnLogout" runat="server" CssClass="logout-btn" Text="LOGOUT" OnClick="btnLogout_Click" />
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <h2>Available Courses</h2>
            <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
            <asp:GridView ID="gvCourseDetails" runat="server" CssClass="grid" AutoGenerateColumns="False" DataKeyNames="course_id" OnRowCommand="gvCourseDetails_RowCommand">
                <Columns>
                    <asp:BoundField DataField="course_name" HeaderText="Course Name" />
                    <asp:BoundField DataField="course_description" HeaderText="Description" />
                    <asp:BoundField DataField="course_duration" HeaderText="Duration" />
                    <asp:ButtonField Text="Enroll" CommandName="Enroll" ButtonType="Button" />
                </Columns>
            </asp:GridView>
        </div>

    </form>
</body>
</html>
