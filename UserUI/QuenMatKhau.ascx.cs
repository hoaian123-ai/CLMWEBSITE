using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI.WebControls;
using System.Web.UI;
public partial class UserUI_QuenMatKhau : System.Web.UI.UserControl
{
    private static string generatedCode;
    private static string emailOrPhone;
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSendCode_Click(object sender, EventArgs e)
    {
        emailOrPhone = txtEmailOrPhone.Text.Trim();

        if (string.IsNullOrEmpty(emailOrPhone))
        {
            lblMessage.Text = "Vui lòng nhập email hoặc số điện thoại.";
            return;
        }

        // Kiểm tra xem email hoặc số điện thoại có tồn tại trong cơ sở dữ liệu hay không
        bool userExists = false;
        string userEmail = string.Empty;
        string userPhone = string.Empty;

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT Email, SoDienThoai FROM TaiKhoan WHERE Email = @EmailOrPhone OR SoDienThoai = @EmailOrPhone";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@EmailOrPhone", emailOrPhone);

            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                userExists = true;
                userEmail = reader["Email"].ToString();
                userPhone = reader["SoDienThoai"].ToString();
            }
        }

        if (!userExists)
        {
            lblMessage.Text = "Email hoặc số điện thoại không tồn tại.";
            return;
        }

        // Tạo mã xác nhận
        generatedCode = new Random().Next(100000, 999999).ToString();

        // Gửi mã xác nhận qua email hoặc số điện thoại
        if (emailOrPhone.Contains("@"))
        {
            SendEmail(userEmail, generatedCode);
        }
        else
        {
            SendSMS(userPhone, generatedCode);
        }


        lblStep2.Visible = true;
        txtVerificationCode.Visible = true;
        btnVerifyCode.Visible = true;
    }

    protected void btnVerifyCode_Click(object sender, EventArgs e)
    {
        if (txtVerificationCode.Text.Trim() == generatedCode)
        {

            lblStep3.Visible = true;
            txtNewPassword.Visible = true;
            lblStep4.Visible = true;
            txtConfirmPassword.Visible = true;
            btnResetPassword.Visible = true;
        }
        else
        {
            lblMessage.Text = "Mã xác nhận không chính xác.";
        }
    }

    protected void btnResetPassword_Click(object sender, EventArgs e)
    {
        string newPassword = PasswordHelper.HashPassword(txtNewPassword.Text.Trim());
        string confirmPassword = PasswordHelper.HashPassword(txtConfirmPassword.Text.Trim());

        if (newPassword != confirmPassword)
        {
            lblMessage.Text = "Mật khẩu không khớp.";
            return;
        }

        // Cập nhật mật khẩu mới trong cơ sở dữ liệu
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "UPDATE TaiKhoan SET MatKhau = @NewPassword WHERE Email = @EmailOrPhone OR SoDienThoai = @EmailOrPhone";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@NewPassword", newPassword);
            cmd.Parameters.AddWithValue("@EmailOrPhone", emailOrPhone);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Mật khẩu đã được đặt lại thành công.'); window.location.href = '/DangNhap.aspx';", true);
    }

    private void SendEmail(string toEmail, string code)
    {
            var fromAddress = new MailAddress("nhoncao2908@gmail.com", "CLM Fashion");
            var toAddress = new MailAddress(toEmail, "Người dùng thân ái");
            const string fromPassword = "bdvvffminchelvvy";
            const string subject = "Mã xác nhận";
            const string body = "Mã xác nhận thay đổi của bạn là: ";

            var smtp = new SmtpClient
            {
                Host = "smtp.gmail.com",
                Port = 587,
                EnableSsl = true,
                DeliveryMethod = SmtpDeliveryMethod.Network,
                UseDefaultCredentials = false,
                Credentials = new NetworkCredential(fromAddress.Address, fromPassword)
            };
            using (var message = new MailMessage(fromAddress, toAddress)
            {
                Subject = subject,
                Body = body + code + ". Vui lòng nhập mã này để khôi phục lại mật khẩu của bạn."
            })
            {
                smtp.Send(message);
                lblMessage.Text = "Mã xác nhận gồm 6 chữ số đã được gửi về gmail của bạn.";
            }

    }


    private void SendSMS(string toPhone, string code)
    {
        Console.WriteLine("Đã gửi mã xác nhận đến số điện thoại: " + toPhone + " với mã: " + code);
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


