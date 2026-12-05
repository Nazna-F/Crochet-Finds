using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerseWebsite
{
    public partial class dashboard : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string p = "select count(prod_id) from Product";
                string pc = con.fn_scalar(p).ToString();
                lblProducts.Text = pc;


                string c = "select count(cat_id) from Category";
                string cc = con.fn_scalar(c).ToString();
                lblCategories.Text = cc;
            }
        }
    }
}