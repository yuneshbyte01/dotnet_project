using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Elearn
{
    public partial class CourseDetails : System.Web.UI.Page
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
                    LoadCourses();
                }
            }
        }

        private void LoadCourses()
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT course_id, course_name, course_description, course_duration FROM Coursetbl";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvCourseDetails.DataSource = dt;
                gvCourseDetails.DataBind();
            }
        }

        protected void gvCourseDetails_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Enroll")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);
                int courseId = Convert.ToInt32(gvCourseDetails.DataKeys[rowIndex].Value);
                int userId = Convert.ToInt32(Session["Lid"]);

                using (SqlConnection con = new SqlConnection(constr))
                {
                    // check if already enrolled
                    string checkQuery = "SELECT COUNT(*) FROM Enrollmenttbl WHERE user_id=@uid AND course_id=@cid";
                    SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                    checkCmd.Parameters.AddWithValue("@uid", userId);
                    checkCmd.Parameters.AddWithValue("@cid", courseId);

                    con.Open();
                    int exists = (int)checkCmd.ExecuteScalar();

                    if (exists == 0)
                    {
                        string insertQuery = "INSERT INTO Enrollmenttbl (user_id, course_id, progress, status) VALUES (@uid, @cid, 0, 'Enrolled')";
                        SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                        insertCmd.Parameters.AddWithValue("@uid", userId);
                        insertCmd.Parameters.AddWithValue("@cid", courseId);
                        insertCmd.ExecuteNonQuery();

                        lblMessage.Text = "You have successfully enrolled in the course!";
                    }
                    else
                    {
                        lblMessage.Text = "You are already enrolled in this course.";
                    }

                    con.Close();
                }

                LoadCourses();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}
