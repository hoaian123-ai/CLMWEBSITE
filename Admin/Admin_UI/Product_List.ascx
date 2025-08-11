<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Product_List.ascx.cs" Inherits="Admin_Admin_UI_Product_List" %>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<style>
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
    
</style>

    <h2 style="text-align:center">Danh Sách Sản Phẩm</h2>
    <asp:GridView ID="GridViewSanPham" runat="server" CssClass="table table-striped" AutoGenerateColumns="False">
        <Columns>
            <asp:TemplateField HeaderText="STT">
                <ItemTemplate>
                    <asp:Label ID="lblSTT" runat="server" Text='<%# Container.DataItemIndex + 1 %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Hình ảnh">
                <ItemTemplate>
                    <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("HinhAnh", "/assets/img/{0}") %>' Width="100px" Height="100px" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="SanPhamID" HeaderText="ID" />
            <asp:BoundField DataField="DanhMucID" HeaderText="Danh Mục" />
            <asp:BoundField DataField="MauSac" HeaderText="Màu Sắc" />
            <asp:BoundField DataField="TenSanPham" HeaderText="Tên Sản Phẩm" />
            <asp:BoundField DataField="Gia" HeaderText="Giá" />
            <asp:BoundField DataField="SLTonKho" HeaderText="Số Lượng" />
            <asp:BoundField DataField="KhuyenMai" HeaderText="Khuyến Mãi" />
            <asp:BoundField DataField="GiaGoc" HeaderText="Giá Gốc" />
            <asp:BoundField DataField="PTGiam" HeaderText="Giảm (%)" />
            <asp:BoundField DataField="XuHuong" HeaderText="Xu Hướng" />
            <asp:BoundField DataField="LuotXem" HeaderText="Lượt Xem" />
            <asp:BoundField DataField="LuotMua" HeaderText="Lượt Mua" />
            <asp:BoundField DataField="DanhGia" HeaderText="Đánh Giá" />
            <asp:BoundField DataField="DiemDanhGia" HeaderText="Điểm Đánh Giá" />
        </Columns>
    </asp:GridView>
