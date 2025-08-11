using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Collections.Generic;
using System.Linq;
using System.Web.Services;
using System.Web.Script.Services;
public partial class UserUI_cart : System.Web.UI.UserControl
{
    public static SanPham sp = new SanPham();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCart();
        }
    }

    private void LoadCart()
    {
        if (Session["TaiKhoanID"] == null)
        {
            Response.Redirect("~/DangNhap.aspx");
            return;
        }

        int taiKhoanID = Convert.ToInt32(Session["TaiKhoanID"]);
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"
                SELECT gh.GioHangID, sp.SanPhamID, sp.TenSanPham, sp.HinhAnh, gh.SoLuong, sp.Gia, sp.MoTa, sp.MauSac, gh.KichThuoc 
                FROM GioHang gh 
                JOIN SanPham sp ON gh.SanPhamID = sp.SanPhamID 
                WHERE gh.TaiKhoanID = @TaiKhoanID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@TaiKhoanID", taiKhoanID);

            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();
            gvCart.DataSource = reader;
            gvCart.DataBind();
        }
    }

    protected void gvCart_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            DropDownList ddlKichThuoc = (DropDownList)e.Row.FindControl("ddlKichThuoc");
            if (ddlKichThuoc != null)
            {
                string kichThuoc = DataBinder.Eval(e.Row.DataItem, "KichThuoc").ToString();
                ListItem item = ddlKichThuoc.Items.FindByValue(kichThuoc);
                if (item != null)
                {
                    ddlKichThuoc.SelectedValue = kichThuoc.ToString();
                    item.Selected = true;
                }
            }

            HyperLink productNameLink = (HyperLink)e.Row.FindControl("productNameLink");
            if (productNameLink != null)
            {
                string sanPhamID = DataBinder.Eval(e.Row.DataItem, "SanPhamID").ToString();
                productNameLink.NavigateUrl = string.Format("/CTSP.aspx?SanPhamID={0}", sanPhamID);
            }
        }
    }

    protected void ddlKichThuoc_SelectedIndexChanged(object sender, EventArgs e)
    {
        DropDownList ddlKichThuoc = (DropDownList)sender;
        GridViewRow row = (GridViewRow)ddlKichThuoc.NamingContainer;
        int gioHangID = Convert.ToInt32(gvCart.DataKeys[row.RowIndex].Value);
        string kichThuoc = ddlKichThuoc.SelectedValue.ToString();

        UpdateDatabase(gioHangID, kichThuoc.ToString());
    }

    protected void BtnDelete_Click(object sender, EventArgs e)
    {
        Button btnDelete = (Button)sender;
        int gioHangID = Convert.ToInt32(btnDelete.CommandArgument);

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "DELETE FROM GioHang WHERE GioHangID = @GioHangID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@GioHangID", gioHangID);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        LoadCart();
        CalculateTotalPrice();
    }

    private void CalculateTotalPrice()
    {
        decimal total = 0;
        foreach (GridViewRow row in gvCart.Rows)
        {
            Label lblGia = row.FindControl("lblGia") as Label;
            Label lblSoLuong = row.FindControl("lblSoLuong") as Label;

            if (lblGia != null && lblSoLuong != null)
            {
                decimal gia = Convert.ToDecimal(lblGia.Text.Replace(" VNĐ", "").Replace(",", ""));
                int soLuong = Convert.ToInt32(lblSoLuong.Text);
                
                total += gia * soLuong;
            }
        }

        lblTongGia.Text = String.Format("{0:N0} VNĐ", total);
        if (gvCart.Rows.Count == 0)
        {
            lblEmptyCart.Visible = true;
            pnlCart.Visible = false;
        }
        else
        {
            lblEmptyCart.Visible = false;
            pnlCart.Visible = true;
        }
    }

    protected void TxtSoLuong_TextChanged(object sender, EventArgs e)
    {
        TextBox txtSoLuong = (TextBox)sender;
        GridViewRow row = (GridViewRow)txtSoLuong.NamingContainer;
        int gioHangID = Convert.ToInt32(gvCart.DataKeys[row.RowIndex].Value);
        int soLuong = Convert.ToInt32(txtSoLuong.Text);

        UpdateDatabase(gioHangID, soLuong);
    }

    protected void BtnMinus_Click(object sender, EventArgs e)
    {
        Button btnMinus = (Button)sender;
        GridViewRow row = (GridViewRow)btnMinus.NamingContainer;
        Label lblSoLuong = (Label)row.FindControl("lblSoLuong");
        int soLuong = Convert.ToInt32(lblSoLuong.Text);
        if (soLuong > 0)
        {
            soLuong--;
            lblSoLuong.Text = soLuong.ToString();
            UpdateQuantity(row, soLuong);
        }
    }

    protected void BtnPlus_Click(object sender, EventArgs e)
    {
        Button btnPlus = (Button)sender;
        GridViewRow row = (GridViewRow)btnPlus.NamingContainer;
        Label lblSoLuong = (Label)row.FindControl("lblSoLuong");
        int soLuong = Convert.ToInt32(lblSoLuong.Text);
        soLuong++;
        lblSoLuong.Text = soLuong.ToString();
        UpdateQuantity(row, soLuong);
    }

    private void UpdateQuantity(GridViewRow row, int soLuong)
    {
        int gioHangID = Convert.ToInt32(gvCart.DataKeys[row.RowIndex].Value);
        UpdateDatabase(gioHangID, soLuong);
        CalculateTotalPrice();
    }

    protected void btnDatHangCuaGio_Click(object sender, EventArgs e)
    {
        if (Session["TaiKhoanID"] == null)
        {
            Response.Redirect("~/DangNhap.aspx");
            return;
        }

        int taiKhoanID = Convert.ToInt32(Session["TaiKhoanID"]);
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();

            string queryTaiKhoan = "SELECT TenDangNhap, SoDienThoai, DiaChi FROM TaiKhoan WHERE TaiKhoanID = @TaiKhoanID";
            SqlCommand cmdTaiKhoan = new SqlCommand(queryTaiKhoan, con);
            cmdTaiKhoan.Parameters.AddWithValue("@TaiKhoanID", taiKhoanID);

            SqlDataReader readerTaiKhoan = cmdTaiKhoan.ExecuteReader();
            if (!readerTaiKhoan.Read())
            {
                Response.Redirect("~/DangNhap.aspx");
                return;
            }

            string tenKhach = readerTaiKhoan["TenDangNhap"].ToString();
            string soDienThoai = readerTaiKhoan["SoDienThoai"].ToString();
            string diaChi = readerTaiKhoan["DiaChi"].ToString();
            readerTaiKhoan.Close();

            string queryGioHang = "SELECT * FROM GioHang WHERE TaiKhoanID = @TaiKhoanID";
            SqlCommand cmdGioHang = new SqlCommand(queryGioHang, con);
            cmdGioHang.Parameters.AddWithValue("@TaiKhoanID", taiKhoanID);

            SqlDataReader reader = cmdGioHang.ExecuteReader();
            List<dynamic> gioHangItems = new List<dynamic>();

            while (reader.Read())
            {
                gioHangItems.Add(new
                {
                    GioHangID = Convert.ToInt32(reader["GioHangID"]),
                    NgayTao = Convert.ToDateTime(reader["NgayTao"]),
                    TongTien = Convert.ToDecimal(reader["TongTien"]),
                    SanPhamID = reader["SanPhamID"].ToString(),
                    SoLuong = Convert.ToInt32(reader["SoLuong"]),
                    KichThuoc = reader["KichThuoc"].ToString()
                });
            }
            reader.Close();

            DateTime duKienGiao = DateTime.Now.AddDays(3);

            foreach (var item in gioHangItems)
            {
                string queryDonHang = @"INSERT INTO DonHang 
                                (TaiKhoanID, NgayDatHang, TrangThai, TongGiaTri, SoLuong, Size, SanPhamID, TenKhach, SoDienThoai, Diachi, DuKienGiao) 
                                VALUES 
                                (@TaiKhoanID, @NgayDatHang, @TrangThai, @TongGiaTri, @SoLuong, @Size, @SanPhamID, @TenKhach, @SoDienThoai, @Diachi, @DuKienGiao)";
                SqlCommand cmdDonHang = new SqlCommand(queryDonHang, con);

                cmdDonHang.Parameters.AddWithValue("@TaiKhoanID", taiKhoanID);
                cmdDonHang.Parameters.AddWithValue("@NgayDatHang", DateTime.Now);
                cmdDonHang.Parameters.AddWithValue("@TrangThai", "Đang xử lý");
                cmdDonHang.Parameters.AddWithValue("@TongGiaTri", item.TongTien);
                cmdDonHang.Parameters.AddWithValue("@SoLuong", item.SoLuong);
                cmdDonHang.Parameters.AddWithValue("@Size", item.KichThuoc);
                cmdDonHang.Parameters.AddWithValue("@SanPhamID", item.SanPhamID);
                cmdDonHang.Parameters.AddWithValue("@TenKhach", tenKhach);
                cmdDonHang.Parameters.AddWithValue("@SoDienThoai", soDienThoai);
                cmdDonHang.Parameters.AddWithValue("@Diachi", diaChi);
                cmdDonHang.Parameters.AddWithValue("@DuKienGiao", duKienGiao);

                cmdDonHang.ExecuteNonQuery();

                // Trừ đi số lượng tồn kho trong bảng sản phẩm
                string queryUpdateSoLuongTonKho = "UPDATE SanPham SET SLTonKho = SLTonKho - @SoLuong, LuotMua = LuotMua + @SoLuong WHERE SanPhamID = @SanPhamID";
                SqlCommand cmdUpdateSoLuongTonKho = new SqlCommand(queryUpdateSoLuongTonKho, con);
                cmdUpdateSoLuongTonKho.Parameters.AddWithValue("@SoLuong", item.SoLuong);
                cmdUpdateSoLuongTonKho.Parameters.AddWithValue("@SanPhamID", item.SanPhamID);
                cmdUpdateSoLuongTonKho.ExecuteNonQuery();
            }

            string queryDeleteGioHang = "DELETE FROM GioHang WHERE TaiKhoanID = @TaiKhoanID";
            SqlCommand cmdDeleteGioHang = new SqlCommand(queryDeleteGioHang, con);
            cmdDeleteGioHang.Parameters.AddWithValue("@TaiKhoanID", taiKhoanID);
            cmdDeleteGioHang.ExecuteNonQuery();

            con.Close();
        }

        Response.Redirect("/User/TrangThaiDonHang.aspx");
    }

    private void UpdateDatabase(int gioHangID, object newValue)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "";
            SqlCommand cmd = new SqlCommand(query, con);

            con.Open();

            if (newValue is string)
            {
                query = "UPDATE GioHang SET KichThuoc = @KichThuoc WHERE GioHangID = @GioHangID";
                cmd.Parameters.AddWithValue("@KichThuoc", newValue);
            }
            else if (newValue is int)
            {
                query = "UPDATE GioHang SET SoLuong = @SoLuong WHERE GioHangID = @GioHangID";
                cmd.Parameters.AddWithValue("@SoLuong", newValue);
            }

            cmd.Parameters.AddWithValue("@GioHangID", gioHangID);
            cmd.CommandText = query;
            cmd.ExecuteNonQuery();
        }
    }
}

