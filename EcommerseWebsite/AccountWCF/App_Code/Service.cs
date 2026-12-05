using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;
using System.Data;
using System.Data.SqlClient;

// NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service" in code, svc and config file together.
public class Service : IService
{
	SqlConnection con = new SqlConnection(@"server=ACERNITRO5\SQLEXPRESS;database=Ecommerse;Integrated Security=true");

	public string GetBalance(int userid, string accno)
	{
		string str = "select balance from Account where acc_no='" + accno + "' and user_id="+userid+"";
		SqlCommand cmd = new SqlCommand(str, con);
		con.Open();
		SqlDataReader dr = cmd.ExecuteReader();
		string bal = "";
		while (dr.Read())
		{
			bal = dr["balance"].ToString();
		}
		dr.Close();
		con.Close();
		return bal;
	}

	public bool UpdateBalance(int userid, string accno, int amount)
	{

			string str = "select balance from Account where acc_no='" + accno + "' and user_id=" + userid;
			SqlCommand cmd = new SqlCommand(str, con);
			con.Open();
			SqlDataReader dr = cmd.ExecuteReader();
			int balance = 0;
		    bool found = false;
		   while (dr.Read())
			{
				balance = Convert.ToInt32(dr["balance"]);
			    found = true;
		}
			dr.Close();
			con.Close();
			if (balance >= amount && found==true)
			{
				string upd = "update Account set balance=balance-" + amount + " where acc_no='" + accno + "' and user_id=" + userid;
				con.Open();
			SqlCommand cmd1 = new SqlCommand(upd, con);
			int a = cmd1.ExecuteNonQuery();
			con.Close();
			return a > 0;
		    }
		return false;
			}

	public string GetData(int value)
	{
		return string.Format("You entered: {0}", value);
	}

	public CompositeType GetDataUsingDataContract(CompositeType composite)
	{
		if (composite == null)
		{
			throw new ArgumentNullException("composite");
		}
		if (composite.BoolValue)
		{
			composite.StringValue += "Suffix";
		}
		return composite;
	}
}
