using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Elearn
{
    public partial class Login : System.Web.UI.Page
    {
        // ✅ Get connection string from Web.config
        private static readonly string constr = ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Label1.Text = ""; // clear error on first load
            }
        }

        protected void submit_login_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(constr))
                {
                    // ✅ Secure query using parameters
                    string query = "SELECT id, email, usertype FROM Usertbl WHERE email=@Email AND password=@Password";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Email", email.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", password.Text.Trim());

                    SqlDataAdapter ad = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    ad.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        // ✅ Store session variables
                        Session["Lid"] = dt.Rows[0]["id"].ToString();
                        Session["Ltype"] = dt.Rows[0]["usertype"].ToString();

                        int userType = Convert.ToInt32(dt.Rows[0]["usertype"]);

                        // ✅ Redirect based on user type
                        if (userType == 1)
                        {
                            Response.Redirect("Admin.aspx");
                        }
                        else if (userType == 2)
                        {
                            Response.Redirect("Home.aspx");
                        }
                        else
                        {
                            Label1.Text = "⚠️ Unknown user type!";
                        }
                    }
                    else
                    {
                        Label1.Text = "❌ Invalid Email or Password!";
                    }
                }
            }
            catch (Exception ex)
            {
                Label1.Text = "⚠️ Error: " + ex.Message;
            }
        }
    }
}
