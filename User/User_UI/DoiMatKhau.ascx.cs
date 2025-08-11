using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
public partial class User_User_UI_DoiMatKhau : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnChangePassword_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["TaiKhoanID"]);
        string oldPassword = PasswordHelper.HashPassword(txtOldPassword.Text);
        string newPassword = txtNewPassword.Text;
        string confirmPassword = txtConfirmPassword.Text;

        if (newPassword != confirmPassword)
        {
            lblmessage1.Text = "Mật khẩu mới và xác nhận mật khẩu không khớp.";
            return;
        }

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT MatKhau FROM TaiKhoan WHERE TaiKhoanID = @TaiKhoanID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@TaiKhoanID", userId);
            con.Open();
            string currentPassword = cmd.ExecuteScalar().ToString();

            if (currentPassword != oldPassword)
            {
                lblmessage1.Text = "Mật khẩu cũ không đúng.";
                return;
            }

            query = "UPDATE TaiKhoan SET MatKhau = @MatKhau WHERE TaiKhoanID = @TaiKhoanID";
            cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@MatKhau", PasswordHelper.HashPassword(newPassword));
            cmd.Parameters.AddWithValue("@TaiKhoanID", userId);
            cmd.ExecuteNonQuery();
            lblmessage1.Text = "Mật khẩu đã được thay đổi.";
        }
    }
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