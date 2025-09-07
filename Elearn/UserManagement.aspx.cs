using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Elearn
{
    public partial class Admin : System.Web.UI.Page
    {
        static string constr = ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;
        SqlConnection con = new SqlConnection(constr);
        SqlDataAdapter ad;
        DataSet ds = new DataSet();
        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string usertype = ddlUserType.SelectedValue;

            if (!string.IsNullOrEmpty(email) && !string.IsNullOrEmpty(password))
            {
                using (SqlCommand cmd = new SqlCommand("INSERT INTO Usertbl (email, password, usertype) VALUES (@Email, @Password, @UserType)", con))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", password);
                    cmd.Parameters.AddWithValue("@UserType", usertype);

                    if (con.State != ConnectionState.Open)
                        con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

                // Refresh Grid
                fillGrid();

                // Clear input fields
                txtEmail.Text = "";
                txtPassword.Text = "";
                ddlUserType.SelectedIndex = 0;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // ✅ Only allow admin
            if (Session["Lid"] == null || Session["Ltype"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            else if (Session["Ltype"].ToString() != "1") // not admin
            {
                Response.Redirect("Home.aspx");
            }

            if (!IsPostBack)
            {
                fillGrid();
            }
        }

        private void fillGrid()
        {
            ds.Clear();
            ad = new SqlDataAdapter("SELECT id, email, password, usertype FROM Usertbl", con);
            ad.Fill(ds);
            GridView1.DataSource = ds.Tables[0];
            GridView1.DataBind();
        }

        // ✅ Delete User
        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int userId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

            using (SqlCommand cmd = new SqlCommand("DELETE FROM Usertbl WHERE id=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", userId);
                if (con.State != ConnectionState.Open)
                    con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            fillGrid();
        }

        // ✅ Enter Edit Mode
        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            fillGrid();
        }

        // ✅ Cancel Edit
        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            fillGrid();
        }

        // ✅ Update User
        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int userId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

            string email = ((TextBox)GridView1.Rows[e.RowIndex].Cells[1].Controls[0]).Text;
            string password = ((TextBox)GridView1.Rows[e.RowIndex].Cells[2].Controls[0]).Text;
            string usertype = ((TextBox)GridView1.Rows[e.RowIndex].Cells[3].Controls[0]).Text;

            using (SqlCommand cmd = new SqlCommand("UPDATE Usertbl SET email=@Email, password=@Password, usertype=@UserType WHERE id=@id", con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);
                cmd.Parameters.AddWithValue("@UserType", usertype);
                cmd.Parameters.AddWithValue("@id", userId);

                if (con.State != ConnectionState.Open)
                    con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            GridView1.EditIndex = -1;
            fillGrid();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
