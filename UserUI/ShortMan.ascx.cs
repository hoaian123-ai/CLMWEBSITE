using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

public partial class UserUI_ShortMan : System.Web.UI.UserControl
{
    public static HTQLBHDataContext db = new HTQLBHDataContext();
    public static List<DanhMucSanPham> ListDM = new List<DanhMucSanPham>();
    public static List<SanPham> listQuanNam = new List<SanPham>();
    public static List<SanPham> listQuanNam1 = new List<SanPham>();
    protected void Page_Load(object sender, EventArgs e)
    {
        LoadDataXH1();
        LoadDataXH();

    }


    void LoadDataXH()
    {
        var data = from q in db.SanPhams
                   where q.DanhMucID == 1 || q.TenSanPham == "%quần%"
                   select q;

        if (data != null && data.Count() > 0)
        {
            listQuanNam = data.ToList();
        }
    }
    void LoadDataXH1()
    {
        var data = from q in db.SanPhams
                   where q.Hot == "Nổi Bật"
                   select q;

        if (data != null && data.Count() > 0)
        {
            listQuanNam1 = data.ToList();
        }
    }

    protected void btnGioHang_Click(object sender, EventArgs e)
    {

        if (Session["TaiKhoanID"] == null)
        {
            Response.Redirect("~/DangNhap.aspx");
            return;
        }

        string spid1 = hidSanPhamID.Value;
        SanPham sanPham = listQuanNam.Find(item => item.SanPhamID == spid1);
        if (sanPham != null)
        {
            int taiKhoanID = Convert.ToInt32(Session["TaiKhoanID"]);
            string sanPhamID = spid1;
            int soLuong = 1;
            int tongTien = Convert.ToInt32(soLuong * sanPham.Gia);
            string kichThuoc = DropDownList.SelectedValue;
            string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string getMaxGioHangIDQuery = "SELECT MAX(GioHangID) FROM GioHang";
                SqlCommand getMaxGioHangIDCmd = new SqlCommand(getMaxGioHangIDQuery, con);
                object maxGioHangIDResult = getMaxGioHangIDCmd.ExecuteScalar();
                int maxGioHangID;

                if (maxGioHangIDResult != DBNull.Value && maxGioHangIDResult != null)
                {
                    maxGioHangID = Convert.ToInt32(maxGioHangIDResult);
                }
                else
                {
                    maxGioHangID = 0;
                }

                int newGioHangID = maxGioHangID + 1;

                string query = "INSERT INTO GioHang (GioHangID, TaiKhoanID, Ngaytao, TongTien, SanPhamID, SoLuong, KichThuoc) VALUES (@GioHangID, @TaiKhoanID, @NgayTao,@TongTien, @SanPhamID, @SoLuong, @KichThuoc)";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@GioHangID", newGioHangID);
                cmd.Parameters.AddWithValue("@TaiKhoanID", taiKhoanID);
                cmd.Parameters.AddWithValue("@Ngaytao", DateTime.Now);
                cmd.Parameters.AddWithValue("@TongTien", tongTien);
                cmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
                cmd.Parameters.AddWithValue("@SoLuong", soLuong);
                cmd.Parameters.AddWithValue("@KichThuoc", kichThuoc);

                cmd.ExecuteNonQuery();
                con.Close();
            }
            Response.Redirect("GioHang.aspx");
        }
        else
        {
            Response.Write("<script>alert('Sản phẩm không tồn tại');</script>");
            Response.Redirect("TrangChu.aspx");
        }

    }
}