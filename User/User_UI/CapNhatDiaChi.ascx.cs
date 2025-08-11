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
public partial class User_User_UI_CapNhatDiaChi : System.Web.UI.UserControl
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
            }
        }
    }

    protected void btnUpdateAddress_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["TaiKhoanID"]);
        string newAddress = txtAddress.Text;
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "UPDATE TaiKhoan SET DiaChi = @DiaChi WHERE TaiKhoanID = @TaiKhoanID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@DiaChi", newAddress);
            cmd.Parameters.AddWithValue("@TaiKhoanID", userId);
            Session["DiaChi"] = newAddress.ToString();
            con.Open();
            cmd.ExecuteNonQuery();
            lblMessage.Text = "Địa chỉ đã được cập nhật.";
        }
    }
}