using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Elearn
{
    public partial class Home : System.Web.UI.Page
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
                    LoadUserDetails();
                    LoadCourses();
                    LoadClasses();
                    LoadExams();
                }
            }
        }

        private void LoadUserDetails()
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT fullname FROM Usertbl WHERE id=@id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", Session["Lid"]);
                con.Open();
                object result = cmd.ExecuteScalar();
                con.Close();

                string fullname = (result != null) ? result.ToString() : "User";
                lblWelcome.Text = "Hello, " + fullname + " 👋";
            }
        }

        private void LoadCourses()
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT course_id, course_name, course_duration FROM Coursetbl";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvCourses.DataSource = dt;
                gvCourses.DataBind();
            }
        }

        private void LoadClasses()
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT class_id, class_name, teacher, schedule FROM Classtbl";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvClasses.DataSource = dt;
                gvClasses.DataBind();
            }
        }

        private void LoadExams()
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT exam_id, exam_name, course_name, exam_date, duration FROM Examtbl";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvExams.DataSource = dt;
                gvExams.DataBind();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}
