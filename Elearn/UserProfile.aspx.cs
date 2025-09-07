using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace Elearn
{
    public partial class UserProfile : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["learningDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUserData();
            }
        }

        private void LoadUserData()
        {
            // Assuming Session["UserId"] is set after login
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT FullName, Attendance, ProfilePicPath FROM Users WHERE UserId=@UserId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtName.Text = dr["FullName"].ToString();
                    txtAttendance.Text = dr["Attendance"].ToString();
                    imgProfile.ImageUrl = string.IsNullOrEmpty(dr["ProfilePicPath"].ToString()) ? "Images/default-user.png" : dr["ProfilePicPath"].ToString();
                }
            }
        }

        protected void btnUploadPic_Click(object sender, EventArgs e)
        {
            if (fuProfilePic.HasFile)
            {
                string folderPath = Server.MapPath("~/Uploads/ProfilePics/");
                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                string fileName = Session["UserId"] + Path.GetExtension(fuProfilePic.FileName);
                string filePath = folderPath + fileName;
                fuProfilePic.SaveAs(filePath);

                string dbPath = "~/Uploads/ProfilePics/" + fileName;

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "UPDATE Users SET ProfilePicPath=@Path WHERE UserId=@UserId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Path", dbPath);
                    cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                imgProfile.ImageUrl = dbPath;
            }
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "UPDATE Users SET FullName=@Name WHERE UserId=@UserId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Write("<script>alert('Profile updated successfully!');</script>");
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT Password FROM Users WHERE UserId=@UserId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                con.Open();

                string currentPassword = cmd.ExecuteScalar()?.ToString();

                if (currentPassword != txtCurrentPassword.Text)
                {
                    Response.Write("<script>alert('Current password is incorrect.');</script>");
                    return;
                }

                if (txtNewPassword.Text != txtConfirmPassword.Text)
                {
                    Response.Write("<script>alert('New passwords do not match.');</script>");
                    return;
                }

                query = "UPDATE Users SET Password=@Password WHERE UserId=@UserId";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Password", txtNewPassword.Text); // ⚠️ Should hash in real app
                cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);
                cmd.ExecuteNonQuery();
            }

            Response.Write("<script>alert('Password changed successfully!');</script>");
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}
