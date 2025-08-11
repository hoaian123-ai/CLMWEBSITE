<%@ Control Language="C#" AutoEventWireup="true" CodeFile="ThongTinLienHe.ascx.cs" Inherits="User_User_UI_ThongTinLienHe" %>

<style>
    table {
        width: 100%;
        text-align: center;
        text-wrap: balance;
    }
    
    table tr th:nth-child(2) {
        width: 50%
    }

    table th,
    table td {
        padding: 10px;
        border: 1px solid #ddd;
    }

    table td {
        vertical-align: middle;
    }
</style>
<div>
    <h2 style="text-align:center; margin-bottom: 30px">Thông Tin Liên Hệ Đã Gửi</h2>
    <asp:Label ID="lblmessage" class="label-message" runat="server" ForeColor="Green"></asp:Label>
<asp:GridView ID="gvContacts" runat="server" AutoGenerateColumns="false" OnRowDeleting="gvContacts_RowDeleting" DataKeyNames="LienHeID">
    <Columns>
        <asp:BoundField DataField="LienHeID" HeaderText="Mã Liên Hệ" />
        <asp:BoundField DataField="NoiDung" HeaderText="Nội Dung" ControlStyle-Width="400px" />
        <asp:BoundField DataField="TrangThai" HeaderText="Trạng Thái" />
        <asp:BoundField DataField="PhanHoi" HeaderText="Phản Hồi" />
        <asp:TemplateField HeaderText="Hành Động">
            <ItemTemplate>
                <asp:Button ID="btnDelete" runat="server" Text="Xóa" CommandName="Delete" CommandArgument='<%# Container.DataItemIndex %>' OnClientClick="return confirm('Bạn có chắc chắn muốn xóa?');" />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>
</div>
