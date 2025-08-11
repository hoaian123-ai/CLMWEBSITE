using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

public partial class Admin_Admin_UI_DanhSachTaiKhoan : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadAccountList();
        }
    }

    private void LoadAccountList()
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = @"SELECT * FROM TaiKhoan tk JOIN PhanLoaiTaiKhoan plt ON tk.LoaiTaiKhoanID = plt.LoaiTaiKhoanID";
        int selectedLoaiTaiKhoanID = int.Parse(ddlLoaiTaiKhoan.SelectedValue);
        if (selectedLoaiTaiKhoanID != 0)
        {
            query += " WHERE tk.LoaiTaiKhoanID = @LoaiTaiKhoanID";
        }

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                if (selectedLoaiTaiKhoanID != 0)
                {
                    cmd.Parameters.AddWithValue("@LoaiTaiKhoanID", selectedLoaiTaiKhoanID);
                }

                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridViewAccounts.DataSource = dt;
                GridViewAccounts.DataBind();
            }
        }
    }

    protected void ddlLoaiTaiKhoan_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadAccountList();
    }

    protected void GridViewAccounts_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteAccount")
        {
            string accountId = e.CommandArgument.ToString();
            ViewState["AccountIDToDelete"] = accountId;
            ScriptManager.RegisterStartupScript(this, this.GetType(), "openModal", "$('#deleteAccountModal').modal('show');", true);
        }

        if (e.CommandName == "ChuyenNhuong")
        {
            int taiKhoanID = Convert.ToInt32(e.CommandArgument);
            string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

            int loaiTaiKhoanAdmin = 1;
            int loaiTaiKhoanNguoiDung = 3;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    string updateCurrentAdminQuery = "UPDATE TaiKhoan SET LoaiTaiKhoanID = @loaiTaiKhoanNguoiDung WHERE TaiKhoanID = @currentAdminID";

                    using (SqlCommand command = new SqlCommand(updateCurrentAdminQuery, connection))
                    {
                        command.Parameters.AddWithValue("@loaiTaiKhoanNguoiDung", loaiTaiKhoanNguoiDung);
                        command.Parameters.AddWithValue("@currentAdminID", GetCurrentAdminID()); 
                        command.ExecuteNonQuery();
                    }

                    string updateTransferedAccountQuery = "UPDATE TaiKhoan SET LoaiTaiKhoanID = @loaiTaiKhoanAdmin WHERE TaiKhoanID = @taiKhoanID";

                    using (SqlCommand command = new SqlCommand(updateTransferedAccountQuery, connection))
                    {
                        command.Parameters.AddWithValue("@loaiTaiKhoanAdmin", loaiTaiKhoanAdmin);
                        command.Parameters.AddWithValue("@taiKhoanID", taiKhoanID);
                        command.ExecuteNonQuery();
                    }
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Chuyển nhượng quyền admin thành công'); window.location.href = '/DangNhap.aspx';", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Không thể chuyển nhượng tài khoản này: {ex.Message}');", true);
            }
        }
    }

    private int GetCurrentAdminID()
    {
        return Convert.ToInt32(Session["TaiKhoanID"]);
    }

    protected void btnConfirmDelete_Click(object sender, EventArgs e)
    {
        string accountId = ViewState["AccountIDToDelete"].ToString();

        if (CanDeleteAccount(accountId))
        {
            DeleteAccount(accountId);
            LoadAccountList();
        }
        else
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Không thể xóa tài khoản admin duy nhất, vui lòng chuyển nhượng tài khoản admin trước khi xóa.');", true);
        }
    }

    private void DeleteAccount(string accountId)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "DELETE FROM TaiKhoan WHERE TaiKhoanID = @AccountID";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@AccountID", accountId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }

    private bool CanDeleteAccount(string accountId)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "SELECT COUNT(*) FROM TaiKhoan WHERE LoaiTaiKhoanID = 1";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                conn.Open();
                int adminCount = (int)cmd.ExecuteScalar();

                if (adminCount > 1)
                {
                    return true;
                }
                else
                {
                    // Kiểm tra xem tài khoản muốn xóa có phải là admin không
                    string checkAdminQuery = "SELECT LoaiTaiKhoanID FROM TaiKhoan WHERE TaiKhoanID = @TaiKhoanID";
                    using (SqlCommand checkAdminCmd = new SqlCommand(checkAdminQuery, conn))
                    {
                        checkAdminCmd.Parameters.AddWithValue("@TaiKhoanID", accountId);
                        int loaiTaiKhoanId = (int)checkAdminCmd.ExecuteScalar();

                        return loaiTaiKhoanId != 1;
                    }
                }
            }
        }
    }

    protected void btnAddAccount_Click(object sender, EventArgs e)
    {
        ScriptManager.RegisterStartupScript(this, this.GetType(), "openModal", "$('#addAccountModal').modal('show');", true);
    }

    protected void btnSaveAccount_Click(object sender, EventArgs e)
    {
        string tenDangNhap = txtTenDangNhap.Text;
        string email = txtEmail.Text;
        string matKhau = txtMatKhau.Text;
        string soDienThoai = txtSoDienThoai.Text;
        string diaChi = txtDiaChi.Text;
        int loaiTaiKhoanID = int.Parse(ddlLoaiTaiKhoanModal.SelectedValue);

        if (EmailExists(email))
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Tài khoản với email này đã tồn tại.');", true);
            return;
        }

        if (string.IsNullOrWhiteSpace(email))
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Email không được để trống.');", true);
            return;
        }

        if (string.IsNullOrWhiteSpace(matKhau))
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Mật khẩu không được để trống.');", true);
            return;
        }

        if (string.IsNullOrWhiteSpace(tenDangNhap))
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Tên đăng nhập không được để trống.');", true);
            return;
        }

        if (TenDangNhapExists(tenDangNhap))
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Tên đăng nhập đã tồn tại.');", true);
            return;
        }

        if (loaiTaiKhoanID == 1 && AdminCount() >= 2)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Trang quản trị chỉ được 2 tài khoản admin.');", true);
            return;
        }

        if (SoDienThoaiExists(soDienThoai))
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Tài khoản với số điện thoại này đã tồn tại.');", true);
            return;
        }

        if (string.IsNullOrEmpty(soDienThoai))
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Số điện thoại không được để trống.');", true);
            return;
        }

        if (!System.Text.RegularExpressions.Regex.IsMatch(soDienThoai, @"^(09|03|07|08|05)\d{8,10}$"))
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showalert", "alert('Số điện thoại phải bắt đầu bằng 09, 03, 07, 08, hoặc 05 và có từ 10 đến 12 chữ số.');", true);
            return;
        }

        string hashedPassword = HashPassword(matKhau);

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "INSERT INTO TaiKhoan (TenDangNhap, Email, MatKhau, SoDienThoai, DiaChi, LoaiTaiKhoanID) VALUES (@TenDangNhap, @Email, @MatKhau, @SoDienThoai, @DiaChi, @LoaiTaiKhoanID)";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@TenDangNhap", tenDangNhap);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@MatKhau", hashedPassword);
                cmd.Parameters.AddWithValue("@SoDienThoai", soDienThoai);
                cmd.Parameters.AddWithValue("@DiaChi", diaChi);
                cmd.Parameters.AddWithValue("@LoaiTaiKhoanID", loaiTaiKhoanID);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        ScriptManager.RegisterStartupScript(this, this.GetType(), "closeModal", "$('#addAccountModal').modal('hide');", true);
        LoadAccountList();
    }

    private bool EmailExists(string email)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "SELECT COUNT(*) FROM TaiKhoan WHERE Email = @Email";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                return count > 0;
            }
        }
    }

    private bool SoDienThoaiExists(string soDienThoai)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "SELECT COUNT(*) FROM TaiKhoan WHERE SoDienThoai = @SoDienThoai";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@SoDienThoai", soDienThoai);
                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                return count > 0;
            }
        }
    }

    private int AdminCount()
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "SELECT COUNT(*) FROM TaiKhoan WHERE LoaiTaiKhoanID = 1";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                return count;
            }
        }
    }

    private bool TenDangNhapExists(string tenDangNhap)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "SELECT COUNT(*) FROM TaiKhoan WHERE TenDangNhap = @TenDangNhap";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@TenDangNhap", tenDangNhap);
                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                return count > 0;
            }
        }
    }
    private string HashPassword(string password)
    {
        using (SHA256 sha256 = SHA256.Create())
        {
            byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
            StringBuilder builder = new StringBuilder();
            for (int i = 0; i < bytes.Length; i++)
            {
                builder.Append(bytes[i].ToString("x2"));
            }
            return builder.ToString();
        }
    }
}