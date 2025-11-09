using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ECommerce_App
{
    public partial class AllProducts : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            string cnf = ConfigurationManager.ConnectionStrings["dbconn"].ConnectionString;
            conn = new SqlConnection(cnf);
            conn.Open();
            if (!IsPostBack)
            {
            FetchAllProducts();
            }
        }

        protected void FetchAllProducts()
        {
            string q = "select * from product";
            SqlCommand cmd = new SqlCommand(q, conn);
            SqlDataReader dr = cmd.ExecuteReader();
            DataList1.DataSource = dr;
            DataList1.DataBind();
        }
        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            string pname, pcat, pic,dt,suser;
            double price, total_price;
            int qty;
            if(e.CommandName == "AddToCart")
            {
                string id = e.CommandArgument.ToString();
                string q = "exec FindProductById '" + id + "'";
                SqlCommand cmd = new SqlCommand(q, conn);
                SqlDataReader rd = cmd.ExecuteReader();

                if (rd.HasRows)
                {
                    rd.Read();
                    pname = rd["pname"].ToString();
                    pcat = rd["pcat"].ToString();
                    pic = rd["pic"].ToString();
                    price = double.Parse(rd["price"].ToString());

                    DropDownList dl = (DropDownList) e.Item.FindControl("DropDownList1");
                    qty = int.Parse(dl.SelectedValue.ToString());
                    total_price = price * qty;

                    dt = DateTime.Now.ToString("d-M-yyyy");
                    suser = Session["MyUser"].ToString();

                    string q1 = "exec AddToCartProc '"+ pname + "','"+ pcat + "','"+ total_price + "','"+qty+"','"+pic+"','"+dt+"','"+ suser + "','"+price+"'";
                    SqlCommand c = new SqlCommand(q1, conn);
                    c.ExecuteNonQuery();
                    Response.Redirect("Cart.aspx");
                }

            }
        }
    }
}