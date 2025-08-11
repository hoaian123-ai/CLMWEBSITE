using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.Services;
using System.Data;
public partial class Admin_Admin_UI_ThongKe : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadThongKeData();
            BindGridView();
        }
    }
    protected void GridViewThongKe_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            string productName = DataBinder.Eval(e.Row.DataItem, "TenSanPham").ToString();

            string trimmedProductName = TrimProductName(productName, 50);

            e.Row.Cells[1].Text = trimmedProductName;
        }
    }

    private static string TrimProductName(string productName, int maxLength)
    {
        if (productName.Length <= maxLength)
        {
            return productName;
        }
        else
        {
            return productName.Substring(0, maxLength) + "...";
        }
    }

    private void LoadThongKeData()
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "SELECT ThongKeID, LoaiThongKe, DuLieu FROM ThongKe";

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                connection.Open();
                SqlDataReader reader = command.ExecuteReader();
                GridViewThongKe.DataSource = reader;
                GridViewThongKe.DataBind();
            }
        }
    }

    private void BindGridView()
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            string query = "SELECT SanPhamID, TenSanPham, LuotMua FROM SanPham";
            SqlDataAdapter adapter = new SqlDataAdapter(query, connection);
            DataTable dt = new DataTable();
            adapter.Fill(dt);
            GridViewThongKe.DataSource = dt;
            GridViewThongKe.DataBind();
        }
    }
}

public class ThongKeData
{
    public string TenSanPham { get; set; }
    public int LuotMua { get; set; }
}