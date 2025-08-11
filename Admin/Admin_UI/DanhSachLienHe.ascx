<%@ Control Language="C#" AutoEventWireup="true" CodeFile="DanhSachLienHe.ascx.cs" Inherits="Admin_Admin_UI_DanhSachLienHe" %>

<style>
    table#ContentPlaceHolder2_gvContacts {
        width: 100%;
        text-align: center;
    }
    table {
        text-align:center;
        text-wrap: balance;
        width:100%
    }

    table tr th:nth-child(5) {
        width: 40%
    }

    table th, 
    table td {
        padding: 10px !important; 
        border: 1px solid #ddd;
    }

    table td {
        vertical-align: middle;
    }
</style>

<div>
    <h2 style="text-align:center; margin-bottom: 30px">Quản Lý Liên Hệ</h2>
    <asp:GridView ID="gvContacts" runat="server" AutoGenerateColumns="false" OnRowEditing="gvContacts_RowEditing" OnRowUpdating="gvContacts_RowUpdating" OnRowCancelingEdit="gvContacts_RowCancelingEdit" DataKeyNames="LienHeID">
        <Columns>
            <asp:BoundField DataField="TaiKhoanID" HeaderText="ID" ReadOnly="True" />
            <asp:BoundField DataField="Ten" HeaderText="Tên Đăng Nhập" ReadOnly="True" />
            <asp:BoundField DataField="Email" HeaderText="Email" ReadOnly="True" />
            <asp:BoundField DataField="SDT" HeaderText="Số Điện Thoại" ReadOnly="True" />
            <asp:BoundField DataField="NoiDung" HeaderText="Nội Dung" ReadOnly="True" ControlStyle-Width="400px" />
            <asp:TemplateField HeaderText="Trạng Thái">
                <EditItemTemplate>
                    <asp:DropDownList ID="ddlTrangThai" runat="server">
                        <asp:ListItem Text="Chưa xem" Value="Chưa xem"></asp:ListItem>
                        <asp:ListItem Text="Đã xem" Value="Đã xem"></asp:ListItem>
                        <asp:ListItem Text="Đã phản hồi" Value="Đã phản hồi"></asp:ListItem>
                    </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="lblTrangThai" runat="server" Text='<%# Eval("TrangThai") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Phản Hồi">
                <EditItemTemplate>
                    <asp:TextBox ID="txtPhanHoi" runat="server" Text='<%# Bind("PhanHoi") %>' />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="lblPhanHoi" runat="server" Text='<%# Eval("PhanHoi") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowEditButton="True" HeaderText="Chỉnh Sửa" />
        </Columns>
    </asp:GridView>
</div>