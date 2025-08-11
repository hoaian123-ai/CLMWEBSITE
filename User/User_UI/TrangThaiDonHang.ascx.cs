using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Web.UI;

public partial class User_User_UI_TrangThaiDonHang : System.Web.UI.UserControl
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
                gvOrders.RowCommand += gvOrders_RowCommand;
                gvOrders.RowDataBound += gvOrders_RowDataBound;
                LoadOrders();
            }
        }
    }

    private void LoadOrders()
    {
        int userId = Convert.ToInt32(Session["TaiKhoanID"]);
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            // Lấy giá trị của dropdown list để áp dụng bộ lọc
            string selectedStatus = ddlFilterByStatus.SelectedValue;

            // Xây dựng câu truy vấn dựa trên trạng thái được chọn từ dropdown list
            string query = @"
            SELECT 
                dh.DonHangID, 
                sp.HinhAnh, 
                sp.TenSanPham,
                sp.MauSac, 
                dh.Size, 
                dh.SoLuong, 
                dh.TrangThai, 
                dh.DuKienGiao, 
                dh.TongGiaTri
            FROM 
                DonHang dh
            JOIN 
                SanPham sp ON dh.SanPhamID = sp.SanPhamID
            WHERE 
                dh.TaiKhoanID = @UserID";

            // Nếu có bộ lọc được chọn, thêm điều kiện vào câu truy vấn
            if (!string.IsNullOrEmpty(selectedStatus))
            {
                query += " AND dh.TrangThai = @TrangThai";
            }

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@UserID", userId);

            // Nếu có bộ lọc được chọn, thêm giá trị của dropdown list vào tham số của câu truy vấn
            if (!string.IsNullOrEmpty(selectedStatus))
            {
                cmd.Parameters.AddWithValue("@TrangThai", selectedStatus);
            }

            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();
            gvOrders.DataSource = reader;
            gvOrders.DataBind();
        }
    }

    protected void gvOrders_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            var dataItem = e.Row.DataItem;
            if (dataItem != null)
            {
                string trangThai = DataBinder.Eval(dataItem, "TrangThai").ToString();
                Button btnCancelOrder = e.Row.FindControl("btnCancelOrder") as Button;
                Button btnRateOrder = e.Row.FindControl("btnRateOrder") as Button;

                if (btnCancelOrder != null && btnRateOrder != null)
                {
                    if (trangThai == "Giao hàng thành công")
                    {
                        btnCancelOrder.Style["display"] = "none";
                        btnRateOrder.Style["display"] = "block";
                        btnRateOrder.Style["Background"] = "darkorange";
                    }
                    else
                    {
                        btnCancelOrder.Style["display"] = "block";
                        btnRateOrder.Style["display"] = "none";
                    }
                }
                else
                {
                    string alertScript = "alert('Button controls not found.');";
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "ButtonControlsNotFound", alertScript, true);
                }
            }
            else
            {
                string alertScript = "alert('DataItem is null.');";
                ScriptManager.RegisterStartupScript(this, this.GetType(), "DataItemNullError", alertScript, true);
            }
        }
    }

    protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "CancelOrder")
        {
            int donHangID = Convert.ToInt32(e.CommandArgument);
            CancelOrder(donHangID);
        }

        if (e.CommandName == "RateOrder")
        {
            int donHangID = Convert.ToInt32(e.CommandArgument);

            Response.Redirect("TrangDanhGia.aspx?DonHangID=" + donHangID);
        }
    }

    private void CancelOrder(int donHangID)
    {
        if (donHangID <= 0)
        {
            lblmessage1.Text = "Không thể hủy đơn hàng. DonHangID không hợp lệ.";
            return;
        }

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT TrangThai FROM DonHang WHERE DonHangID = @DonHangID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@DonHangID", donHangID);

            try
            {
                con.Open();
                object result = cmd.ExecuteScalar();
                string trangThai = result != null ? result.ToString() : null;

                if (trangThai == "Đang xử lý" || trangThai == "Đã duyệt thành công đơn hàng")
                {
                    query = "DELETE FROM DonHang WHERE DonHangID = @DonHangID";
                    cmd.CommandText = query;
                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        lblmessage1.Text = "Đơn hàng đã được hủy thành công.";
                        LoadOrders();
                    }
                    else
                    {
                        lblmessage1.Text = "Không thể hủy đơn hàng. Đơn hàng không tồn tại.";
                    }


                }
                else
                {
                    lblmessage1.Text = String.Format("{0}, không thể hủy!!!", trangThai);
                }
            }
            catch (Exception ex)
            {
                lblmessage1.Text = "Đã xảy ra lỗi: " + ex.Message;
            }
        }
    }

    protected void ddlFilterByStatus_SelectedIndexChanged(object sender, EventArgs e)
    {
            LoadOrders();
    }

}
