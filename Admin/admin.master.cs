using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_admin : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["TaiKhoanID"] == null || (int)Session["LoaiTaiKhoanID"] != 1)
        {
            lblMessage.Text = "Bạn không có quyền truy cập trang này.";
            Response.Redirect("~/DangNhap.aspx");
        }
    }

    protected void btnDangXuat_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Response.Redirect("~/DangNhap.aspx");
        Session.Remove("TaiKhoanID");
    }
}
