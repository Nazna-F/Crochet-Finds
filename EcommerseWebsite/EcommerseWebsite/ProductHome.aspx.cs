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
    public partial class ProductHome : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string catid = Session["catid"].ToString();

                string s = "select * from Product where cat_id=" + catid;

                DataSet ds = con.fn_adapter(s);

                dlProducts.DataSource = ds;
                dlProducts.DataBind();
            }
        }

        protected void dlProducts_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "ViewProduct")
            {
                string prodid = e.CommandArgument.ToString();
                Session["prodid"] = prodid;
                Response.Redirect("ProductDetails.aspx");
            }

        }
    }
}