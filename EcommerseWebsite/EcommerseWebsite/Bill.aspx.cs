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
    public partial class Bill : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["userid"] == null || Session["orderid"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }
                string orderid = Session["orderid"].ToString();
                string userid = Session["userid"].ToString();
                string billno = Session["billno"].ToString();

                string cd = "select user_name,phone,address from User_reg where user_id=" + userid + "";
                SqlDataReader dr = con.fn_reader(cd);
                while (dr.Read())
                {
                    lblName.Text = dr["user_name"].ToString();
                    lblPhone.Text = dr["phone"].ToString();
                    lblAddress.Text = dr["address"].ToString();
                }
                dr.Close();



                string bg = "select bill_no,bill_date,subtotal,grandtotal from Bill where bill_no='" + billno + "' and user_id=" + userid + "";
                SqlDataReader ds = con.fn_reader(bg);
                while (ds.Read())
                {
                    lblSubtotal.Text = "₹" + ds["subtotal"].ToString();
                    lblGrandTotal.Text = "₹" + ds["grandtotal"].ToString();
                    lblDelivery.Text = "₹60";
                    lblBillNo.Text = ds["bill_no"].ToString();
                    lblBillDate.Text = Convert.ToDateTime(ds["bill_date"]).ToString("dd MMM yyyy");
                }
                ds.Close();

                string gd = "select Product.photo,Product.prod_name,OrderDetails.price,OrderDetails.quantity,OrderDetails.subtotal from OrderDetails inner join Product on OrderDetails.prod_id=Product.prod_id where OrderDetails.order_id=" + orderid + "";
                DataSet dp = con.fn_adapter(gd);
                Gridview1.DataSource = dp;
                Gridview1.DataBind();


            }
        }

        protected void btnProceedToCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Account.aspx");
        }
    }
}