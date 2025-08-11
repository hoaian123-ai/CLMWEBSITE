<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Add-Product.ascx.cs" Inherits="Admin_Admin_UI_Add_Product" %>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/cropperjs/1.5.12/cropper.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/cropperjs/1.5.12/cropper.min.js"></script>

<style>
    .container {
        display: flex;
        justify-content: space-between;
        gap: 80px
    }
    .column {
        width: 90%;
    }
    table {
        width: 100%;
    }
    tr, td {
        text-align: left;
        margin: 8px 0;
        display: block
    }
    textarea {
        width: 100%;
        min-height: 100px;
        padding: 8px 12px;
    }
    select {
        text-align: left;
        display: block;
        width: 150px;
        height: 30px;
        margin: 8px 0;
    }
    .btn-edit {
        padding: 8px 16px;
        border: 1px solid darkblue;
        background: lightblue;
        border-radius: 5px
    }
</style>

<div>
    <h2 style="text-align: center">Thêm Sản Phẩm</h2>
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red" />
    <div class="container">
        <div class="column">
            <asp:Table ID="tblAddProductLeft" runat="server">
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblDanhMucSanPham" runat="server" Text="Danh Mục Sản Phẩm: " />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:DropDownList ID="ddlDanhMucSanPham" runat="server">
                            <asp:ListItem Text="Quần tây" Value="1" />
                            <asp:ListItem Text="Sơ mi" Value="2" />
                            <asp:ListItem Text="Blazer" Value="3" />
                            <asp:ListItem Text="Áo Thun" Value="4" />
                            <asp:ListItem Text="Polo" Value="5" />
                            <asp:ListItem Text="Đồ Thu - Đông" Value="6" />
                        </asp:DropDownList>
                    </asp:TableCell>
                </asp:TableRow>
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblTenSanPham" runat="server" Text="Tên Sản Phẩm:" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:TextBox ID="txtTenSanPham" runat="server" />
                    </asp:TableCell>
                </asp:TableRow>
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblKieuDang" runat="server" Text="Kiểu Dáng:" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:TextBox ID="txtKieuDang" runat="server" />
                    </asp:TableCell>
                </asp:TableRow>
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblMauSac" runat="server" Text="Màu Sắc:" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:TextBox ID="txtMauSac" runat="server" />
                    </asp:TableCell>
                </asp:TableRow>
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblMoTaSanPham" runat="server" Text="Mô Tả Sản Phẩm:" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:TextBox ID="txtMoTaSanPham" runat="server" TextMode="MultiLine" Rows="5" />
                    </asp:TableCell>
                </asp:TableRow>
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblSoLuongTonKho" runat="server" Text="Số Lượng Tồn Kho:" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:TextBox ID="txtSoLuongTonKho" runat="server" />
                    </asp:TableCell>
                </asp:TableRow>
            </asp:Table>
        </div>
        <div class="column">
            <asp:Table ID="tblAddProductRight" runat="server">
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblHinhAnhSanPham" runat="server" Text="Hình Ảnh Sản Phẩm:" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:FileUpload ID="fileUploadHinhAnh" runat="server" OnChange="showImagePreview(this)" />
                        <asp:Image ID="imgPreview" runat="server" style="display: none; max-width: 100%;" />
                        <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#cropModal" style="display: none;" id="btnCrop">Review</button>
                    </asp:TableCell>
                </asp:TableRow>
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblNoiDung" runat="server" Text="Nội Dung:" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:TextBox ID="txtNoiDung" runat="server" TextMode="MultiLine" Rows="5" />
                    </asp:TableCell>
                </asp:TableRow>
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblPhanTramGiamGia" runat="server" Text="Phần Trăm Giảm Giá (%):" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:TextBox ID="txtPhanTramGiamGia" runat="server" />
                    </asp:TableCell>
                </asp:TableRow>
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblGiaGoc" runat="server" Text="Giá Gốc:" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:TextBox ID="txtGiaGoc" runat="server" />
                    </asp:TableCell>
                </asp:TableRow>
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblDoHot" runat="server" Text="Độ Hot:" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:DropDownList ID="ddlDoHot" runat="server">
                            <asp:ListItem Text="Không" Value="" />
                            <asp:ListItem Text="Nổi bật" Value="Nổi bật" />
                        </asp:DropDownList>
                    </asp:TableCell>
                </asp:TableRow>
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label ID="lblViTriTrangChu" runat="server" Text="Vị trí tại trang chủ:" />
                    </asp:TableCell>
                    <asp:TableCell>
                        <asp:DropDownList ID="ddlViTriTrangChu" runat="server">
                            <asp:ListItem Text="Top" Value="1" />
                            <asp:ListItem Text="Mid" Value="2" />
                            <asp:ListItem Text="Bottom" Value="3" />
                        </asp:DropDownList>
                    </asp:TableCell>
                </asp:TableRow>
            </asp:Table>
        </div>
    </div>
    <div style=" margin-top: 20px;">
        <asp:Button ID="btnAddProduct" class="btn-edit" runat="server" Text="Thêm Sản Phẩm" OnClick="btnAddProduct_Click" />
    </div>
</div>

<div class="modal fade" id="cropModal" tabindex="-1" role="dialog" aria-labelledby="cropModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="cropModalLabel">Review ảnh</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <div class="img-container" style="display: flex; justify-content:center">
                    <img id="image" src="" alt="Hình Ảnh" style="width: 278px; height: auto; ofject-fit: cover;">
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Đóng</button>
                <button type="button" class="btn btn-primary" id="cropAndSave">Crop & Lưu</button>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">
    var cropper;

    function showImagePreview(input) {
        if (input.files && input.files[0]) {
            var reader = new FileReader();
            reader.onload = function (e) {
                $('#image').attr('src', e.target.result);
                $('#cropModal').modal('show');

                $('#cropModal').on('shown.bs.modal', function () {
                    cropper = new Cropper(document.getElementById('image'), {
                        aspectRatio: 273 / 278,
                        viewMode: 3,
                        preview: '#imgPreview'
                    });
                }).on('hidden.bs.modal', function () {
                    cropper.destroy();
                    cropper = null;
                });
            }

            reader.readAsDataURL(input.files[0]);
            $('#btnCrop').show();
        }
    }

    $('#cropAndSave').click(function () {
        if (!cropper) {
            return;
        }

        var canvas = cropper.getCroppedCanvas({
            width: 273,
            height: 278,
        });

        canvas.toBlob(function (blob) {
            var url = URL.createObjectURL(blob);
            var reader = new FileReader();

            reader.onloadend = function () {
                document.getElementById('<%= imgPreview.ClientID %>').src = reader.result;
                document.getElementById('<%= imgPreview.ClientID %>').style.display = 'block';
                $('#cropModal').modal('hide');
            }

            reader.readAsDataURL(blob);
        });
    });
</script>
