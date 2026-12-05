using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerseWebsite
{
    public partial class categories : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            string ph = "~/photo/" + fuCategoryImage.FileName;
            fuCategoryImage.SaveAs(MapPath(ph));
            string cat = "insert into Category values('" + tbCategoryName.Text + "','" + tbDescription.Text + "','"+ph+"')";
            int i = con.fn_nonquery(cat);
            if(i==1)
            {
                Label1.Visible = true;
                Label1.Text = "Category Added";
            }
        }
    }
}