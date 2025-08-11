using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.IO;
using System.Text.RegularExpressions;

public partial class Admin_Admin_UI_Add_Product : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnAddProduct_Click(object sender, EventArgs e)
    {
        // Validate Danh Muc San Pham
        string danhMucSanPhamInput = ddlDanhMucSanPham.SelectedValue;
        int danhMucSanPham;
        bool isValid = int.TryParse(danhMucSanPhamInput, out danhMucSanPham) && danhMucSanPham >= 1 && danhMucSanPham <= 6;

        // Validate other fields
        string tenSanPham = txtTenSanPham.Text.Trim();
        string kieuDang = txtKieuDang.Text.Trim();
        string mauSac = txtMauSac.Text.Trim();
        string moTaSanPham = txtMoTaSanPham.Text.Trim();
        string soLuongTonKhoInput = txtSoLuongTonKho.Text.Trim();
        string noiDung = txtNoiDung.Text.Trim();
        string giaGocInput = txtGiaGoc.Text.Trim();
        string phanTramGiamGiaInput = txtPhanTramGiamGia.Text.Trim();
        string viTriTrangChuInput = ddlViTriTrangChu.SelectedValue;
        string doHot = "";

        // Regular expression for Vietnamese currency format
        Regex regexCurrency = new Regex(@"^\d{1,3}(?:\.\d{3})*(?:\,\d{2})?$");

        // Validate required fields
        if (string.IsNullOrEmpty(tenSanPham) || string.IsNullOrEmpty(kieuDang) || string.IsNullOrEmpty(mauSac) ||
            string.IsNullOrEmpty(moTaSanPham) || string.IsNullOrEmpty(soLuongTonKhoInput) ||
            string.IsNullOrEmpty(noiDung) || string.IsNullOrEmpty(giaGocInput) || string.IsNullOrEmpty(phanTramGiamGiaInput))
        {
            lblMessage.Text = "Vui lòng điền đầy đủ thông tin vào các trường.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
            return;
        }

        if (!string.IsNullOrEmpty(ddlDoHot.SelectedValue))
        {
            doHot = ddlDoHot.SelectedValue;
        }

        // Validate currency format
        if (!regexCurrency.IsMatch(giaGocInput))
        {
            lblMessage.Text = "Giá Gốc phải nhập theo định dạng tiền VNĐ.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
            return;
        }

        // Convert currency to decimal
        int phanTramGiamGia = int.Parse(phanTramGiamGiaInput);
        decimal giaGoc = decimal.Parse(giaGocInput.Replace(".", "").Replace(",", "."));
        decimal khuyenMai = giaGoc * phanTramGiamGia / 100;
        decimal giaTien = giaGoc - khuyenMai;

        // Validate integer fields
        int soLuongTonKho;
        if (!int.TryParse(soLuongTonKhoInput, out soLuongTonKho) || !int.TryParse(phanTramGiamGiaInput, out phanTramGiamGia))
        {
            lblMessage.Text = "Số lượng tồn kho hoặc Phần trăm giảm giá phải là số nguyên.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
            return;
        }

        string hinhAnhSanPham = UploadImage();

        // Insert data into database
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            conn.Open();

            // Lấy ID lớn nhất hiện tại
            string getMaxIdQuery = "SELECT MAX(CAST(SUBSTRING(SanPhamID, 3, LEN(SanPhamID) - 2) AS INT)) FROM SanPham";
            SqlCommand getMaxIdCmd = new SqlCommand(getMaxIdQuery, conn);
            object result = getMaxIdCmd.ExecuteScalar();
            int maxId = result != DBNull.Value ? Convert.ToInt32(result) : 0;

            // Tạo ID mới
            string newId = "SP" + (maxId + 1).ToString("D2");

            // Câu lệnh INSERT với ID mới
            string query = "INSERT INTO SanPham (SanPhamID, DanhMucID, TenSanPham, KieuDang, MauSac, MoTa, Gia, SLTonKho, HinhAnh, NoiDung, KhuyenMai, GiaGoc, PTGiam, Hot, XuHuong) " +
                           "VALUES (@SanPhamID, @DanhMucID, @TenSanPham, @KieuDang, @MauSac, @MoTaSanPham, @GiaTien, @SoLuongTonKho, @HinhAnhSanPham, @NoiDung, @KhuyenMai, @GiaGoc, @PhanTramGiamGia, @DoHot, @XuHuong)";

            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@SanPhamID", newId);
            cmd.Parameters.AddWithValue("@DanhMucID", danhMucSanPham);
            cmd.Parameters.AddWithValue("@TenSanPham", tenSanPham);
            cmd.Parameters.AddWithValue("@KieuDang", kieuDang);
            cmd.Parameters.AddWithValue("@MauSac", mauSac);
            cmd.Parameters.AddWithValue("@MoTaSanPham", moTaSanPham);
            cmd.Parameters.AddWithValue("@GiaTien", giaTien);
            cmd.Parameters.AddWithValue("@SoLuongTonKho", soLuongTonKho);
            cmd.Parameters.AddWithValue("@HinhAnhSanPham", hinhAnhSanPham);
            cmd.Parameters.AddWithValue("@NoiDung", noiDung);
            cmd.Parameters.AddWithValue("@KhuyenMai", khuyenMai);
            cmd.Parameters.AddWithValue("@GiaGoc", giaGoc);
            cmd.Parameters.AddWithValue("@PhanTramGiamGia", phanTramGiamGia);
            cmd.Parameters.AddWithValue("@DoHot", doHot); 
            cmd.Parameters.AddWithValue("@XuHuong", viTriTrangChuInput);

            cmd.ExecuteNonQuery();
        }

        lblMessage.Text = "Thêm sản phẩm thành công!";
        lblMessage.ForeColor = System.Drawing.Color.Green;
    }

    private string UploadImage()
    {
        if (fileUploadHinhAnh.HasFile)
        {
            string fileName = Path.GetFileName(fileUploadHinhAnh.PostedFile.FileName);
            string newFileName = GetUniqueFileName(fileName);
            string directoryPath = Server.MapPath("/assets/img/");
            string filePath = Path.Combine(directoryPath, newFileName);

            if (!Directory.Exists(directoryPath))
            {
                Directory.CreateDirectory(directoryPath);
            }

            fileUploadHinhAnh.SaveAs(filePath);

            imgPreview.ImageUrl = newFileName;
            imgPreview.Visible = true;
            return newFileName;
        }
        return null;
    }

    private string GetUniqueFileName(string fileName)
    {
        string newFileName = fileName;
        int count = 1;
        string directoryPath = Server.MapPath("/assets/img/");
        string filePath = Path.Combine(directoryPath, newFileName);

        while (File.Exists(filePath))
        {
            newFileName = Path.GetFileNameWithoutExtension(fileName) + "_" + count.ToString() + Path.GetExtension(fileName);
            filePath = Path.Combine(directoryPath, newFileName);
            count++;
        }

        return newFileName;
    }

}

