<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Certificate.aspx.cs" Inherits="Elearn.Certificate" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Certificates - TrueLearn</title>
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

        /* Main Content */
        .content {
            margin-left: 220px;
            padding: 40px;
            width: calc(100% - 220px);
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

        .progress-container { margin: 30px 0; }
        .subject { margin: 15px 0; display: flex; align-items: center; justify-content: center; }
        .subject span { width: 120px; font-weight: 600; text-align: left; }
        .progress-bar {
            height: 25px; 
            background: #ddd;
            border-radius: 10px;
            overflow: hidden;
            width: 300px;
            margin: 0 15px;
        }
        .progress-fill {
            height: 100%;
            background: #6b1fdc;
            color: white;
            text-align: center;
            line-height: 25px;
        }

        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
        }
        .btn-get { background: #2ecc71; color: white; }
        .btn-complete { background: #e67e22; color: white; }
        .btn-preview { background: #3498db; color: white; padding: 5px 10px; border-radius: 5px; text-decoration: none; margin-right: 10px; }
        .btn-download { background: #2ecc71; color: white; padding: 5px 10px; border-radius: 5px; text-decoration: none; }

        .grid { margin-top: 20px; width: 100%; border-collapse: collapse; }
        .grid th, .grid td { border: 1px solid #ddd; padding: 10px; text-align: center; }
        .grid th { background: #f4f4f4; }
    </style>
</head>
<body>
    <form id="form2" runat="server">

        <!-- Sidebar -->
        <div class="sidebar">
            <div class="nav-links">
                <h2>Skill Boost</h2>
                <a href="Home.aspx">Dashboard</a>
                <a href="MyCourses.aspx">My Courses</a>
                <a href="CourseDetails.aspx">Course Details</a>
                <a href="Quiz.aspx">Quiz</a>
                <a href="Certificate.aspx"  class="active">Certificate</a>
                <a href="UserProfile.aspx">Profile</a>
            </div>
            <asp:Button ID="btnLogout" runat="server" CssClass="logout-btn" Text="LOGOUT" OnClick="btnLogout_Click" />
        </div>

    <!-- Content -->
    <div class="content">
            <div class="box">
                <h2>My Certificates</h2>

                <div class="progress-container">
                    <div class="subject">
                        <span>Java</span>
                        <div class="progress-bar"><div id="javaFill" runat="server" class="progress-fill"></div></div>
                        <asp:Button ID="btnJava" runat="server" CssClass="btn" OnClick="btnJava_Click" />
                    </div>
                    <div class="subject">
                        <span>React</span>
                        <div class="progress-bar"><div id="reactFill" runat="server" class="progress-fill"></div></div>
                        <asp:Button ID="btnReact" runat="server" CssClass="btn" OnClick="btnReact_Click" />
                    </div>
                    <div class="subject">
                        <span>ASP.NET</span>
                        <div class="progress-bar"><div id="aspFill" runat="server" class="progress-fill"></div></div>
                        <asp:Button ID="btnAsp" runat="server" CssClass="btn" OnClick="btnAsp_Click" />
                    </div>
                    <div class="subject">
                        <span>UI/UX</span>
                        <div class="progress-bar"><div id="uiuxFill" runat="server" class="progress-fill"></div></div>
                        <asp:Button ID="btnUIUX" runat="server" CssClass="btn" OnClick="btnUIUX_Click" />
                    </div>
                </div>
                <div class="box">
                <h3>Collected Certificates</h3>
                <asp:GridView ID="gvCertificates" runat="server" AutoGenerateColumns="false" CssClass="grid">
                    <Columns>
                        <asp:BoundField DataField="subject" HeaderText="Subject" />
                        <asp:BoundField DataField="issue_date" HeaderText="Issued On" DataFormatString="{0:yyyy-MM-dd}" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <a href='<%# Eval("certificate_path") %>' target="_blank" class="btn-preview">Preview</a>
                                <a href='<%# Eval("certificate_path") %>' download class="btn-download">Download</a>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
                </div>
        </form>
    </div>
</body>
</html>
