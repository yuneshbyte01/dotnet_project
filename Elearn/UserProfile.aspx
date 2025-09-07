<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UserProfile.aspx.cs" Inherits="Elearn.UserProfile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Profile - TrueLearn</title>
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
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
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
        .logout-btn:hover { background: #c0392b; }

        /* Main Content */
        .content {
            margin-left: 240px;
            padding: 40px;
            width: calc(100% - 240px);
            display: flex;
            justify-content: center;
        }
        .box {
            background: white;
            padding: 30px;
            width: 80%;
            max-width: 900px;
            border-radius: 12px;
            box-shadow: 0px 5px 18px rgba(0,0,0,0.1);
            text-align: center;
        }
        h2 { color: #6b1fdc; margin-bottom: 20px; }

        .form-group { margin: 15px 0; text-align: left; }
        label { font-weight: 600; display: block; margin-bottom: 6px; }
        input[type="text"], input[type="password"], input[type="file"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            margin-top: 10px;
        }
        .btn-save { background: #2ecc71; color: white; }
        .btn-change { background: #3498db; color: white; }
        .profile-img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            margin-bottom: 15px;
            border: 3px solid #6b1fdc;
        }
    </style>
</head>
<body>
    <form id="formProfile" runat="server">

        <!-- Sidebar -->
        <div class="sidebar">
            <div class="nav-links">
                <h2>Skill Boost</h2>
                <a href="Home.aspx">Dashboard</a>
                <a href="MyCourses.aspx">My Courses</a>
                <a href="CourseDetails.aspx">Course Details</a>
                <a href="Quiz.aspx">Quiz</a>
                <a href="Certificate.aspx">Certificate</a>
                <a href="UserProfile.aspx" class="active">Profile</a>
            </div>
            <asp:Button ID="btnLogout" runat="server" CssClass="logout-btn" Text="LOGOUT" OnClick="btnLogout_Click" />
        </div>

        <!-- Main Content -->
        <div class="content">
            <div class="box">
                <h2>My Profile</h2>

                <!-- Profile Picture -->
                <div class="form-group" style="text-align:center;">
                    <asp:Image ID="imgProfile" runat="server" CssClass="profile-img" />
                    <br />
                    <asp:FileUpload ID="fuProfilePic" runat="server" />
                    <asp:Button ID="btnUploadPic" runat="server" Text="Upload Picture" CssClass="btn btn-save" OnClick="btnUploadPic_Click" />
                </div>

                <!-- Name -->
                <div class="form-group">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                </div>

                <!-- Attendance (Read-only) -->
                <div class="form-group">
                    <label>Attendance (%)</label>
                    <asp:TextBox ID="txtAttendance" runat="server" ReadOnly="true"></asp:TextBox>
                </div>

                <!-- Change Password -->
                <h3 style="margin-top:30px; color:#6b1fdc;">Change Password</h3>
                <div class="form-group">
                    <label>Current Password</label>
                    <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>New Password</label>
                    <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Confirm New Password</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"></asp:TextBox>
                </div>

                <!-- Buttons -->
                <asp:Button ID="btnSaveProfile" runat="server" Text="Save Profile" CssClass="btn btn-save" OnClick="btnSaveProfile_Click" />
                <asp:Button ID="btnChangePassword" runat="server" Text="Change Password" CssClass="btn btn-change" OnClick="btnChangePassword_Click" />
            </div>
        </div>

    </form>
</body>
</html>
