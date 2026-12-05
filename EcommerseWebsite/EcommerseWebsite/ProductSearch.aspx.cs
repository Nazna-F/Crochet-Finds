
using System;
using System.Collections.Generic;
using System.Data;
using System.Web.Script.Serialization;

namespace EcommerseWebsite
{
    public partial class ProductSearch : System.Web.UI.Page
    {
        DBconnection con = new DBconnection();

        protected void Page_Load(object sender, EventArgs e)
        {
            // When a user clicks a search result
            string selectedId = Request.QueryString["select"];

            if (!string.IsNullOrEmpty(selectedId))
            {
                int prodid;

                if (int.TryParse(selectedId, out prodid))
                {
                    Session["prodid"] = prodid.ToString();
                    Response.Redirect("ProductDetails.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }
            }

            // Normal product search
            string search = Request.QueryString["q"];

            List<object> products = new List<object>();

            if (!string.IsNullOrWhiteSpace(search))
            {
                search = search.Replace("'", "''");

                string query = "select top 10 prod_id, prod_name from Product where prod_name like '%" + search + "%'";

                DataSet ds = con.fn_adapter(query);

                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    products.Add(new
                    {
                        id = dr["prod_id"].ToString(),
                        name = dr["prod_name"].ToString()
                    });
                }
            }

            JavaScriptSerializer js = new JavaScriptSerializer();

            Response.ContentType = "application/json";
            Response.Write(js.Serialize(products));

            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
