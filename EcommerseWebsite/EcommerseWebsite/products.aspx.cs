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
    public partial class products : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string cid = "select cat_id,cat_name from Category";
                DataSet ds = con.fn_adapter(cid);
                ddlCategory.DataSource = ds;
                ddlCategory.DataTextField = "cat_name";
                ddlCategory.DataValueField = "cat_id";
                ddlCategory.DataBind();
                ddlCategory.Items.Insert(0, "--Select Category--");
            }
        }

        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            string ph = "~/photo/" + fuProductImage.FileName;
            fuProductImage.SaveAs(MapPath(ph));

            string catid = ddlCategory.SelectedValue;

            string pro = "insert into Product values(" + catid + ",'" + tbProductName.Text + "','" + tbDescription.Text + "'," + tbPrice.Text + "," + tbStock.Text + ",'" + ph + "')";
            int i = con.fn_nonquery(pro);
            if(i==1)
            {
                Label1.Visible = true;
                Label1.Text = "Product Added";
            }
        }
    }
}