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
    public partial class Account : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            
                if (!IsPostBack)
                {
                    string userid = Session["userid"].ToString();
                    string billno = Session["billno"].ToString();
                    string sb = "select subtotal from Bill where user_id=" + userid + " and bill_no='" + billno + "'";
                    string sp = con.fn_scalar(sb);
                    lblSubtotal.Text = "₹"+sp;


                   string totalq = "select grandtotal from Bill where bill_no='" + billno + "' and user_id=" + userid;
                    string total = con.fn_scalar(totalq);
                    lblTotal.Text = "₹"+total;

                   lblBillNo.Text = billno;
                   lblDelivery.Text = "₹60";

                string q = "select acc_no, ifsc_code from Account where user_id=" + userid;
                    SqlDataReader dr = con.fn_reader(q);
                    if(dr.Read())
                    {
                        divAccountForm.Visible = false;
                        divAccountDetails.Visible = true;

                        lblAccNo.Text = dr["acc_no"].ToString();
                        lblIfsc.Text = dr["ifsc_code"].ToString();
                    }
                    else
                    {
                        divAccountForm.Visible = true;
                        divAccountDetails.Visible = false;
                    }

                    dr.Close();
                }
            }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string orderid = Session["orderid"].ToString();
            string userid = Session["userid"].ToString();

            string ac = "select acc_no, ifsc_code from Account where user_id=" + userid;
            SqlDataReader ds = con.fn_reader(ac);
            string acc = "";
            string ifsc = "";
            string accno = "";
            while(ds.Read())
            {
                acc = ds["acc_no"].ToString();
                ifsc = ds["ifsc_code"].ToString();
            }
            ds.Close();

            if (acc == null || acc == "")
            {
                accno = txtAccNo.Text;

                ifsc = txtIfsc.Text;
                int balance = Convert.ToInt32(txtBalance.Text);

                string ins = "insert into Account(user_id,acc_no,ifsc_code,balance) values(" +
                             userid + ",'" + accno + "','" + ifsc + "'," + balance + ")";

                int i = con.fn_nonquery(ins);
            }
            else
            {
                accno = acc;
                txtIfsc.Text = ifsc;
            }

            string billno = Session["billno"].ToString();
            string totalq = "select grandtotal from Bill where bill_no='" +billno + "' and user_id=" + userid;
            string total = con.fn_scalar(totalq);
            int amount = Convert.ToInt32(total);

            

            BankService.ServiceClient obj = new BankService.ServiceClient();
            string b = obj.GetBalance(Convert.ToInt32(userid), accno);
            int bl = Convert.ToInt32(b);
            bool result = false;

            if (bl >= amount)
            {
                result = obj.UpdateBalance(Convert.ToInt32(userid), accno, amount);
            }
            else
            {
                lblMessage.Visible = true;
                lblMessage.Text = "Insufficient balance!";
            }

            if (result == false)
            {
                if (bl >= amount)
                {
                    lblMessage.Visible = true;
                    lblMessage.Text = "Payment failed!";
                }
                return;
            }

            string pds = "select OrderDetails.prod_id from OrderDetails inner join Orders on OrderDetails.order_id=Orders.order_id where Orders.user_id=" + userid + " and Orders.order_id=" + orderid + " and Orders.order_status='ordered'";
            SqlDataReader dr = con.fn_reader(pds);
            List<int> lst = new List<int>();
            while (dr.Read())
            {
                lst.Add(Convert.ToInt32(dr["prod_id"]));
            }
            dr.Close();
            foreach (int pd in lst)
            {
                string qt = "select OrderDetails.quantity from OrderDetails inner join Orders on OrderDetails.order_id=Orders.order_id where Orders.user_id=" + userid + " and Orders.order_id=" + orderid + " and OrderDetails.prod_id=" + pd + " and Orders.order_status='ordered'";
                string qua = con.fn_scalar(qt);
                int quantity = Convert.ToInt32(qua);

                string st = "select stock from Product where prod_id=" + pd + "";
                string sto = con.fn_scalar(st);
                int stock = Convert.ToInt32(sto);
                int sto_bal = stock - quantity;

                string upd = "update Product set stock=" + sto_bal + " where prod_id=" + pd + "";
                int ups = con.fn_nonquery(upd);


            }
            
            string up = "update Orders set order_status='paid' where order_id=" + orderid + " and user_id=" + userid + " and order_status='ordered'";

            int upsd = con.fn_nonquery(up);
            if (upsd > 0)
            {
                Response.Redirect("~/OrderSuccess.aspx");
            }
            else
            {
                lblMessage.Visible = true;
                lblMessage.Text = "Order placement failed!";
            }
        }
    }
    }