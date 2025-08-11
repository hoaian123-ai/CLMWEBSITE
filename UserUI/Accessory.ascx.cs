using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class UserUI_Accessory : System.Web.UI.UserControl
{
    public static HTQLBHDataContext db = new HTQLBHDataContext();
    public static List<DanhMucSanPham> ListDM = new List<DanhMucSanPham>();
    public static List<SanPham> listPK = new List<SanPham>();
    public static List<SanPham> listPK1 = new List<SanPham>();
    protected void Page_Load(object sender, EventArgs e)
    {

        LoadDataXH();
        LoadDataXH1();
    }


    void LoadDataXH()
    {
        var data = from q in db.SanPhams
                   where q.DanhMucID == 7
                   select q;

        if (data != null && data.Count() > 0)
        {
            listPK = data.ToList();
        }
    }
    void LoadDataXH1()
    {
        var data = from q in db.SanPhams
                   where q.KhuyenMai == 4.ToString()
                   select q;

        if (data != null && data.Count() > 0)
        {
            listPK1 = data.ToList();
        }
    }
}