using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

namespace Elearn
{
    public partial class Certificate : System.Web.UI.Page
    {
        private static readonly string constr = ConfigurationManager.ConnectionStrings["LearningDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Lid"] == null)
                    Response.Redirect("Login.aspx");
                LoadCertificates();
                LoadProgress();
            }
        }

        private void LoadCertificates()
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT subject, issue_date, certificate_path FROM Certificatetbl WHERE user_id=@id";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                da.SelectCommand.Parameters.AddWithValue("@id", Session["Lid"]);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvCertificates.DataSource = dt;
                gvCertificates.DataBind();
            }
        }

        private void LoadProgress()
        {
            SetProgress(javaFill, btnJava, 100, "Java");
            SetProgress(reactFill, btnReact, 70, "React");
            SetProgress(aspFill, btnAsp, 40, "ASP.NET");
            SetProgress(uiuxFill, btnUIUX, 90, "UI/UX");
        }

        private void SetProgress(System.Web.UI.HtmlControls.HtmlGenericControl bar, System.Web.UI.WebControls.Button btn, int percent, string subject)
        {
            bar.Style["width"] = percent + "%";
            bar.InnerText = percent + "%";

            if (percent == 100)
            {
                btn.Text = "Get Certificate";
                btn.CssClass = "btn btn-get";
                btn.CommandArgument = subject;
            }
            else
            {
                btn.Text = "Complete Course";
                btn.CssClass = "btn btn-complete";
                btn.CommandArgument = "incomplete";
            }
        }

        private void IssueCertificate(string subject)
        {
            string certPath = "/Certificates/" + subject + "_" + Guid.NewGuid() + ".html";

            string fileOnDisk = Server.MapPath(certPath);
            Directory.CreateDirectory(Path.GetDirectoryName(fileOnDisk));

            // Certificate template HTML
            string certHtml = $@"
                <html>
                <head>
                    <title>Certificate of Completion</title>
                    <style>
                        body {{ text-align:center; font-family:'Segoe UI',sans-serif; }}
                        .cert-box {{
                            border:10px solid #6b1fdc; padding:50px;
                            margin:50px auto; width:80%; max-width:800px;
                        }}
                        h1 {{ color:#6b1fdc; }}
                    </style>
                </head>
                <body>
                    <div class='cert-box'>
                        <h1>Certificate of Completion</h1>
                        <h2>This is to certify that</h2>
                        <h2><b>User ID: {Session["Lid"]}</b></h2>
                        <p>has successfully completed the course</p>
                        <h2><b>{subject}</b></h2>
                        <p>Date: {DateTime.Now:yyyy-MM-dd}</p>
                    </div>
                </body>
                </html>";

            File.WriteAllText(fileOnDisk, certHtml);

            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "INSERT INTO Certificatetbl (user_id, subject, certificate_path) VALUES (@uid,@sub,@path)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@uid", Session["Lid"]);
                cmd.Parameters.AddWithValue("@sub", subject);
                cmd.Parameters.AddWithValue("@path", certPath);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            LoadCertificates();
            Response.Redirect(certPath, false); // Show certificate template immediately
        }
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
        protected void btnJava_Click(object sender, EventArgs e) => HandleButton((System.Web.UI.WebControls.Button)sender);
        protected void btnReact_Click(object sender, EventArgs e) => HandleButton((System.Web.UI.WebControls.Button)sender);
        protected void btnAsp_Click(object sender, EventArgs e) => HandleButton((System.Web.UI.WebControls.Button)sender);
        protected void btnUIUX_Click(object sender, EventArgs e) => HandleButton((System.Web.UI.WebControls.Button)sender);

        private void HandleButton(System.Web.UI.WebControls.Button btn)
        {
            if (btn.CommandArgument == "incomplete")
                Response.Redirect("MyCourse.aspx");
            else
                IssueCertificate(btn.CommandArgument);
        }
    }
}
