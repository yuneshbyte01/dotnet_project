<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Elearn.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login | SkillBoost</title>
    <link rel="stylesheet" href="CSS/Login_Singup.css"/>
</head>
<body>
    <form id="login_form" runat="server">
        <div class="wrapper">
            <div class="_container">
                <div class="_row">
                    <div class="logo_title">
                        <h2 style="color:white">SkillBoost</h2>
                    </div>
                    <div class="form_data">
                        <div class="form_data_title"><h1>LOGIN HERE!</h1></div>
                        <div id="msgBox">
                            <div class="alert alert-dismissible show" role="alert"></div>
                        </div>

                        <!-- Email -->
                        <label for="email">Email</label>
                        <asp:TextBox ID="email" runat="server" placeholder="Email" CssClass="input" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                            ControlToValidate="email" Display="Dynamic" 
                            ErrorMessage="Enter email address" Font-Size="Smaller" ForeColor="Red" />
                        <br />

                        <!-- Password -->
                        <label for="password">Password</label>
                        <asp:TextBox ID="password" runat="server" TextMode="Password" placeholder="Password" CssClass="input" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                            ControlToValidate="password" Display="Dynamic" 
                            ErrorMessage="Enter password" Font-Size="Smaller" ForeColor="Red" />
                        <br /><br />

                        <!-- Error Message -->
                        <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="Small" 
                            Font-Underline="True" ForeColor="#FF3300"></asp:Label>
                        <br />

                        <!-- Login Button -->
                        <asp:Button ID="submit_login" runat="server" Text="Login" OnClick="submit_login_Click" CssClass="btn" />

                        <!-- Link to Signup -->
                        <a href="Singup.aspx">Don't have an account?</a>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
3