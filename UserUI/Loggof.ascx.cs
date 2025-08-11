using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Cryptography;
using System.Text;
public partial class UserUI_Loggof : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string username = txtUsername.Text;
        string password = PasswordHelper.HashPassword(txtPassword.Text);

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT * FROM TaiKhoan WHERE TenDangNhap = @TenDangNhap AND MatKhau = @MatKhau";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@TenDangNhap", username);
            cmd.Parameters.AddWithValue("@MatKhau", password);

            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();
            if (reader.HasRows)
            {
                reader.Read();
                Session["TaiKhoanID"] = reader["TaiKhoanID"];
                Session["TenDangNhap"] = reader["TenDangNhap"];
                Session["LoaiTaiKhoanID"] = reader["LoaiTaiKhoanID"];
                Session["Email"] = reader["Email"];
                Session["SoDienThoai"] = reader["SoDienThoai"];

                int loaiTaiKhoanID = Convert.ToInt32(reader["LoaiTaiKhoanID"]);
                if (loaiTaiKhoanID == 1) // Admin
                {
                    Response.Redirect("/Admin/Admin_Index.aspx");
                }
                else if (loaiTaiKhoanID == 2) // Employee
                {
                    Response.Redirect("/Employee/Employee_Index.aspx");
                }
                else 
                {
                    // Kiểm tra returnUrl
                    string returnUrl = Request.QueryString["/User/ThongTinTaiKhoan.aspx"];
                    if (!string.IsNullOrEmpty(returnUrl))
                    {
                        Response.Redirect(Server.UrlDecode(returnUrl));
                    }
                    else
                    {
                        // Nếu không có returnUrl, chuyển hướng đến trang mặc định
                        Response.Redirect("/TrangChu.aspx");
                    }
                }
            }
            else
            {
                lblMessage.Text = "Tên đăng nhập hoặc mật khẩu không đúng.";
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
}
