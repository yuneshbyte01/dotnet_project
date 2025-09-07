using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Elearn
{
    public partial class MyCourses : System.Web.UI.Page
    {
        private static readonly string constr = ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Lid"] == null)
                {
                    Response.Redirect("Login.aspx");
                }
                else
                {
                    LoadMyCourses();
                }
            }
        }

        private void LoadMyCourses()
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                // Assuming you have a table Enrollmenttbl linking users with courses
                string query = @"SELECT c.course_id, c.course_name, c.course_duration, 
                                e.progress, e.status
                                FROM Enrollmenttbl e
                                INNER JOIN Coursetbl c ON e.course_id = c.course_id
                                WHERE e.user_id = @uid";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@uid", Session["Lid"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    gvMyCourses.DataSource = dt;
                    gvMyCourses.DataBind();
                }
                else
                {
                    lblInfo.Text = "You are not enrolled in any courses yet.";
                    gvMyCourses.DataSource = null;
                    gvMyCourses.DataBind();
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}
