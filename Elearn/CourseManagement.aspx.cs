using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Elearn
{
    public partial class CourseManagement : System.Web.UI.Page
    {
        static string constr = ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;
        SqlConnection con = new SqlConnection(constr);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Lid"] == null || Session["Ltype"] == null)
                Response.Redirect("Login.aspx");
            else if (Session["Ltype"].ToString() != "1")
                Response.Redirect("Home.aspx");

            if (!IsPostBack)
                LoadCourses();
        }

        private void LoadCourses()
        {
            using (SqlDataAdapter da = new SqlDataAdapter("SELECT course_id, course_name, course_description, course_duration FROM Coursetbl", con))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void btnAddCourse_Click(object sender, EventArgs e)
        {
            using (SqlCommand cmd = new SqlCommand("INSERT INTO Coursetbl (course_name, course_description, course_duration) VALUES (@name, @desc, @duration)", con))
            {
                cmd.Parameters.AddWithValue("@name", txtCourseName.Text.Trim());
                cmd.Parameters.AddWithValue("@desc", txtCourseDesc.Text.Trim());
                cmd.Parameters.AddWithValue("@duration", txtCourseDuration.Text.Trim());

                if (con.State != ConnectionState.Open) con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            LoadCourses();
            txtCourseName.Text = txtCourseDesc.Text = txtCourseDuration.Text = "";
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int courseId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            using (SqlCommand cmd = new SqlCommand("DELETE FROM Coursetbl WHERE course_id=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", courseId);
                if (con.State != ConnectionState.Open) con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            LoadCourses();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            LoadCourses();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            LoadCourses();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int courseId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            string name = ((TextBox)GridView1.Rows[e.RowIndex].Cells[1].Controls[0]).Text;
            string desc = ((TextBox)GridView1.Rows[e.RowIndex].Cells[2].Controls[0]).Text;
            string duration = ((TextBox)GridView1.Rows[e.RowIndex].Cells[3].Controls[0]).Text;

            using (SqlCommand cmd = new SqlCommand("UPDATE Coursetbl SET course_name=@name, course_description=@desc, course_duration=@duration WHERE course_id=@id", con))
            {
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@desc", desc);
                cmd.Parameters.AddWithValue("@duration", duration);
                cmd.Parameters.AddWithValue("@id", courseId);

                if (con.State != ConnectionState.Open) con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            GridView1.EditIndex = -1;
            LoadCourses();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
