using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Globalization;


public partial class Admin_Admin_UI_Order_List : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadOrderList();
        }
    }

    private void LoadOrderList()
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "SELECT * FROM DonHang";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridViewDonHang.DataSource = dt;
                GridViewDonHang.DataBind();
            }
        }
    }

    protected void GridViewDonHang_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblSTT = (Label)e.Row.FindControl("lblSTT");
            if (lblSTT != null)
            {
                lblSTT.Text = (e.Row.RowIndex + 1).ToString();
            }

            DropDownList ddlTrangThai = (DropDownList)e.Row.FindControl("ddlTrangThai");
            if (ddlTrangThai != null)
            {
                string trangThai = DataBinder.Eval(e.Row.DataItem, "TrangThai").ToString();
                ddlTrangThai.SelectedValue = trangThai;
            }

            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                if ((e.Row.RowState & DataControlRowState.Edit) > 0)
                {
                    TextBox txtNgayGiaoHang = (TextBox)e.Row.FindControl("txtNgayGiaoHang");
                    if (DataBinder.Eval(e.Row.DataItem, "DuKienGiao") == DBNull.Value)
                    {
                        DateTime ngayGiaoHangMacDinh = DateTime.Now.AddDays(5);
                        txtNgayGiaoHang.Text = ngayGiaoHangMacDinh.ToString("dd/MM/yyyy");
                    }
                }
            }
        }
    }

    protected void GridViewDonHang_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        GridViewRow row = GridViewDonHang.Rows[e.RowIndex];
        TextBox txtNgayGiaoHang = (TextBox)row.FindControl("txtNgayGiaoHang");

        string ngayGiaoHangString = txtNgayGiaoHang.Text;
        DateTime ngayGiaoHang;
        if (DateTime.TryParseExact(ngayGiaoHangString, "dd/MM/yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, out ngayGiaoHang))
        {
            int donHangID = Convert.ToInt32(GridViewDonHang.DataKeys[e.RowIndex].Value);

            UpdateNgayGiaoHang(donHangID, ngayGiaoHang);

            LoadOrderList();
        }
        else
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Ngày giao hàng không hợp lệ. Vui lòng nhập lại.');", true);
        }
    }


    private void UpdateNgayGiaoHang(int donHangID, DateTime ngayGiaoHang)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "UPDATE DonHang SET DuKienGiao = @NgayGiaoHang WHERE DonHangID = @DonHangID";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@NgayGiaoHang", ngayGiaoHang);
                cmd.Parameters.AddWithValue("@DonHangID", donHangID);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Cập nhật ngày giao hàng thành công.');", true);
    }

    protected void ddlTrangThai_SelectedIndexChanged(object sender, EventArgs e)
    {
        DropDownList ddlTrangThai = (DropDownList)sender;
        GridViewRow row = (GridViewRow)ddlTrangThai.NamingContainer;

        string donHangID = GridViewDonHang.DataKeys[row.RowIndex].Value.ToString();
        string trangThai = ddlTrangThai.SelectedValue;

        UpdateOrderStatus(donHangID, trangThai);
        LoadOrderList();
    }

    private void UpdateOrderStatus(string donHangID, string trangThai)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string query = "UPDATE DonHang SET TrangThai = @TrangThai WHERE DonHangID = @DonHangID";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@TrangThai", trangThai);
                cmd.Parameters.AddWithValue("@DonHangID", donHangID);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
        ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Cập nhật trạng thái thành công.');", true);
    }

    protected void GridViewDonHang_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridViewDonHang.EditIndex = e.NewEditIndex;
        LoadOrderList(); 
    }

    protected void GridViewDonHang_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridViewDonHang.EditIndex = -1;
        LoadOrderList();
    }

}
