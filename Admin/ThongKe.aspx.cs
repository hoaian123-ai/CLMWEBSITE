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
using System.Web.Script.Services;
public partial class Admin_ThongKe : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadThongKeData();
            BindGridView();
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

    [WebMethod]
    public static List<ThongKeData> GetThongKeData()
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        List<ThongKeData> thongKeData = new List<ThongKeData>();

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            string query = "SELECT TenSanPham, LuotMua FROM SanPham";
            SqlCommand command = new SqlCommand(query, connection);
            connection.Open();
            SqlDataReader reader = command.ExecuteReader();
            while (reader.Read())
            {
                string productName = reader["TenSanPham"].ToString();
                string trimmedProductName = TrimProductName(productName, 20);
                thongKeData.Add(new ThongKeData
                {
                    TenSanPham = trimmedProductName,
                    LuotMua = Convert.ToInt32(reader["LuotMua"])
                });
            }
        }
        return thongKeData;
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

    protected void GridViewThongKe_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            string productName = DataBinder.Eval(e.Row.DataItem, "TenSanPham").ToString();

            string trimmedProductName = TrimProductName(productName, 20);

            e.Row.Cells[1].Text = trimmedProductName;
        }
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static List<DanhMucData> GetDanhMucData()
    {
        List<DanhMucData> danhMucData = new List<DanhMucData>();

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "SELECT SP.TenSanPham, SP.SLTonKho " +
                       "FROM SanPham SP " +
                       "JOIN DanhMucSanPham DSP ON SP.DanhMucID = DSP.DanhMucID";

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                connection.Open();
                SqlDataReader reader = command.ExecuteReader();
                while (reader.Read())
                {
                    danhMucData.Add(new DanhMucData
                    {
                        TenDanhMuc = reader["TenSanPham"].ToString(),
                        SoLuongTon = Convert.ToInt32(reader["SLTonKho"])
                    });
                }
            }
        }

        return danhMucData;
    }
}

public class DanhMucData
{
    public string TenDanhMuc { get; set; }
    public int SoLuongTon { get; set; }
}
public class ThongKeData
{
    public string TenSanPham { get; set; }
    public int LuotMua { get; set; }
}