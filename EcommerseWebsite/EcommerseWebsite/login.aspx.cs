using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerseWebsite
{
    public partial class login : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btlogin_Click(object sender, EventArgs e)
        {
            string log = "select count(reg_id) from Login_reg where username='" + tbusername.Text + "'and password='" + tbpassword.Text + "'";
            string logid = con.fn_scalar(log);
            int cid = Convert.ToInt32(logid);
            if (cid == 1)
            {
                string str1 = "select reg_id from Login_reg where username='" + tbusername.Text + "'and password='" + tbpassword.Text + "'";
                string regid = con.fn_scalar(str1);
                Session["userid"] = regid;
                Session["uname"] = tbusername.Text;
                string str2 = "select role from Login_reg where username='" + tbusername.Text + "'and password='" + tbpassword.Text + "'";
                string logtype = con.fn_scalar(str2);
                if (logtype == "admin")
                {
                    Response.Redirect("dashboard.aspx");
                }
                else if (logtype == "user")
                {
                    Response.Redirect("Home.aspx");
                }
                else
                {
                    Label1.Text = "Invalid";
                }
            }
            else
            {
                Label1.Text = "Invalid Username or Password";
            }
            }
        }
    }