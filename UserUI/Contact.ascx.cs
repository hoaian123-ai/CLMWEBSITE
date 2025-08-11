using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class UserUI_Contact : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Send_Click(object sender, EventArgs e)
    {
        if (Session["TaiKhoanID"] != null)
        {
            using (HTQLBHDataContext db = new HTQLBHDataContext())
            {
                int taiKhoanID = Convert.ToInt32(Session["TaiKhoanID"]);
                string tenKhach = Session["TenDangNhap"].ToString();
                string email = Session["Email"].ToString();
                string soDienThoai = Session["SoDienThoai"].ToString();

                int maxLienHeID = (from lh in db.LienHes
                                   select lh.LienHeID).Max();

                int newLienHeID = maxLienHeID + 1;

                LienHe infoLienHe = new LienHe
                {
                    LienHeID = newLienHeID,
                    TaiKhoanID = taiKhoanID,
                    Ten = tenKhach,
                    Email = email,
                    SDT = soDienThoai,
                    NoiDung = txtNoiDung.Text,
                    TrangThai = "Chưa xem"
                };

                db.LienHes.InsertOnSubmit(infoLienHe);
                db.SubmitChanges();

                Response.Redirect("/User/ThongTinLienHe.aspx");
            }

        }
        else
        {
            // Nếu người dùng chưa đăng nhập, chuyển hướng đến trang đăng nhập
            Response.Redirect("~/DangNhap.aspx");
        }
        
     
    }

}

