using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Configuration;
using System.Data;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI.WebControls;

public partial class UserUI_HienThi : System.Web.UI.UserControl
{
    public static HTQLBHDataContext db = new HTQLBHDataContext();
    public static SanPham listTimKiem = new SanPham();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Kiểm tra xem tham số keyword có tồn tại trong URL không
            if (!string.IsNullOrEmpty(Request.QueryString["keyword"]))
            {
                // Lấy giá trị của tham số keyword từ URL
                string keyword = Request.QueryString["keyword"];

                // Tiến hành tìm kiếm sản phẩm và hiển thị kết quả
                PerformProductSearch(keyword);
            }
        }
    }

    private void PerformProductSearch(string keyword)
    {
        // Kết nối đến cơ sở dữ liệu
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            connection.Open();

            // Tạo câu truy vấn SQL
            string query = "SELECT * FROM SanPham WHERE ";

            // Tạo điều kiện tìm kiếm để kiểm tra xem mỗi từ trong keyword có xuất hiện trong tên sản phẩm không
            string[] keywords = keyword.Split(' '); // Tách từ khóa thành các từ riêng biệt

            // Tạo điều kiện tìm kiếm cho mỗi từ trong keyword
            for (int i = 0; i < keywords.Length; i++)
            {
                if (i > 0)
                {
                    query += " AND ";
                }
                query += "TenSanPham LIKE @Keyword" + i;
            }

            SqlCommand command = new SqlCommand(query, connection);

            // Thêm các tham số tương ứng cho mỗi từ trong keyword
            for (int i = 0; i < keywords.Length; i++)
            {
                command.Parameters.AddWithValue("@Keyword" + i, "%" + keywords[i] + "%");
            }

            // Thực thi câu truy vấn SQL và đọc dữ liệu
            SqlDataReader reader = command.ExecuteReader();

            // Tạo DataTable để lưu trữ dữ liệu từ SqlDataReader
            DataTable dataTable = new DataTable();
            dataTable.Load(reader);

            // Thiết lập DataSource cho GridView và gọi DataBind để hiển thị dữ liệu
            ProductGridView.DataSource = dataTable;
            ProductGridView.DataBind();
            if (dataTable.Rows.Count > 0)
            {
                // Lấy dòng đầu tiên từ DataTable và chuyển đổi thành đối tượng SanPham
                DataRow firstRow = dataTable.Rows[0];
                listTimKiem = new SanPham
                {
                    SanPhamID = firstRow["SanPhamID"] .ToString(),
                    // Gán các trường dữ liệu khác ở đây nếu cần thiết
                };
            }
            reader.Close();
        }
    }
}
