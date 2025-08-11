using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;

public partial class UserUI_Registration : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnDangKy_Click(object sender, EventArgs e)
    {
        string tenDangNhap = txtUsername.Text.Trim();
        string matKhau = txtPassword.Text.Trim();
        string email = txtEmail.Text.Trim();
        string soDienThoai = txtPhone.Text.Trim();

        // Simple validation
        if (string.IsNullOrEmpty(tenDangNhap) || string.IsNullOrEmpty(matKhau) || string.IsNullOrEmpty(email))
        {
            lblMessage.Text = "Vui lòng điền đầy đủ thông tin.";
            return;
        }

        if (!IsValidEmail(email))
        {
            lblMessage.Text = "Email không hợp lệ.";
            return;
        }

        if (!IsValidPhone(soDienThoai))
        {
            lblMessage.Text = "Số điện thoại không hợp lệ.";
            return;
        }

        // Hash the password
        string hashedPassword = PasswordHelper.HashPassword(matKhau);
        int loaiTaiKhoanID = 3; // Default user role

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();

            // Check if username or email already exists
            string checkQuery = "SELECT COUNT(*) FROM TaiKhoan WHERE TenDangNhap = @TenDangNhap OR Email = @Email";
            SqlCommand checkCmd = new SqlCommand(checkQuery, con);
            checkCmd.Parameters.AddWithValue("@TenDangNhap", tenDangNhap);
            checkCmd.Parameters.AddWithValue("@Email", email);
            int count = (int)checkCmd.ExecuteScalar();

            if (count > 0)
            {
                lblMessage.Text = "Tên đăng nhập hoặc email đã tồn tại.";
                return;
            }

            string query = "INSERT INTO TaiKhoan (TenDangNhap, MatKhau, Email, SoDienThoai, LoaiTaiKhoanID) VALUES (@TenDangNhap, @MatKhau, @Email, @SoDienThoai, @LoaiTaiKhoanID)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@TenDangNhap", tenDangNhap);
            cmd.Parameters.AddWithValue("@MatKhau", hashedPassword);
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@SoDienThoai", soDienThoai);
            cmd.Parameters.AddWithValue("@LoaiTaiKhoanID", loaiTaiKhoanID);

            try
            {
                cmd.ExecuteNonQuery();
                lblMessage.Text = "Đăng ký thành công!";
                Response.Redirect("~/DangNhap.aspx");
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Lỗi: " + ex.Message;
            }
        }
    }

    private bool IsValidEmail(string email)
    {
        try
        {
            var addr = new System.Net.Mail.MailAddress(email);
            return addr.Address == email;
        }
        catch
        {
            return false;
        }
    }

    private bool IsValidPhone(string phone)
    {
        return phone.All(char.IsDigit) && (phone.Length == 10 || phone.Length == 11);
    }

    public static class PasswordHelper
    {
        public static string HashPassword(string password)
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
}
