<%@ Control Language="C#" AutoEventWireup="true" CodeFile="TrangThaiDonHang.ascx.cs" Inherits="User_User_UI_TrangThaiDonHang" %>

<style>
    table#ContentPlaceHolder2_TrangThaiDonHang1_gvOrders {
        width: 111%;
        text-align: center;
        border-collapse: collapse;
    }

        table#ContentPlaceHolder2_TrangThaiDonHang1_gvOrders th,
        table#ContentPlaceHolder2_TrangThaiDonHang1_gvOrders td {
            border: 1px solid #ddd;
            padding: 8px;
        }

        table#ContentPlaceHolder2_TrangThaiDonHang1_gvOrders th {
            background-color: #f2f2f2;
        }

    table {
        width: 100%;
        text-align: center;
        text-wrap: balance;
    }

        table th,
        table td {
            padding: 10px;
            border: 1px solid #ddd;
        }

        table td, table th {
            vertical-align: middle !important;
        }

    input {
        background: lightblue;
        border-radius: 999px;
        width: 100%;
        height: 38px;
        margin: 0 auto;
        padding: 8px 16px;
        border: 1px solid darkblue;
    }

    .label-message {
        display: flex;
        justify-content: center;
        margin-bottom: 15px;
    }
    .label-fill {
        font-size: 2rem !important;
        margin: 24px 0;
    }
    select#ContentPlaceHolder2_TrangThaiDonHang1_ddlFilterByStatus {
        padding: 8px
    }
</style>

<div style="margin-top: 20px;">
    <h2 style="text-align: center; margin-bottom: 15px; font-size: 2.5rem" >Trạng Thái Đơn Hàng</h2>
    <asp:Label ID="lblmessage1" class="label-message" runat="server" ForeColor="Green"></asp:Label>

    <label style="font-size: 1.3rem" class="label-fill" for="ddlLocTrangThai">Lọc theo trạng thái đơn hàng:</label>
    <asp:DropDownList ID="ddlFilterByStatus" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlFilterByStatus_SelectedIndexChanged">
        <asp:ListItem Text="Tất cả" Value=""></asp:ListItem>
        <asp:ListItem Text="Đang xử lý" Value="Đang xử lý"></asp:ListItem>
        <asp:ListItem Text="Đã duyệt thành công đơn hàng" Value="Đã duyệt thành công đơn hàng"></asp:ListItem>
        <asp:ListItem Text="Đơn hàng đã giao cho đơn vị vận chuyển" Value="Đơn hàng đã giao cho đơn vị vận chuyển"></asp:ListItem>
        <asp:ListItem Text="Đang giao hàng" Value="Đang giao hàng"></asp:ListItem>
        <asp:ListItem Text="Đang trên đường giao hàng" Value="Đang trên đường giao hàng"></asp:ListItem>
        <asp:ListItem Text="Giao hàng thành công" Value="Giao hàng thành công"></asp:ListItem>
    </asp:DropDownList>
    <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false" OnRowDataBound="gvOrders_RowDataBound" OnRowCommand="gvOrders_RowCommand">
        <Columns>
            <asp:TemplateField HeaderText="Hình Ảnh">
                <ItemTemplate>
                    <img src='<%# Eval("HinhAnh", "/assets/img/{0}") %>' alt="Hình Ảnh" width="70" height="70" style="margin: 24px" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="TenSanPham" HeaderText="Tên Sản Phẩm" />
            <asp:BoundField DataField="MauSac" HeaderText="Màu Sắc" />
            <asp:BoundField DataField="Size" HeaderText="Kích Thước" />
            <asp:BoundField DataField="SoLuong" HeaderText="Số Lượng" />
            <asp:BoundField DataField="TrangThai" HeaderText="Trạng Thái" />
            <asp:BoundField DataField="DuKienGiao" HeaderText="Ngày Giao Hàng" DataFormatString="{0:dd/MM/yyyy}" />
            <asp:BoundField DataField="TongGiaTri" HeaderText="Tổng Giá Trị" DataFormatString="{0:#,##0 ₫}" HtmlEncode="False" />
            <asp:TemplateField HeaderText="Hành Động">
                <ItemTemplate>
                    <asp:Button ID="btnCancelOrder" runat="server" Text="Hủy Đơn" CommandName="CancelOrder" CommandArgument='<%# Eval("DonHangID") %>' CssClass="cancel-order-button" />
                    <asp:Button ID="btnRateOrder" runat="server" Text="Đánh Giá" CommandName="RateOrder" CommandArgument='<%# Eval("DonHangID") %>' CssClass="rate-order-button" Style="display: none;" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</div>
