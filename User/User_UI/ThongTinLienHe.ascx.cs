using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class User_User_UI_ThongTinLienHe : System.Web.UI.UserControl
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
                LoadContacts();
                gvContacts.RowDeleting += gvContacts_RowDeleting;
            }
        }
    }

    private void LoadContacts()
    {
        int userId = Convert.ToInt32(Session["TaiKhoanID"]);
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT LienHeID, NoiDung, TrangThai, PhanHoi FROM LienHe WHERE TaiKhoanID = @UserID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@UserID", userId);
            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();
            gvContacts.DataSource = reader;
            gvContacts.DataBind();
        }
    }

    protected void gvContacts_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            if (e.RowIndex >= 0 && gvContacts.DataKeys.Count > e.RowIndex)
            {
                int lienHeID = Convert.ToInt32(gvContacts.DataKeys[e.RowIndex].Value);

                DeleteContactFromDatabase(lienHeID);

                LoadContacts();

                lblmessage.Text = "Liên hệ đã được xóa thành công.";
            }
            else
            {
                lblmessage.Text = "Không tìm thấy dữ liệu để xóa.";
            }
        }
        catch (Exception ex)
        {
            lblmessage.Text = "Đã xảy ra lỗi khi xóa liên hệ: " + ex.Message;
        }
    }


    private void DeleteContactFromDatabase(int lienHeID)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "DELETE FROM LienHe WHERE LienHeID = @LienHeID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@LienHeID", lienHeID);
            con.Open();
            cmd.ExecuteNonQuery();
        }
    }
}
