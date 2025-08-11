using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.IO;
public partial class Admin_Admin_UI_Edit_Product : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            pnlThongTinSanPham.Visible = false;
        }
    }

    protected void btnTimKiem_Click(object sender, EventArgs e)
    {
        string sanPhamID = txtSanPhamID.Text.Trim();

        if (string.IsNullOrEmpty(sanPhamID))
        {
            lblMessage.Text = "Vui lòng nhập mã sản phẩm để tìm kiếm.";
            pnlThongTinSanPham.Visible = false;
            return;
        }

        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "SELECT * FROM SanPham WHERE SanPhamID = @SanPhamID";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            conn.Open();
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);

            SqlDataReader reader = cmd.ExecuteReader();
            if (reader.Read())
            {

                // Hiển thị thông tin từ cơ sở dữ liệu lên giao diện
                ddlDanhMucSanPham.Text = reader["DanhMucID"].ToString();
                lblSanPhamID.Text = reader["SanPhamID"].ToString();
                txtKieuDang.Text = reader["KieuDang"].ToString();
                txtMauSac.Text = reader["MauSac"].ToString();
                txtTenSanPham.Text = reader["TenSanPham"].ToString();
                txtMoTa.Text = reader["MoTa"].ToString();
                txtSLTonKho.Text = reader["SLTonKho"].ToString();
                txtNoiDung.Text = reader["NoiDung"].ToString();
                txtGiaGoc.Text = reader["GiaGoc"].ToString();
                txtPTGiam.Text = reader["PTGiam"].ToString();
                pnlThongTinSanPham.Visible = true;
                lblMessage.Text = "";
            }
            else
            {
                lblMessage.Text = "Không tìm thấy sản phẩm có mã là '" + sanPhamID + "'.";
                pnlThongTinSanPham.Visible = false;
            }
            reader.Close();
        }
    }

    protected void btnCapNhat_Click(object sender, EventArgs e)
    {
        string danhMucSanPhamInput = ddlDanhMucSanPham.SelectedValue;
        int danhMucSanPham;
        bool isValid = int.TryParse(danhMucSanPhamInput, out danhMucSanPham) && danhMucSanPham >= 1 && danhMucSanPham <= 6;
        // Lấy thông tin sản phẩm từ các TextBox
        string sanPhamID = txtSanPhamID.Text;
        string kieuDang = txtKieuDang.Text;
        string mauSac = txtMauSac.Text;
        string tenSanPham = txtTenSanPham.Text;
        string moTa = txtMoTa.Text;
        int soLuongTonKho = int.Parse(txtSLTonKho.Text);
        string hinhAnh = imgHinhAnh.ImageUrl;
        string noiDung = txtNoiDung.Text;
        decimal giaGoc = decimal.Parse(txtGiaGoc.Text);
        string phanTramGiamGiaInput = txtPTGiam.Text;
        int phanTramGiamGia = int.Parse(phanTramGiamGiaInput);
        string doHot = "";
        decimal khuyenMai = giaGoc * phanTramGiamGia / 100;
        decimal gia = giaGoc - khuyenMai;
        string viTriTrangChuInput = ddlViTriTrangChu.SelectedValue;

        if (!string.IsNullOrEmpty(ddlDoHot.SelectedValue))
        {
            doHot = ddlDoHot.SelectedValue;
        }

        // Chuỗi kết nối đến cơ sở dữ liệu
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        // Câu truy vấn SQL để cập nhật thông tin sản phẩm
        string query = @"UPDATE SanPham 
                 SET DanhMucID = @DanhMucID,
                     KieuDang = @KieuDang, 
                     MauSac = @MauSac, 
                     TenSanPham = @TenSanPham, 
                     MoTa = @MoTa, 
                     Gia = @Gia, 
                     SLTonKho = @SLTonKho, 
                     HinhAnh = @HinhAnh, 
                     NoiDung = @NoiDung, 
                     KhuyenMai = @KhuyenMai, 
                     GiaGoc = @GiaGoc, 
                     PTGiam = @PTGiam, 
                     Hot = @Hot, 
                     XuHuong = @XuHuong
                 WHERE SanPhamID = @SanPhamID";

        // Mở kết nối đến cơ sở dữ liệu
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            conn.Open();

            // Tạo đối tượng SqlCommand để thực thi câu truy vấn SQL
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                // Thêm các tham số vào câu truy vấn SQL
                cmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
                cmd.Parameters.AddWithValue("@DanhMucID", danhMucSanPham);
                cmd.Parameters.AddWithValue("@KieuDang", kieuDang);
                cmd.Parameters.AddWithValue("@MauSac", mauSac);
                cmd.Parameters.AddWithValue("@TenSanPham", tenSanPham);
                cmd.Parameters.AddWithValue("@MoTa", moTa);
                cmd.Parameters.AddWithValue("@Gia", gia);
                cmd.Parameters.AddWithValue("@SLTonKho", soLuongTonKho);
                cmd.Parameters.AddWithValue("@HinhAnh", hinhAnh);
                cmd.Parameters.AddWithValue("@NoiDung", noiDung);
                cmd.Parameters.AddWithValue("@KhuyenMai", khuyenMai);
                cmd.Parameters.AddWithValue("@GiaGoc", giaGoc);
                cmd.Parameters.AddWithValue("@PTGiam", phanTramGiamGia);
                cmd.Parameters.AddWithValue("@Hot", doHot);
                cmd.Parameters.AddWithValue("@XuHuong", viTriTrangChuInput);

                // Thực thi câu truy vấn SQL
                cmd.ExecuteNonQuery();
            }
        }

        // Hiển thị thông báo cập nhật thành công
        lblMessage.Text = "Cập nhật sản phẩm thành công!";
    }

    protected void btnTaoAnhMoi_Click(object sender, EventArgs e)
    {
        if (fileUploadHinhAnh.HasFile)
        {
            // Lưu tập tin hình ảnh vào thư mục trên máy chủ
            string fileName = Path.GetFileName(fileUploadHinhAnh.FileName);
            string path = Server.MapPath("/assets/img/" + fileName);
            fileUploadHinhAnh.SaveAs(path);

            // Cập nhật đường dẫn hình ảnh mới trong cơ sở dữ liệu
            string sanPhamID = lblSanPhamID.Text;
            string newImagePath = fileName;
            UpdateImagePathInDatabase(sanPhamID, newImagePath);

            // Hiển thị hình ảnh mới trên giao diện
            imgHinhAnh.ImageUrl = newImagePath;
        }
        else
        {
            // Hiển thị thông báo lỗi nếu người dùng không chọn tập tin hình ảnh
            lblMessage.Text = "Vui lòng chọn một tập tin hình ảnh để tải lên.";
        }
    }

        public void UpdateImagePathInDatabase(string sanPhamID, string imagePath)
    {
        // Chuỗi kết nối đến cơ sở dữ liệu
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        // Câu truy vấn SQL để cập nhật đường dẫn ảnh
        string query = "UPDATE SanPham SET HinhAnh = @HinhAnh WHERE SanPhamID = @SanPhamID";

        // Mở kết nối đến cơ sở dữ liệu
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            conn.Open();

            // Tạo đối tượng SqlCommand để thực thi câu truy vấn SQL
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                // Thêm các tham số vào câu truy vấn SQL
                cmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
                cmd.Parameters.AddWithValue("@HinhAnh", imagePath);

                // Thực thi câu truy vấn SQL
                cmd.ExecuteNonQuery();
            }
        }
    }

}