using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Elearn
{
    public partial class ClassManagement : System.Web.UI.Page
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
            {
                LoadClasses();
            }
        }

        private void LoadClasses()
        {
            using (SqlDataAdapter da = new SqlDataAdapter("SELECT class_id, class_name, teacher, schedule FROM Classtbl", con))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void btnAddClass_Click(object sender, EventArgs e)
        {
            using (SqlCommand cmd = new SqlCommand("INSERT INTO Classtbl (class_name, teacher, schedule) VALUES (@name, @teacher, @schedule)", con))
            {
                cmd.Parameters.AddWithValue("@name", txtClassName.Text.Trim());
                cmd.Parameters.AddWithValue("@teacher", txtTeacher.Text.Trim());
                cmd.Parameters.AddWithValue("@schedule", txtSchedule.Text.Trim());

                if (con.State != ConnectionState.Open) con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            LoadClasses();
            txtClassName.Text = txtTeacher.Text = txtSchedule.Text = "";
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int classId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

            using (SqlCommand cmd = new SqlCommand("DELETE FROM Classtbl WHERE class_id=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", classId);
                if (con.State != ConnectionState.Open) con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            LoadClasses();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            LoadClasses();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            LoadClasses();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int classId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            string name = ((TextBox)GridView1.Rows[e.RowIndex].Cells[1].Controls[0]).Text;
            string teacher = ((TextBox)GridView1.Rows[e.RowIndex].Cells[2].Controls[0]).Text;
            string schedule = ((TextBox)GridView1.Rows[e.RowIndex].Cells[3].Controls[0]).Text;

            using (SqlCommand cmd = new SqlCommand("UPDATE Classtbl SET class_name=@name, teacher=@teacher, schedule=@schedule WHERE class_id=@id", con))
            {
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@teacher", teacher);
                cmd.Parameters.AddWithValue("@schedule", schedule);
                cmd.Parameters.AddWithValue("@id", classId);

                if (con.State != ConnectionState.Open) con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            GridView1.EditIndex = -1;
            LoadClasses();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
