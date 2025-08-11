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

public partial class User_User : System.Web.UI.MasterPage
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
    
    

    protected void btnDangXuat_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Response.Redirect("~/DangNhap.aspx");
        Session.Remove("TaiKhoanID");
    }
    protected void btnTrangChu_Click(object sender, EventArgs e)
    {

        Response.Redirect("~/TrangChu.aspx");
    }
}
