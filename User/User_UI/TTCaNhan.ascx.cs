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
public partial class User_User_UI_TTCaNhan : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["TaiKhoanID"] == null)
            {
                Response.Redirect("~/DangNhap.aspx");
            }
            else
            {
                LoadUserInfo();
            }
        }
    }

    private void LoadUserInfo()
    {
        int userId = Convert.ToInt32(Session["TaiKhoanID"]);
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT TenDangNhap, SoDienThoai, Email, DiaChi FROM TaiKhoan WHERE TaiKhoanID = @TaiKhoanID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@TaiKhoanID", userId);
            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                lblUsernameValue.Text = reader["TenDangNhap"].ToString();
                lblPhoneValue.Text = reader["SoDienThoai"].ToString();
                lblEmailValue.Text = reader["Email"].ToString();
                lblDiaChiValue.Text = reader["DiaChi"].ToString();
                Session["DiaChi"] = reader["DiaChi"].ToString();
            }
        }
    }

    protected void btnEditUserInfo_Click(object sender, EventArgs e)
    {
        btnSaveChanges.Visible = true;
        btnEditUserInfo.Visible = false;

        lblPhoneValue.Visible = false;
        txtPhoneValue.Visible = true;
        txtPhoneValue.Text = lblPhoneValue.Text;

        lblEmailValue.Visible = false;
        txtEmailValue.Visible = true;
        txtEmailValue.Text = lblEmailValue.Text;

        lblDiaChiValue.Visible = false;
        txtDiaChiValue.Visible = true;
        txtDiaChiValue.Text = lblDiaChiValue.Text;
    }


    private void AddControlToPage(Control control)
    {
        Placeholder1.Controls.Add(control);
    }

    protected void btnSaveChanges_Click(object sender, EventArgs e)
    {
        btnEditUserInfo.Visible = true;
        int userId = Convert.ToInt32(Session["TaiKhoanID"]);
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "UPDATE TaiKhoan SET SoDienThoai = @SoDienThoai, Email = @Email, DiaChi = @DiaChi WHERE TaiKhoanID = @TaiKhoanID";
            SqlCommand cmd = new SqlCommand(query, con);

            // Lấy giá trị từ các TextBox sau khi người dùng đã chỉnh sửa
            TextBox txtPhone = (TextBox)Placeholder1.FindControl("txtPhoneValue");
            TextBox txtEmail = (TextBox)Placeholder1.FindControl("txtEmailValue");
            TextBox txtAddress = (TextBox)Placeholder1.FindControl("txtDiaChiValue");

            // Kiểm tra null trước khi sử dụng
            if (txtPhone != null && txtEmail != null && txtAddress != null)
            {
                cmd.Parameters.AddWithValue("@SoDienThoai", txtPhone.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@DiaChi", txtAddress.Text);
                cmd.Parameters.AddWithValue("@TaiKhoanID", userId);

                try
                {
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        // Thông báo cập nhật thành công
                        Response.Write("<script>alert('Cập nhật thông tin thành công');</script>");
                        btnSaveChanges.Visible = false;
                        lblPhoneValue.Visible = true;
                        txtPhoneValue.Visible = false;
                        lblEmailValue.Visible = true;
                        txtEmailValue.Visible = false;
                        lblDiaChiValue.Visible = true;
                        txtDiaChiValue.Visible = false;
                    }
                    else
                    {
                        // Thông báo cập nhật không thành công
                        Response.Write("<script>alert('Cập nhật thông tin không thành công');</script>");
                    }
                }
                catch (Exception ex)
                {
                    // Xử lý exception nếu có
                    Response.Write("<script>alert('Đã xảy ra lỗi: " + ex.Message + "');</script>");
                }
            }
            else
            {
                // Thông báo nếu không tìm thấy TextBox
                Response.Write("<script>alert('Không tìm thấy TextBox');</script>");
            }
        }
    }

}