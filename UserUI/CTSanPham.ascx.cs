using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;

public partial class UserUI_CTSanPham : System.Web.UI.UserControl
{
    public static HTQLBHDataContext db = new HTQLBHDataContext();
    public static SanPham infoQuanAo = new SanPham();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            try
            {
                // Kiểm tra xem có tham số SanPhamID được truyền từ URL không
                if (Request.QueryString["SanPhamID"] != null && !string.IsNullOrEmpty(Request.QueryString["SanPhamID"]))
                {
                    string sanPhamID = Request.QueryString["SanPhamID"];
                    LoadData(sanPhamID);

                    if (Session["TaiKhoanID"] != null)
                    {
                        int taiKhoanID = Convert.ToInt32(Session["TaiKhoanID"]);

                        bool daXem = KiemTraDaXemSanPham(sanPhamID, taiKhoanID);

                        if (!daXem)
                        {
                            CapNhatLuotXemSanPham(sanPhamID);
                            LuuThongTinDaXem(sanPhamID, taiKhoanID);
                        }
                    }

                    LoadReviews();
                }
                else
                {
                    Response.Redirect("TrangChu.aspx");
                }
            }
            catch (Exception ex)
            {
                // Xử lý ngoại lệ và chuyển hướng về trang chủ
                Response.Redirect("TrangChu.aspx");
            }

            // Khởi tạo danh sách giỏ hàng nếu chưa tồn tại
            if (Session["GioHang"] == null)
            {
                Session["GioHang"] = new List<ChiTietGioHang>();
            }
        }
    }

    private bool KiemTraDaXemSanPham(string sanPhamID, int taiKhoanID)
    {
        bool daXem = false;

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT COUNT(*) FROM DaXem WHERE SanPhamID = @SanPhamID AND TaiKhoanID = @TaiKhoanID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
            cmd.Parameters.AddWithValue("@TaiKhoanID", taiKhoanID);
            con.Open();
            int count = (int)cmd.ExecuteScalar();
            if (count > 0)
            {
                daXem = true;
            }
        }

        return daXem;
    }

    private void CapNhatLuotXemSanPham(string sanPhamID)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "UPDATE SanPham SET LuotXem = ISNULL(LuotXem, 0) + 1 WHERE SanPhamID = @SanPhamID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
            con.Open();
            cmd.ExecuteNonQuery();
        }
    }

    private void LuuThongTinDaXem(string sanPhamID, int taiKhoanID)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "INSERT INTO DaXem (SanPhamID, TaiKhoanID) VALUES (@SanPhamID, @TaiKhoanID)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
            cmd.Parameters.AddWithValue("@TaiKhoanID", taiKhoanID);
            con.Open();
            cmd.ExecuteNonQuery();
        }
    }

    // Load dữ liệu sản phẩm từ cơ sở dữ liệu
    void LoadData(string IdQuanAoInput)
    {
        var data = db.SanPhams.FirstOrDefault(q => q.SanPhamID == IdQuanAoInput.ToString());
        if (data != null)
        {
            infoQuanAo = data;
        }
        else
        {
            Response.Redirect("TrangChu.aspx");
        }
    }

    protected void btnDatHang_Click(object sender, EventArgs e)
    {
        if (Session["TaiKhoanID"] != null)
        {
            if (infoQuanAo != null)
            {
                int soLuong;
                if (int.TryParse(txtSL.Text, out soLuong) && soLuong > 0)
                {
                    if (soLuong > infoQuanAo.SLTonKho)
                    {
                        lblMessage.Text = "Số lượng nhập vào lớn hơn số lượng tồn kho.";
                        lblMessage.Visible = true;
                        return;
                    }

                    Session["SanPhamID"] = infoQuanAo.SanPhamID;
                    Session["SoLuong"] = txtSL.Text;
                    Session["Size"] = DropDownList.SelectedValue;

                    int taiKhoanID = Convert.ToInt32(Session["TaiKhoanID"]);
                    TaiKhoan tk = db.TaiKhoans.FirstOrDefault(t => t.TaiKhoanID == taiKhoanID);
                    Session["DiaChi"] = tk.DiaChi;

                    Response.Redirect("DatHang.aspx");
                }
                else
                {
                    lblMessage.Text = "Số lượng nhập vào không hợp lệ.";
                    lblMessage.Visible = true;
                    return;
                }

            }
            else
            {
                Response.Redirect("TrangChu.aspx");
            }

        }
        else
        {
            Response.Redirect("DangNhap.aspx");
        }
    }

    protected void btnGioHang_Click(object sender, EventArgs e)
    {
        // Kiểm tra xem người dùng đã đăng nhập chưa
        if (Session["TaiKhoanID"] == null)
        {
            Response.Redirect("~/DangNhap.aspx");
            return;
        }

        // Kiểm tra sản phẩm có tồn tại không
        if (infoQuanAo != null)
        {
            int taiKhoanID = Convert.ToInt32(Session["TaiKhoanID"]);
            string sanPhamID = Request.QueryString["SanPhamID"];
            int soLuong = Convert.ToInt32(txtSL.Text);
            int tongTien = Convert.ToInt32(soLuong * infoQuanAo.Gia);
            string kichThuoc = DropDownList.SelectedValue;

            // Kiểm tra số lượng
            if (soLuong <= 0)
            {
                lblMessage.Text = "Số lượng không hợp lệ.";
                lblMessage.Visible = true;
                return;
            }

            // Kiểm tra số lượng tồn kho
            if (soLuong > infoQuanAo.SLTonKho)
            {
                lblMessage.Text = "Số lượng sản phẩm vượt quá số lượng tồn kho.";
                lblMessage.Visible = true;
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string getMaxGioHangIDQuery = "SELECT MAX(GioHangID) FROM GioHang";
                SqlCommand getMaxGioHangIDCmd = new SqlCommand(getMaxGioHangIDQuery, con);
                object maxGioHangIDResult = getMaxGioHangIDCmd.ExecuteScalar();
                int maxGioHangID = (maxGioHangIDResult != DBNull.Value && maxGioHangIDResult != null) ? Convert.ToInt32(maxGioHangIDResult) : 0;
                int newGioHangID = maxGioHangID + 1;

                string query = "INSERT INTO GioHang (GioHangID, TaiKhoanID, Ngaytao, TongTien, SanPhamID, SoLuong, KichThuoc) VALUES (@GioHangID, @TaiKhoanID, @NgayTao, @TongTien, @SanPhamID, @SoLuong, @KichThuoc)";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@GioHangID", newGioHangID);
                cmd.Parameters.AddWithValue("@TaiKhoanID", taiKhoanID);
                cmd.Parameters.AddWithValue("@NgayTao", DateTime.Now);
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
            // Nếu không tìm thấy sản phẩm, hiển thị thông báo lỗi và chuyển hướng về trang chủ
            lblMessage.Text = "Sản phẩm không tồn tại.";
            lblMessage.Visible = true;
            Response.Redirect("TrangChu.aspx");
        }
    }

    private void LoadReviews()
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"
        SELECT 
            tk.TenDangNhap, 
            dg.SoSao, 
            dg.NoiDung 
        FROM 
            DanhGia dg 
        JOIN 
            TaiKhoan tk ON dg.TaiKhoanID = tk.TaiKhoanID 
        WHERE 
            dg.SanPhamID = @SanPhamID";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@SanPhamID", infoQuanAo.SanPhamID.ToString());

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptReviews.DataSource = dt;
            rptReviews.DataBind();

            // Tính điểm đánh giá trung bình
            if (dt.Rows.Count > 0)
            {
                double totalRating = 0;
                foreach (DataRow row in dt.Rows)
                {
                    totalRating += Convert.ToDouble(row["SoSao"]);
                }
                double averageRating = totalRating / dt.Rows.Count;
                lblDiemDanhGia.Text = averageRating.ToString("0.0");
            }
            else
            {
                lblDiemDanhGia.Text = "Chưa có đánh giá";
            }
        }
    }

}
