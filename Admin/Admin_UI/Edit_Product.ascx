<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Edit_Product.ascx.cs" Inherits="Admin_Admin_UI_Edit_Product" %>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<style>
    table {
        width: 80%
    }
    h2 {
        text-align:center
    }
    select {
        text-align: left;
        display: block;
        width: 150px;
        height: 30px;
        margin: 8px 0;
    }
    textarea {
        width: 100%;
        min-height: 100px;
        padding: 8px 12px;
    }

    tr td:first-child {
        text-align: left
    }

    .btn-edit {
        padding: 8px 16px;
        border: 1px solid darkblue;
        background: lightblue;
        border-radius: 5px
    }
    .btn-taoanh {
        display: inline-block;
    }
</style>

<h2>Sửa Sản Phẩm</h2>
<asp:Label ID="lblMessage" style="text-align: center !important; display: block; margin: 15px auto" runat="server" ForeColor="Red" />
<asp:TextBox ID="txtSanPhamID" runat="server" placeholder="Nhập SanPhamID" />
<asp:Button ID="btnTimKiem" class="btn-edit" runat="server" Text="Tìm kiếm" OnClick="btnTimKiem_Click" />
<br />
<asp:Panel ID="pnlThongTinSanPham" runat="server" Visible="false">
    <div style="display: flex; flex-direction: row; margin: 20px 0 20px 6%;">
        <!-- Cột 1 -->
        <div style="flex: 1;">
            <table>
                <tr>
                    <td>SanPhamID:</td>
                    <td><asp:Label ID="lblSanPhamID" style="text-align: left; display: block" runat="server" /></td>
                </tr>
                <tr>
                    <td>Danh Mục:</td>
                    <td>
                        <asp:DropDownList ID="ddlDanhMucSanPham" runat="server">
                            <asp:ListItem Text="Quần tây" Value="1" />
                            <asp:ListItem Text="Sơ mi" Value="2" />
                            <asp:ListItem Text="Blazer" Value="3" />
                            <asp:ListItem Text="Áo Thun" Value="4" />
                            <asp:ListItem Text="Polo" Value="5" />
                            <asp:ListItem Text="Đồ Thu - Đông" Value="6" />
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>Kiểu Dáng:</td>
                    <td><asp:TextBox ID="txtKieuDang" runat="server" /></td>
                </tr>
                <tr>
                    <td>Màu Sắc:</td>
                    <td><asp:TextBox ID="txtMauSac" runat="server" /></td>
                </tr>
                <tr>
                    <td>Tên Sản Phẩm:</td>
                    <td><asp:TextBox ID="txtTenSanPham" runat="server" /></td>
                </tr>
                <tr>
                    <td>Mô Tả:</td>
                    <td><asp:TextBox ID="txtMoTa" runat="server" TextMode="MultiLine" /></td>
                </tr>
                <tr>
                    <td>Tồn Kho:</td>
                    <td><asp:TextBox ID="txtSLTonKho" runat="server" /></td>
                </tr>
            </table>
        </div>
        <!-- Cột 2 -->
        <div style="flex: 1;">
            <table>
                <tr>
                    <td>Hình Ảnh:</td>
                    <td>
                        <asp:FileUpload ID="fileUploadHinhAnh" class="btn-taoanh" runat="server" />
                        <asp:Button ID="btnTaoAnhMoi" class="btn-taoanh" runat="server" Text="Tạo ảnh mới" OnClick="btnTaoAnhMoi_Click" />
                        <br />
                        <asp:Image ID="imgHinhAnh" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td>Nội Dung:</td>
                    <td><asp:TextBox ID="txtNoiDung" runat="server" TextMode="MultiLine" /></td>
                </tr>
                <tr>
                    <td>Giá Gốc:</td>
                    <td><asp:TextBox ID="txtGiaGoc" runat="server" /></td>
                </tr>
                <tr>
                    <td>Giảm Giá (%):</td>
                    <td><asp:TextBox ID="txtPTGiam" runat="server" /></td>
                </tr>
                <tr>
                    <td>Độ Hot:</td>
                    <td>
                        <asp:DropDownList ID="ddlDoHot" runat="server">
                            <asp:ListItem Text="Không" Value="" />
                            <asp:ListItem Text="Nổi bật" Value="Nổi bật" />
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>Vị Trí:</td>
                    <td>
                        <asp:DropDownList ID="ddlViTriTrangChu" runat="server">
                            <asp:ListItem Text="Top" Value="1" />
                            <asp:ListItem Text="Mid" Value="2" />
                            <asp:ListItem Text="Bottom" Value="3" />
                        </asp:DropDownList>
                    </td>
                </tr>
            </table>
        </div>
    </div>
    <asp:Button ID="btnCapNhat" runat="server" class="btn-edit" Text="Cập Nhật" OnClick="btnCapNhat_Click" />
</asp:Panel>
