using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

public partial class UserUI_Row_Put : System.Web.UI.UserControl
{
    public static HTQLBHDataContext db = new HTQLBHDataContext();
    public static SanPham infoQuanAo = new SanPham();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["SanPhamID"] != null)
            {
                string sanPhamID = Session["SanPhamID"].ToString();
                LoadData(sanPhamID);
                Page.DataBind();
            }
            else
            {
                Response.Redirect("TrangChu.aspx");
            }

            if (Session["DiaChi"] != null)
            {
                string diaChi = Session["DiaChi"].ToString();
                lblDiaChi.Text = diaChi;
            }
        }
        else
        {
            if (Session["SanPhamID"] != null)
            {
                string sanPhamID = Session["SanPhamID"].ToString();
                LoadData(sanPhamID);
                Page.DataBind();
            }
        }
    }

    void LoadData(string sanPhamID)
    {
        var data = db.SanPhams.FirstOrDefault(q => q.SanPhamID == sanPhamID);
        if (data != null)
        {
            infoQuanAo = data;
        }
    }

    protected void btnGuiDi_Click(object sender, EventArgs e)
    {
        if (Session["TaiKhoanID"] != null)
        {
            int taiKhoanID = Convert.ToInt32(Session["TaiKhoanID"]);
            string tenKhach = Session["TenDangNhap"].ToString();
            string email = Session["Email"].ToString();
            string soDienThoai = Session["SoDienThoai"].ToString();
            string diaChi = Session["DiaChi"].ToString();

            DonHang infoDatHang = new DonHang();
            infoDatHang.SanPhamID = Session["SanPhamID"].ToString();
            infoDatHang.Diachi = diaChi;
            infoDatHang.TaiKhoanID = taiKhoanID;
            infoDatHang.TenKhach = tenKhach;
            infoDatHang.SoDienThoai = soDienThoai;

            int soLuong;
            if (Session["SoLuong"] != null && int.TryParse(Session["SoLuong"].ToString(), out soLuong))
            {
                var productID = Session["SanPhamID"].ToString();
                var productInfo = db.SanPhams.FirstOrDefault(s => s.SanPhamID == productID);

                if (productInfo != null && soLuong > productInfo.SLTonKho)
                {
                    lblMessage.Text = "Số lượng nhập vào lớn hơn số lượng tồn kho.";
                    return;
                }

                infoDatHang.SoLuong = soLuong;

                if (productInfo != null)
                {
                    infoDatHang.TongGiaTri = infoDatHang.SoLuong * productInfo.Gia;
                    if (productInfo.LuotMua == null)
                    {
                        productInfo.LuotMua = 0;
                    }
                    productInfo.SLTonKho -= infoDatHang.SoLuong;
                    productInfo.LuotMua = productInfo.LuotMua + infoDatHang.SoLuong;
                }

            }
            else
            {
                infoDatHang.SoLuong = 1;
            }

            if (Session["Size"] != null)
            {
                infoDatHang.Size = Session["Size"].ToString();
            }
            else
            {
                lblMessage.Text = "Vui lòng chọn kích thước.";
                return;
            }

            infoDatHang.NgayDatHang = DateTime.Now;
            infoDatHang.TrangThai = "Đang xử lý";
            infoDatHang.DuKienGiao = DateTime.Now.AddDays(3);

            db.DonHangs.InsertOnSubmit(infoDatHang);
            db.SubmitChanges();

            LoadData(infoDatHang.SanPhamID);

            Response.Redirect("/User/TrangThaiDonHang.aspx");
        }
        else
        {
            Response.Redirect("~/DangNhap.aspx");
        }
    }
}
