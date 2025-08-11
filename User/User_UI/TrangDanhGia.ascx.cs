using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

public partial class User_User_UI_TrangDanhGia : System.Web.UI.UserControl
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
                int donHangID;
                if (int.TryParse(Request.QueryString["DonHangID"], out donHangID))
                {
                    LoadProductDetails(donHangID);
                }
                else
                {
                    lblMessage.Text = "Đơn hàng không hợp lệ.";
                }
            }
        }
    }

    private void LoadProductDetails(int donHangID)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"
        SELECT 
            sp.TenSanPham, 
            dh.SanPhamID,
            dg.DanhGiaID,
            dg.SoSao,
            dg.NoiDung
        FROM 
            DonHang dh 
        JOIN 
            SanPham sp ON dh.SanPhamID = sp.SanPhamID
        LEFT JOIN 
            DanhGia dg ON dh.SanPhamID = dg.SanPhamID AND dg.TaiKhoanID = @TaiKhoanID
        WHERE 
            dh.DonHangID = @DonHangID";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@DonHangID", donHangID);
            cmd.Parameters.AddWithValue("@TaiKhoanID", Convert.ToInt32(Session["TaiKhoanID"]));

            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                lblProductName.Text = reader["TenSanPham"].ToString();
                ViewState["SanPhamID"] = reader["SanPhamID"].ToString();

                if (reader["DanhGiaID"] != DBNull.Value)
                {
                    hfReviewID.Value = reader["DanhGiaID"].ToString();
                    int soSao = Convert.ToInt32(reader["SoSao"]);
                    txtReview.Text = reader["NoiDung"].ToString();

                    switch (soSao)
                    {
                        case 5: star5.Checked = true; break;
                        case 4: star4.Checked = true; break;
                        case 3: star3.Checked = true; break;
                        case 2: star2.Checked = true; break;
                        case 1: star1.Checked = true; break;
                    }

                    btnSubmit.Text = "Chỉnh sửa đánh giá";
                }
            }
            else
            {
                lblMessage.Text = "Không tìm thấy sản phẩm.";
            }
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (Session["TaiKhoanID"] == null)
        {
            Response.Redirect("~/DangNhap.aspx");
            return;
        }

        int taiKhoanID = Convert.ToInt32(Session["TaiKhoanID"]);
        string sanPhamID = ViewState["SanPhamID"].ToString();
        int soSao = GetSelectedRating();
        string noiDung = txtReview.Text.Trim();

        if (soSao == 0)
        {
            lblMessage.Text = "Vui lòng chọn số sao.";
            return;
        }

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            SqlTransaction transaction = con.BeginTransaction();

            try
            {
                if (string.IsNullOrEmpty(hfReviewID.Value))
                {
                    // Insert new review
                    string insertQuery = @"
                INSERT INTO DanhGia (TaiKhoanID, SanPhamID, SoSao, NoiDung) 
                VALUES (@TaiKhoanID, @SanPhamID, @SoSao, @NoiDung);

                UPDATE SanPham
                SET DanhGia = ISNULL(DanhGia, 0) + 1
                WHERE SanPhamID = @SanPhamID";

                    SqlCommand insertCmd = new SqlCommand(insertQuery, con, transaction);
                    insertCmd.Parameters.AddWithValue("@TaiKhoanID", taiKhoanID);
                    insertCmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
                    insertCmd.Parameters.AddWithValue("@SoSao", soSao);
                    insertCmd.Parameters.AddWithValue("@NoiDung", noiDung);
                    insertCmd.ExecuteNonQuery();
                }
                else
                {
                    // Update existing review
                    string updateQuery = @"
                DECLARE @OldRating INT;
                
                SELECT @OldRating = SoSao FROM DanhGia WHERE DanhGiaID = @DanhGiaID;
                
                UPDATE DanhGia 
                SET SoSao = @SoSao, NoiDung = @NoiDung 
                WHERE DanhGiaID = @DanhGiaID;

                UPDATE SanPham
                SET DiemDanhGia = COALESCE((COALESCE(DiemDanhGia, 0) * NULLIF(DanhGia, 0) - @OldRating + @SoSao) / NULLIF(DanhGia, 0), 0)
                WHERE SanPhamID = @SanPhamID";

                    SqlCommand updateCmd = new SqlCommand(updateQuery, con, transaction);
                    updateCmd.Parameters.AddWithValue("@DanhGiaID", Convert.ToInt32(hfReviewID.Value));
                    updateCmd.Parameters.AddWithValue("@SoSao", soSao);
                    updateCmd.Parameters.AddWithValue("@NoiDung", noiDung);
                    updateCmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
                    updateCmd.ExecuteNonQuery();
                }

                // Update the average rating
                string updateAvgRatingQuery = @"
            UPDATE SanPham
            SET DiemDanhGia = COALESCE((
                SELECT AVG(SoSao)
                FROM DanhGia
                WHERE SanPhamID = @SanPhamID
            ), 0)
            WHERE SanPhamID = @SanPhamID";

                SqlCommand updateAvgRatingCmd = new SqlCommand(updateAvgRatingQuery, con, transaction);
                updateAvgRatingCmd.Parameters.AddWithValue("@SanPhamID", sanPhamID);
                updateAvgRatingCmd.ExecuteNonQuery();

                transaction.Commit();
                lblMessage.Text = "Đánh giá của bạn đã được lưu thành công.";
            }
            catch (Exception ex)
            {
                transaction.Rollback();
                lblMessage.Text = "Đã xảy ra lỗi: " + ex.Message;
            }
        }
    }

    private int GetSelectedRating()
    {
        if (star5.Checked) return 5;
        if (star4.Checked) return 4;
        if (star3.Checked) return 3;
        if (star2.Checked) return 2;
        if (star1.Checked) return 1;
        return 0;
    }

}
