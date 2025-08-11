<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Order_List.ascx.cs" Inherits="Admin_Admin_UI_Order_List" %>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<style>
    .container{
        max-width: 1400px
    }
    table {
        width:100%;
        text-align:center
    }
    select {
    text-align: center;
}
</style>

<div class="container">
    <h2 style="text-align:center; margin-bottom: 50px">Danh Sách Đơn Hàng</h2>
    <asp:GridView ID="GridViewDonHang" runat="server" CssClass="table table-striped" AutoGenerateColumns="False" 
    OnRowDataBound="GridViewDonHang_RowDataBound" OnRowUpdating="GridViewDonHang_RowUpdating" OnRowEditing="GridViewDonHang_RowEditing" DataKeyNames="DonHangID" OnRowCancelingEdit="GridViewDonHang_RowCancelingEdit">
    <Columns>
        <asp:TemplateField HeaderText="STT">
            <ItemTemplate>
                <asp:Label ID="lblSTT" runat="server" Text='<%# Container.DataItemIndex + 1 %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
        <asp:BoundField DataField="DonHangID" HeaderText="Mã Đơn Hàng" />
        <asp:BoundField DataField="TaiKhoanID" HeaderText="Mã Tài Khoản" />
        <asp:BoundField DataField="TenKhach" HeaderText="Tên người dùng" />
        <asp:BoundField DataField="NgayDatHang" HeaderText="Ngày Đặt Hàng" DataFormatString="{0:dd/MM/yyyy}" />
        <asp:BoundField DataField="DiaChi" HeaderText="Địa Chỉ" />
        <asp:BoundField DataField="SoDienThoai" HeaderText="Số Điện Thoại" />
        <asp:BoundField DataField="TrangThai" HeaderText="Trạng Thái"/>
        <asp:TemplateField HeaderText="Ngày Giao Hàng">
            <ItemTemplate>
                <asp:Label ID="lblNgayGiaoHang" runat="server" Text='<%# Eval("DuKienGiao", "{0:dd/MM/yyyy}") %>'></asp:Label>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtNgayGiaoHang" runat="server" CssClass="datepicker" Text='<%# Bind("DuKienGiao", "{0:dd/MM/yyyy}") %>'></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtNgayGiaoHang" ErrorMessage="*" ValidationGroup="Update"></asp:RequiredFieldValidator>
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Cập Nhật Trạng Thái">
            <ItemTemplate>
                <asp:DropDownList ID="ddlTrangThai" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlTrangThai_SelectedIndexChanged">
                    <asp:ListItem Text="Đang xử lý" Value="Đang xử lý"></asp:ListItem>
                    <asp:ListItem Text="Đã duyệt thành công đơn hàng" Value="Đã duyệt thành công đơn hàng"></asp:ListItem>
                    <asp:ListItem Text="Đơn hàng đã giao cho đơn vị vận chuyển" Value="Đơn hàng đã giao cho đơn vị vận chuyển"></asp:ListItem>
                    <asp:ListItem Text="Đang giao hàng" Value="Đang giao hàng"></asp:ListItem>
                    <asp:ListItem Text="Đang trên đường giao hàng" Value="Đang trên đường giao hàng"></asp:ListItem>
                    <asp:ListItem Text="Giao hàng thành công" Value="Giao hàng thành công"></asp:ListItem>
                </asp:DropDownList>
            </ItemTemplate>
        </asp:TemplateField>
        <asp:CommandField ShowEditButton="True" />
    </Columns>
</asp:GridView>

</div>
<script>
    $(document).ready(function () {
        $('.datepicker').datepicker({
            dateFormat: 'dd/mm/yy',
            minDate: '+5d'
        });
    });
</script>

