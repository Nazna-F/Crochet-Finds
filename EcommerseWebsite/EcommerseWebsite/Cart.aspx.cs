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
    public partial class Cart : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                bind_cart();
            }
        }

        public void bind_cart()
        {
            string uid = Session["userid"].ToString();
            string ct = "select Cart.cart_id,Product.prod_id,Product.prod_name,Product.photo,Cart.price,Cart.quantity,Cart.total from Cart inner join Product on cart.prod_id=Product.prod_id where cart.user_id=" + uid + "";
            DataSet cr = con.fn_adapter(ct);
            GridView1.DataSource = cr;
            GridView1.DataBind();

            string q = "select sum(total) from Cart where user_id=" + uid + "";
            string tot = con.fn_scalar(q);
          
            if(tot=="0")
            {
                lblTotal.Text = "0";
            }
            else
            {
                lblTotal.Text = tot;
            }
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int cartid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string del = "delete from Cart where cart_id=" + cartid + "";
            int delet = con.fn_nonquery(del);
            bind_cart();
        }
        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            bind_cart();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            bind_cart();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox txt = (TextBox)GridView1.Rows[i].Cells[3].FindControl("txtQuantity");
            int quantity = Convert.ToInt32(txt.Text);

            string prd = GridView1.DataKeys[i].Values["prod_id"].ToString();
            string sto = "select stock from Product where prod_id=" + prd + "";
            string stoc = con.fn_scalar(sto);
            int stock = Convert.ToInt32(stoc);
            Label lb = (Label)GridView1.Rows[i].Cells[3].FindControl("Label2");

            if (quantity>stock)
            {

                lb.Visible = true;
                lb.Text= "Only " + stock + " items available!";
                return;
            }
            string up = "update Cart set quantity=" + quantity + ",total=price*"+quantity+" where cart_id=" + getid + "";
            int k = con.fn_nonquery(up);
            GridView1.EditIndex = -1;
            bind_cart();
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            string userid = Session["userid"].ToString();

            string tot = "select sum(total) from Cart where user_id=" + userid + "";
            string tota = con.fn_scalar(tot);
            int total = Convert.ToInt32(tota);

            string ik = "insert into Orders(user_id,total,order_status) values(" + userid + "," + total + ",'ordered')";
            int ike = con.fn_nonquery(ik);

            string orid = "select max(order_id) from Orders where user_id=" + userid + "";
            string ordid = con.fn_scalar(orid);
            int orderid = Convert.ToInt32(ordid);
            Session["orderid"]= orderid;

            string pro = "select prod_id from Cart where user_id=" + userid + "";
            SqlDataReader dr = con.fn_reader(pro);
            List<int> pdtlist = new List<int>();
            while (dr.Read())
            {
                pdtlist.Add(Convert.ToInt32(dr["prod_id"]));
            }
            dr.Close();
            foreach(int pdt in pdtlist)
            {
                string pd = "select quantity,price,total from Cart where prod_id=" + pdt + " and user_id=" + userid + "";
                int qty = 0;
                int subtotal = 0;
                int prc= 0;
                SqlDataReader ds = con.fn_reader(pd);
                while (ds.Read())
                {
                    qty = Convert.ToInt32(ds["quantity"]);
                    prc = Convert.ToInt32(ds["price"]);
                    subtotal = Convert.ToInt32(ds["total"]);
                }
                ds.Close();
               
                    string oi = "insert into OrderDetails (order_id,prod_id,quantity, price,subtotal) values("+orderid+"," + pdt + "," + qty + "," + prc + ","+subtotal+")";
                     int pl = con.fn_nonquery(oi);
                   
                }


            int delivery = 60;
            int grandtotal = total + delivery;

            string billno = "CF" + orderid;

            string bi = "insert into Bill (bill_no,user_id,subtotal,grandtotal) values('" + billno + "'," + userid + "," + total + "," + grandtotal + ")";
            int yo = con.fn_nonquery(bi);
            Session["billno"] = billno;

            string dl = "delete from Cart where user_id=" + userid + "";
            int dlt = con.fn_nonquery(dl);
            Response.Redirect("Bill.aspx");
        }
        }
    }     