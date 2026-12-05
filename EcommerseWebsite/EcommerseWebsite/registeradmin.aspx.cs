using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerseWebsite
{
    public partial class registeradmin : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btregister_Click(object sender, EventArgs e)
        {
            string sel = "select max(reg_id)from Login_reg";
            string maxid = con.fn_scalar(sel);
            int reg_id = 0;
            if (maxid == "")
            {
                reg_id = 1;
            }
            else
            {
                int newregid = Convert.ToInt32(maxid);
                reg_id = newregid + 1;
            }

            string ins = "insert into Admin_reg values(" + reg_id + ",'" + tbname.Text + "','" + tbemail.Text + "')";
            int i = con.fn_nonquery(ins);
            if (i == 1)
            {
                string inse = "insert into Login_reg values(" + reg_id + ",'" + tbusername.Text + "','" + tbpassword.Text + "','admin','active')";
                int j = con.fn_nonquery(inse);
                if (j == 1)
                {
                    Label1.Text = "inserted sucessfully";
                }
            }
        }
    }
}