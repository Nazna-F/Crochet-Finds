using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace EcommerseWebsite
{
    public partial class Admin : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                string s = "select * from Category";
                DataSet ds = con.fn_adapter(s);
                dlCategories.DataSource = ds;
                dlCategories.DataBind();
            }
        }

        protected void dlCategories_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "Select_Category")
            {
                string catid = e.CommandArgument.ToString();

                Session["catid"] = catid;

                Response.Redirect("ProductHome.aspx");
            }
        }
    }
}