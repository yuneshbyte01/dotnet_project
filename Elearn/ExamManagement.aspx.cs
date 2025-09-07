using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Elearn
{
    public partial class ExamManagement : System.Web.UI.Page
    {
        static string constr = ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;
        SqlConnection con = new SqlConnection(constr);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Lid"] == null || Session["Ltype"] == null)
                Response.Redirect("Login.aspx");
            else if (Session["Ltype"].ToString() != "1")
                Response.Redirect("Home.aspx");

            if (!IsPostBack) LoadExams();
        }

        private void LoadExams()
        {
            using (SqlDataAdapter da = new SqlDataAdapter("SELECT exam_id, exam_name, course_name, exam_date, duration FROM Examtbl", con))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void btnAddExam_Click(object sender, EventArgs e)
        {
            using (SqlCommand cmd = new SqlCommand("INSERT INTO Examtbl (exam_name, course_name, exam_date, duration) VALUES (@name, @course, @date, @duration)", con))
            {
                cmd.Parameters.AddWithValue("@name", txtExamName.Text.Trim());
                cmd.Parameters.AddWithValue("@course", txtCourseName.Text.Trim());
                cmd.Parameters.AddWithValue("@date", txtDate.Text.Trim());
                cmd.Parameters.AddWithValue("@duration", txtDuration.Text.Trim());

                if (con.State != ConnectionState.Open) con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            LoadExams();
            txtExamName.Text = txtCourseName.Text = txtDate.Text = txtDuration.Text = "";
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int examId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            using (SqlCommand cmd = new SqlCommand("DELETE FROM Examtbl WHERE exam_id=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", examId);
                if (con.State != ConnectionState.Open) con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            LoadExams();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            LoadExams();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            LoadExams();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int examId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            string name = ((TextBox)GridView1.Rows[e.RowIndex].Cells[1].Controls[0]).Text;
            string course = ((TextBox)GridView1.Rows[e.RowIndex].Cells[2].Controls[0]).Text;
            string date = ((TextBox)GridView1.Rows[e.RowIndex].Cells[3].Controls[0]).Text;
            string duration = ((TextBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0]).Text;

            using (SqlCommand cmd = new SqlCommand("UPDATE Examtbl SET exam_name=@name, course_name=@course, exam_date=@date, duration=@duration WHERE exam_id=@id", con))
            {
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@course", course);
                cmd.Parameters.AddWithValue("@date", date);
                cmd.Parameters.AddWithValue("@duration", duration);
                cmd.Parameters.AddWithValue("@id", examId);

                if (con.State != ConnectionState.Open) con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            GridView1.EditIndex = -1;
            LoadExams();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
