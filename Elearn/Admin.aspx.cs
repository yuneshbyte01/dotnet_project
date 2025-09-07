using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace Elearn
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Protect page for admin only
            if (Session["Lid"] == null || Session["Ltype"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            else if (Session["Ltype"].ToString() != "1")
            {
                Response.Redirect("Home.aspx");
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
