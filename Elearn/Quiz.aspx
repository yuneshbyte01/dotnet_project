<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Quiz.aspx.cs" Inherits="Elearn.Quiz" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quiz - TrueLearn</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f4f6f9;
            display: flex;
        }
        /* Sidebar */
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
        }
        .game-area {
            margin-top: 20px;
            padding: 20px;
            background: #fff;
            border-radius: 10px;
            border: 1px solid #ddd;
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
        <a href="CourseDetails.aspx">Course Details</a>
        <a href="Quiz.aspx" class="active">Quiz</a>
        <a href="Certificate.aspx">Certificate</a>
        <a href="UserProfile.aspx">Profile</a>
        </div>
        <asp:Button ID="Button1" runat="server" CssClass="logout-btn" Text="LOGOUT" OnClick="btnLogout_Click" />
    </div>

        <!-- Main Content -->
        <div class="main-content">
            <h2>Quiz & Games</h2>

            <asp:DropDownList ID="ddlQuizType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlQuizType_SelectedIndexChanged">
                <asp:ListItem Text="-- Select Quiz/Game --" Value=""></asp:ListItem>
                <asp:ListItem Text="MCQ Quiz" Value="mcq"></asp:ListItem>
                <asp:ListItem Text="Guess the Number" Value="guess"></asp:ListItem>
            </asp:DropDownList>

            <div class="game-area">
                <!-- MCQ Quiz -->
                <asp:Panel ID="pnlMCQ" runat="server" Visible="false">
    <h3>MCQ Quiz</h3>
    <asp:Label ID="lblQuestion" runat="server" Text=""></asp:Label><br /><br />
    <asp:RadioButtonList ID="rblOptions" runat="server"></asp:RadioButtonList>
    <br />
    <asp:Button ID="btnSubmitMCQ" runat="server" Text="Submit Answer" OnClick="btnSubmitMCQ_Click" />
    <asp:Button ID="btnFinishMCQ" runat="server" Text="Finish Quiz" OnClick="btnFinishMCQ_Click" />
    <br /><asp:Label ID="lblMCQResult" runat="server" ForeColor="Green"></asp:Label>
</asp:Panel>

<!-- Final Result -->
<asp:Panel ID="pnlResult" runat="server" Visible="false">
    <h3>Quiz Results</h3>
    <asp:Label ID="lblFinalScore" runat="server" Font-Bold="true" ForeColor="Blue"></asp:Label>
</asp:Panel>


                <!-- Guess Game -->
                <asp:Panel ID="pnlGuess" runat="server" Visible="false">
                    <h3>Guess the Number (1–10)</h3>
                    <asp:TextBox ID="txtGuess" runat="server"></asp:TextBox>
                    <asp:Button ID="btnGuess" runat="server" Text="Guess" OnClick="btnGuess_Click" />
                    <br /><asp:Label ID="lblGuessResult" runat="server" ForeColor="Blue"></asp:Label>
                </asp:Panel>
            </div>
        </div>
    </form>
</body>
</html>
