using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class UserUI_Header : System.Web.UI.UserControl
{
    public static HTQLBHDataContext db = new HTQLBHDataContext();
    public static List<TuKhoa> ListTK = new List<TuKhoa>();
    protected void Page_Load(object sender, EventArgs e)
    {
        LoadData();
    }

    void LoadData()
    {
        var data = from q in db.TuKhoas
                   orderby q.ViTri ascending
                   select q;
        if (data != null && data.Count() > 0)
        {
            ListTK = data.ToList();
        }
    }




    protected void SearchButton_Click(object sender, EventArgs e)
    {
        string keyword = SearchField.Value.Trim();

        Response.Redirect("HienThiKetQua.aspx?keyword=" + keyword);
    }

}