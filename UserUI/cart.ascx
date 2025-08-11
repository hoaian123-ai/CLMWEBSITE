<%@ Control Language="C#" AutoEventWireup="true" CodeFile="cart.ascx.cs" Inherits="UserUI_cart" %>

<style>
    .btn-default:hover {
        color: black;
        outline: 1px solid black;
    }

    table tr {
        text-align:center
    }

    table tr td {
        vertical-align: middle
    }

    .delete-button {
        width: 39px;
        border: none;
        background-color: white;    
        font-size: 2rem;
        font-weight: 600;
    }

    .empty-cart-message {
        text-align:center;
        display:block;
        font-size: 2.3rem;
        color: chocolate;
        font-weight: 500;
    }
    .centered-image {
        text-align: center;
    }

    .centered-image img {
        vertical-align: middle;
    }

    .centered-content {
        text-align: left;
        vertical-align: middle;
}
    .quantity-button {
        background-color: white;
        font-size: 2rem;
        border: none;
    }

    .quantity-control{
        display: flex;
        align-items: center;
        justify-content: space-around
    }
    html, body {
    overflow-y: hidden;
}

</style>

    <asp:Label ID="lblEmptyCart" runat="server" Text="Giỏ hàng của bạn đang rỗng" Visible="False" class="empty-cart-message"></asp:Label>
    <div class="col-md-10 col-sm-12 d-flex justify-content-center space-between">
        <h1>Shopping cart</h1>
        <div class="goods-page" style="width:1200px; height: 560px; margin-left: 140px">
            <asp:Panel ID="pnlCart" runat="server">
                <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-responsive" DataKeyNames="GioHangID" OnRowDataBound="gvCart_RowDataBound">
                    <Columns>
                        <asp:TemplateField HeaderText="Hình Ảnh">
                            <ItemTemplate>
                                <div class="">
                                    <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("HinhAnh", "~/assets/img/{0}") %>' Width="100px" class="centered-image"/>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Mô Tả">
                            <ItemTemplate>
                                <div class="centered-content">
                                    <h3>
                                        <asp:HyperLink ID="productNameLink" style="color: black"  runat="server" Text='<%# Eval("TenSanPham") %>'></asp:HyperLink>
                                    </h3>
                                    <p><%# Eval("MoTa") %></p>
                                    <label>Màu Sắc: </label>
                                    <span><%# Eval("MauSac") %></span>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                       <asp:TemplateField HeaderText="Kích Thước">
                            <ItemTemplate>
                                <asp:DropDownList ID="ddlKichThuoc" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlKichThuoc_SelectedIndexChanged">
                                    <asp:ListItem Text="S" Value="S"></asp:ListItem>
                                    <asp:ListItem Text="M" Value="M"></asp:ListItem>
                                    <asp:ListItem Text="L" Value="L"></asp:ListItem>
                                    <asp:ListItem Text="XL" Value="XL"></asp:ListItem>
                                </asp:DropDownList>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Số Lượng">
                            <ItemTemplate>
                                <div class="quantity-control">
                                    <asp:Button ID="btnMinus" runat="server" Text="-" OnClick="BtnMinus_Click" CssClass="quantity-button" />
                                    <asp:Label ID="lblSoLuong" runat="server" Text='<%# Eval("SoLuong") %>' CssClass="quantity-label" />
                                    <asp:Button ID="btnPlus" runat="server" Text="+" OnClick="BtnPlus_Click" CssClass="quantity-button" />
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Đơn Giá">
                            <ItemTemplate>
                                <asp:Label ID="lblGia" runat="server" Text='<%# String.Format("{0:N0} VNĐ", Eval("Gia")) %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Thành Tiền">
                            <ItemTemplate>
                                <asp:Label ID="lblThanhTien" runat="server" Text='<%# String.Format("{0:N0} VNĐ", Convert.ToInt32(Eval("SoLuong")) * Convert.ToInt32(Eval("Gia"))) %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Xóa">
                            <ItemTemplate>
                                <asp:Button ID="btnDelete" runat="server" Text="X" CommandArgument='<%# Eval("GioHangID") %>' OnClick="BtnDelete_Click" CssClass="delete-button"></asp:Button>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
                <div class="shopping-total">
                    <em>Tổng đơn hàng: </em>
                    <strong class="price"><asp:Label ID="lblTongGia" runat="server" Text=""></asp:Label></strong>
                </div>
            </asp:Panel>
            <a href="TrangChu.aspx">
                <button class="btn btn-default" style="font-size: 2rem; margin-top: 20px; margin-right: 12px" type="button">Tiếp tục mua sắm <i class="fa fa-shopping-cart"></i></button>
            </a>
            <asp:Button ID="btnDatHangCuaGio" style="font-size: 2rem; margin-top: 20px" runat="server" Text="Đặt Hàng" CssClass="btn btn-success" OnClick="btnDatHangCuaGio_Click" Height="40px" Width="150px" />
        </div>
    </div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        var quantityControls = document.querySelectorAll('.quantity-control');

        if (quantityControls.length === 0) {
            console.error("Không tìm thấy phần tử nào với lớp 'quantity-control'");
            return;
        }

        quantityControls.forEach(function (control) {
            var btnMinus = control.querySelector('.btn-minus');
            var btnPlus = control.querySelector('.btn-plus');
            var lblSoLuong = control.querySelector('.quantity-label');
            var lblGia = control.closest('tr').querySelector('.lblGia');

            if (!btnMinus || !btnPlus || !lblSoLuong || !lblGia) {
                console.error("Không tìm thấy phần tử con cần thiết trong 'quantity-control'");
                return;
            }

            btnMinus.addEventListener('click', function (event) {
                event.preventDefault();
                var currentQuantity = parseInt(lblSoLuong.textContent);
                if (currentQuantity > 0) {
                    currentQuantity--;
                    lblSoLuong.textContent = currentQuantity;
                    updatePrice(lblGia, currentQuantity);
                    updateDatabase(lblSoLuong);
                }
            });

            btnPlus.addEventListener('click', function (event) {
                event.preventDefault();
                var currentQuantity = parseInt(lblSoLuong.textContent);
                currentQuantity++;
                lblSoLuong.textContent = currentQuantity;
                updatePrice(lblGia, currentQuantity);
                updateDatabase(lblSoLuong);
            });
        });
    });

    function updatePrice(lblGia, quantity) {
        var gia = parseInt(lblGia.textContent.replace(/\D/g, ''));
        var totalPrice = gia * quantity;
        lblGia.textContent = formatCurrency(totalPrice);
    }

    function updateDatabase(lblSoLuong) {
        var gioHangID = lblSoLuong.dataset.giohangid;
        var soLuong = lblSoLuong.textContent;

        fetch('update_cart_item.aspx', {
            method: 'POST',
            body: JSON.stringify({ gioHangID: gioHangID, soLuong: soLuong }),
            headers: {
                'Content-Type': 'application/json'
            }
        }).then(response => {
            // Xử lý phản hồi từ máy chủ (nếu cần)
        }).catch(error => {
            console.error('Error:', error);
    });
    }

    function formatCurrency(amount) {
        return new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(amount);
    }
</script>

