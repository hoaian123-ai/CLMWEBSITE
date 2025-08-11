using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Admin_Admin_UI_Deleted_Product : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
        }
    }

    protected void btnTimKiem_Click(object sender, EventArgs e)
    {
        string sanPhamID = txtSanPhamID.Text.Trim();

        if (!string.IsNullOrEmpty(sanPhamID))
        {
            DataTable dt = GetProductDetails(sanPhamID);

            if (dt.Rows.Count > 0)
            {
                DisplayProductDetails(dt);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Sản phẩm không tồn tại.');", true);
            }
        }
        else
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Vui lòng nhập SanPhamID.');", true);
        }
    }

    protected void btnXoaSanPham_Click(object sender, EventArgs e)
    {
        ScriptManager.RegisterStartupScript(this, this.GetType(), "showConfirmModal", "showConfirmModal();", true);
    }

    protected void btnXoa_Click(object sender, EventArgs e)
    {
        string sanPhamID = txtSanPhamID.Text.Trim();

        if (!string.IsNullOrEmpty(sanPhamID))
        {
            DeleteProduct(sanPhamID);
        }
    }

    private DataTable GetProductDetails(string sanPhamID)
    {
        DataTable dt = new DataTable();
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "SELECT * FROM SanPham WHERE SanPhamID = @SanPhamID";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }
        }

        return dt;
    }

    private void DisplayProductDetails(DataTable dt)
    {
        if (dt.Rows.Count > 0)
        {
            lblSanPhamID.Text = dt.Rows[0]["SanPhamID"].ToString();
            lblDanhMucID.Text = dt.Rows[0]["DanhMucID"].ToString();
            lblKieuDang.Text = dt.Rows[0]["KieuDang"].ToString();
            lblMauSac.Text = dt.Rows[0]["MauSac"].ToString();
            lblTenSanPham.Text = dt.Rows[0]["TenSanPham"].ToString();
            lblMoTa.Text = dt.Rows[0]["MoTa"].ToString();
            lblGia.Text = dt.Rows[0]["Gia"].ToString();
            lblSLTonKho.Text = dt.Rows[0]["SLTonKho"].ToString();
            lblNoiDung.Text = dt.Rows[0]["NoiDung"].ToString();
            lblKhuyenMai.Text = dt.Rows[0]["KhuyenMai"].ToString();
            lblGiaGoc.Text = dt.Rows[0]["GiaGoc"].ToString();
            lblPTGiam.Text = dt.Rows[0]["PTGiam"].ToString();
            lblHot.Text = dt.Rows[0]["Hot"].ToString();
            lblXuHuong.Text = dt.Rows[0]["XuHuong"].ToString();

            pnlThongTinSanPham.Visible = true;
        }
        else
        {
            pnlThongTinSanPham.Visible = false;
        }
    }

    private void DeleteProduct(string sanPhamID)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string deleteDaXemQuery = "DELETE FROM DaXem WHERE SanPhamID = @SanPhamID";
        string deleteSanPhamQuery = "DELETE FROM SanPham WHERE SanPhamID = @SanPhamID";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            conn.Open();
            SqlTransaction transaction = conn.BeginTransaction();

            try
            {
                using (SqlCommand cmd = new SqlCommand(deleteDaXemQuery, conn, transaction))
                {
                    cmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
                    cmd.ExecuteNonQuery();
                }

                using (SqlCommand cmd = new SqlCommand(deleteSanPhamQuery, conn, transaction))
                {
                    cmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
                    cmd.ExecuteNonQuery();
                }

                transaction.Commit();

                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Xóa sản phẩm thành công.');", true);
            }
            catch (Exception ex)
            {
                transaction.Rollback();
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Đã xảy ra lỗi khi xóa sản phẩm.');", true);
            }
        }
    }

}
