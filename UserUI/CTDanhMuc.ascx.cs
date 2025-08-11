using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class UserUI_CTDanhMuc : System.Web.UI.UserControl
{
    public static HTQLBHDataContext db = new HTQLBHDataContext();
    public static List<SanPham> listSanPham = new List<SanPham>();
    public static DanhMucSanPham infoDM = new DanhMucSanPham();
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (Request.QueryString["DanhMucID"] != "")
            {
                long IdGet = Convert.ToInt64(Request.QueryString["DanhMucID"]);
                LoadDM(IdGet);
                LoadDataQuanAo(IdGet);
            }
            else
            {
                Response.Redirect("TrangChu.aspx");
            }
        }
        catch (Exception ex)
        {
            Response.Redirect("TrangChu.aspx");

        }


    }

    void LoadDM(long IdDMInput)
    {
        var data = from q in db.DanhMucSanPhams
                   where q.DanhMucID == IdDMInput
                   select q;
        if (data != null && data.Count() > 0)
        {
            infoDM = data.First();
        }
    }

    void LoadDataQuanAo(long IdDMInput)
    {
        var data = from q in db.SanPhams
                   where q.DanhMucID == IdDMInput
                   select q;
        if (data != null && data.Count() > 0)
        {
            listSanPham = data.ToList();
        }
    }


    public static List<DanhMucSanPham> ListDM = new List<DanhMucSanPham>();
    

    void LoadData()
    {
        var data = from q in db.DanhMucSanPhams
                   orderby q.ViTri ascending
                   select q;
        if (data != null && data.Count() > 0)
        {
            ListDM = data.ToList();
        }
    }
}