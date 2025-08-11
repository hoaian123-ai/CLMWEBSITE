using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

public partial class Admin_Admin_UI_DanhSachLienHe : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadContacts();
        }
    }

    private void LoadContacts()
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"
                SELECT LienHeID, TaiKhoanID, Ten, Email, SDT, NoiDung, TrangThai, PhanHoi
                FROM LienHe";
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();
            gvContacts.DataSource = reader;
            gvContacts.DataBind();
        }
    }

    protected void gvContacts_RowEditing(object sender, GridViewEditEventArgs e)
    {
        gvContacts.EditIndex = e.NewEditIndex;
        LoadContacts();
    }

    protected void gvContacts_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        int lienHeID = Convert.ToInt32(gvContacts.DataKeys[e.RowIndex].Value);
        GridViewRow row = gvContacts.Rows[e.RowIndex];
        string phanHoi = ((TextBox)row.FindControl("txtPhanHoi")).Text;
        string trangThai = ((DropDownList)row.FindControl("ddlTrangThai")).SelectedValue;

        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "UPDATE LienHe SET PhanHoi = @PhanHoi, TrangThai = @TrangThai WHERE LienHeID = @LienHeID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@PhanHoi", phanHoi);
            cmd.Parameters.AddWithValue("@TrangThai", trangThai);
            cmd.Parameters.AddWithValue("@LienHeID", lienHeID);
            con.Open();
            cmd.ExecuteNonQuery();
        }

        gvContacts.EditIndex = -1;
        LoadContacts();
    }

    protected void gvContacts_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        gvContacts.EditIndex = -1;
        LoadContacts();
    }
}