<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Deleted-Product.ascx.cs" Inherits="Admin_Admin_UI_Deleted_Product" %>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<style>
    tr, td {
        text-align: left;
        display: inline-block;
    }
    tr {
        display: block;
        margin: 5px;
        border: 1px solid black;
        padding: 8px 16px;
    }
        .container1 {
        display: flex;
        justify-content: center;
    }
    .column {
        width: 48%;
    }
</style>

<div class="container">
    <h2>Xóa Sản Phẩm</h2>
    <div class="form-group">
        <label for="txtSanPhamID">Nhập SanPhamID:</label>
        <asp:TextBox ID="txtSanPhamID" runat="server" CssClass="form-control" placeholder="Nhập SanPhamID"></asp:TextBox>
    </div>
    <asp:Button ID="btnTimKiem" runat="server" Text="Tìm kiếm" CssClass="btn btn-primary" OnClick="btnTimKiem_Click" />
    <br />
    <br />
    <!-- Hiển thị thông tin sản phẩm -->
<asp:Panel ID="pnlThongTinSanPham" runat="server" Visible="false">
    <div class="container1">
        <div class="column">
            <table>
                <tr>
                    <td>SanPhamID:</td>
                    <td><asp:Label ID="lblSanPhamID" runat="server" /></td>
                </tr>
                <tr>
                    <td>Danh Mục ID:</td>
                    <td><asp:Label ID="lblDanhMucID" runat="server" /></td>
                </tr>
                <tr>
                    <td>Kiểu Dáng:</td>
                    <td><asp:Label ID="lblKieuDang" runat="server" /></td>
                </tr>
                <tr>
                    <td>Màu Sắc:</td>
                    <td><asp:Label ID="lblMauSac" runat="server" /></td>
                </tr>
                <tr>
                    <td>Tên Sản Phẩm:</td>
                    <td><asp:Label ID="lblTenSanPham" runat="server" /></td>
                </tr>
                <tr>
                    <td>Mô Tả:</td>
                    <td><asp:Label ID="lblMoTa" runat="server" /></td>
                </tr>
                <tr>
                    <td>Giá:</td>
                    <td><asp:Label ID="lblGia" runat="server" /></td>
                </tr>
            </table>
        </div>
        <div class="column">
            <table>
                <tr>
                    <td>Số Lượng Tồn Kho:</td>
                    <td><asp:Label ID="lblSLTonKho" runat="server" /></td>
                </tr>
                <tr>
                    <td>Nội Dung:</td>
                    <td><asp:Label ID="lblNoiDung" runat="server" TextMode="MultiLine" /></td>
                </tr>
                <tr>
                    <td>Khuyến Mãi:</td>
                    <td><asp:Label ID="lblKhuyenMai" runat="server" /></td>
                </tr>
                <tr>
                    <td>Giá Gốc:</td>
                    <td><asp:Label ID="lblGiaGoc" runat="server" /></td>
                </tr>
                <tr>
                    <td>Phần Trăm Giảm Giá:</td>
                    <td><asp:Label ID="lblPTGiam" runat="server" /></td>
                </tr>
                <tr>
                    <td>Hot:</td>
                    <td><asp:Label ID="lblHot" runat="server" /></td>
                </tr>
                <tr>
                    <td>Vị Trí Trang Chủ:</td>
                    <td><asp:Label ID="lblXuHuong" runat="server" /></td>
                </tr>
            </table>
        </div>
    </div>
    <div style=" margin-top: 20px;">
        <asp:Button ID="btnXoaSanPham" runat="server" Text="Xóa sản phẩm" CssClass="btn btn-danger" OnClick="btnXoaSanPham_Click" />
    </div>
</asp:Panel>
</div>

<div class="modal fade" id="confirmDeleteModal" tabindex="-1" role="dialog" aria-labelledby="confirmDeleteModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="confirmDeleteModalLabel">Xác nhận xóa sản phẩm</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <p>Bạn có chắc chắn muốn xóa sản phẩm này?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Hủy</button>
                <asp:Button ID="btnXoa" runat="server" Text="Xóa" CssClass="btn btn-danger" OnClick="btnXoa_Click" />
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">
    function showConfirmModal() {
        console.log("showConfirmModal function is called.");
        $('#confirmDeleteModal').modal('show');
    }
</script>
