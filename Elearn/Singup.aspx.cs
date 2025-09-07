using System;
using System.Data.SqlClient;
using System.Configuration;

namespace Elearn
{
    public partial class Singup : System.Web.UI.Page
    {
        static string constr = ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Nothing for now
        }

        protected void submit_signup_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "INSERT INTO Usertbl (email, password, fullname, usertype) VALUES (@Email, @Password, @FullName, @UserType)";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Email", email.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", password.Text.Trim());
                cmd.Parameters.AddWithValue("@FullName", qualification.Text.Trim()); // here I'm using qualification textbox
                cmd.Parameters.AddWithValue("@UserType", 2); // Default = student

                con.Open();
                int rows = cmd.ExecuteNonQuery();
                con.Close();

                if (rows > 0)
                {
                    Response.Redirect("Login.aspx"); // after signup go to login
                }
                else
                {
                    Response.Write("<script>alert('❌ Signup failed!');</script>");
                }
            }
        }
    }
}
