<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Singup.aspx.cs" Inherits="Elearn.Singup" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Signup | TrueLearn</title>
    <link rel="stylesheet" href="CSS/Login_Singup.css"/>
</head>
<body>
    <form id="singup_form" runat="server">
        <div class="wrapper">
            <div class="_container">
                <div class="_row">
                    <div class="logo_title">
                        <h2 style="color:white">SkillBoost</h2>
                    </div>
                    <div class="form_data">
                        <div class="form_data_title"><h1>SIGN UP HERE!</h1></div>

                        <label for="email">Email</label>
                        <asp:TextBox ID="email" runat="server" placeholder="Email" CssClass="input" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="email" ErrorMessage="Enter email address" ForeColor="Red" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="email" ErrorMessage="Enter valid email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ForeColor="Red" Display="Dynamic" />
                        <br />

                        <label for="password">Password</label>
                        <asp:TextBox ID="password" runat="server" TextMode="Password" placeholder="Password" CssClass="input" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="password" ErrorMessage="Enter password" ForeColor="Red" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="password" ErrorMessage="Password must have 8+ chars, 1 upper, 1 lower, 1 number" ValidationExpression="(?=.*\d)(?=.*[a-z])(?=.*[A-Z]).{8,}" ForeColor="Red" Display="Dynamic" />
                        <br />

                        <label for="repassword">Re-enter Password</label>
                        <asp:TextBox ID="repassword" runat="server" TextMode="Password" placeholder="Re-enter Password" CssClass="input" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="repassword" ErrorMessage="Re-enter password" ForeColor="Red" Display="Dynamic" />
                        <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToValidate="repassword" ControlToCompare="password" ErrorMessage="Passwords do not match" ForeColor="Red" Display="Dynamic" />
                        <br />

                        <label for="qualification">Qualification</label>
                        <asp:TextBox ID="qualification" runat="server" placeholder="Qualification" CssClass="input" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="qualification" ErrorMessage="Enter qualification" ForeColor="Red" Display="Dynamic" />
                        <br />

                        <!-- ✅ Fixed Button ID and OnClick -->
                        <asp:Button ID="submit_Singup" runat="server" Text="SIGN UP" OnClick="submit_signup_Click" CssClass="btn"/>
                        <br />
                        <a href="Login.aspx">Already have an account?</a>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
