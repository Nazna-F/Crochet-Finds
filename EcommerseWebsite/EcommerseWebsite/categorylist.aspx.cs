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
    public partial class categorylist : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                bind();
            }
        }
        public void bind()
        {
            string s = "select * from Category";
            DataSet ds = con.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string del = "delete from Category where cat_id=" + getid + "";
            int val = con.fn_nonquery(del);
            bind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            bind();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            bind();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox txtname = (TextBox)GridView1.Rows[i].Cells[1].Controls[0];
            TextBox txtdes= (TextBox)GridView1.Rows[i].Cells[2].Controls[0];
            FileUpload fu = (FileUpload)GridView1.Rows[i].Cells[3].FindControl("FileUpload1");
            string photos = GridView1.DataKeys[i].Values["cat_photo"].ToString();
            if (fu.HasFile)
            {
                string filename = fu.FileName;
                fu.SaveAs(MapPath("~/photo/" + filename));
                photos = "~/photo/" + filename;
            }
            string up = "update Category set cat_name='" + txtname.Text + "',cat_description='" + txtdes.Text + "',cat_photo='"+photos+"' where cat_id="+getid+"";
            int j = con.fn_nonquery(up);
            GridView1.EditIndex = -1;
            bind();
        }
    }
}