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
 
    public partial class ProductDetails : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                string prodid = Session["prodid"].ToString();
                string s = "select * from product where prod_id="+prodid+"";
                string catid = "";
                SqlDataReader dr = con.fn_reader(s);
                while (dr.Read())
                {
                    lblProductName.Text = dr["prod_name"].ToString();
                    lblProductPrice.Text = "₹ " + dr["price"].ToString();
                    lblStock.Text = dr["stock"].ToString();
                    lblProductDescription.Text = dr["prod_description"].ToString();
                    imgProduct.ImageUrl = dr["photo"].ToString();

                    catid = dr["cat_id"].ToString();

                }
                dr.Close();
                
                
                string b = "select cat_name from Category where cat_id=" + catid + "";
                string catname = con.fn_scalar(b);
                lblCategory.Text = catname;

                
                
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["userid"] == null || Session["prodid"] == null)
            {
                Response.Redirect("login.aspx");
                return;
            }
            string pr = "select price from Product where prod_id=" + Session["prodid"] + "";
            string pric = con.fn_scalar(pr);
            int price = Convert.ToInt32(pric);

            int quantity = Convert.ToInt32(txtQuantity.Text);
            int total = price * quantity;

            string prodid = Session["prodid"].ToString();
            string userid = Session["userid"].ToString();

            string stc = "select stock from Product where prod_id=" + prodid + "";
            string sto = con.fn_scalar(stc);
            int stock = Convert.ToInt32(sto);

            if (quantity <= 0 || quantity > stock)
            {
                Label1.Text = "Only " + stock + " items available!";
                Label1.Visible = true;
                return;
            }

            string inser = "insert into Cart values(" + prodid + "," + userid + "," + quantity + "," + price + "," + total + ")";
            int you = con.fn_nonquery(inser);
            if(you==1)
            {
                Label1.Visible = true;
                Label1.Text = "Item Added To Cart";
            }
            
        }

        protected void btnMinus_Click(object sender, EventArgs e)
        {
            int q = Convert.ToInt32(txtQuantity.Text);
            if (q > 1)
                txtQuantity.Text = (q - 1).ToString();
        }

        protected void btnPlus_Click(object sender, EventArgs e)
        {
            int q = Convert.ToInt32(txtQuantity.Text);
            if (q < 10)
                txtQuantity.Text = (q + 1).ToString();
        }
    }
}