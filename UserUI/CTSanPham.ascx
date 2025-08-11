<%@ Control Language="C#" AutoEventWireup="true" CodeFile="CTSanPham.ascx.cs" Inherits="UserUI_CTSanPham" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Tiết Sản Phẩm</title>
    <!-- reset css -->
    <link rel="stylesheet" href="./assets/css/reset.css" />

    <!-- add bootstrap -->
    <link rel="preconnect" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- style css -->
    <link rel="stylesheet" href="./assets/css/style.css" />

    <!-- style about html -->
    <link rel="stylesheet" href="./assets/css/styleabout.css" />

    <!-- fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet" />

    <!-- icon -->
    <link rel="stylesheet" href="./assets/icon/themify-icons/themify-icons.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
    <link rel="manifest" href="./assets/favicon/manifest.json" />
    <meta name="msapplication-TileColor" content="#ffffff" />
    <meta name="msapplication-TileImage" content="./assets/favicon/ms-icon-144x144.png" />
    <meta name="theme-color" content="#ffffff" />

    <!-- Link to Bootstrap JS -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
            color: #333;
        }

        header {
            background-color: #333;
            color: #fff;
            padding: 10px;
            text-align: center;
        }

        .product-container {
            max-width: 800px;
            margin: auto;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
            border-radius: 5px;
            overflow: hidden;
        }

        .product-image {
            max-width: 100%;
            height: auto;
            border-bottom: 1px solid #ddd;
        }

        .product-details {
            padding: 20px;
        }

        h1 {
            color: #333;
        }

        .product-price {
            color: #e44d26;
            font-size: 1.5em;
            font-weight: bold;
        }

        .product-description {
            margin-top: 10px;
            line-height: 1.6;
        }

        .buy-button {
            display: inline-block;
            padding: 10px 20px;
            font-size: 1em;
            background-color: #4caf50;
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 20px;
            transition: background-color 0.3s ease;
        }

        .buy-button:hover {
            background-color: #45a049;
        }

        #reviewSection {    
            width: 800px;
            margin: 0 auto;
            margin-top: 20px;
            padding: 20px;
            background-color: #fff;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        .review-item {
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <div class="product-container">
        <div style="display: flex; justify-content: center;">
            <img style="max-height: 400px; object-fit: cover; border-radius: 12px; margin-top: 24px" class="product-image" src='<%="./assets/img/"+infoQuanAo.HinhAnh %>' alt="Hình ảnh sản phẩm">
        </div>
        <div class="product-details">
            <h1><%=infoQuanAo.TenSanPham %></h1>
            <div style="display:flex; align-items: center; column-gap: 24px; margin-bottom: -6px">
                <p class="product-price">Giá: <%= string.Format("{0:N0}", infoQuanAo.Gia) %> VNĐ</p>
                <p class="old-amount" style="font-size: 1.7rem; font-weight: 600;">Giá Gốc: <%= string.Format("{0:N0}", infoQuanAo.GiaGoc) %> VNĐ</p>
            </div>
            <p class="product-description"><%=infoQuanAo.MoTa %></p>
            <div>
                <label for="size">Chọn Size:</label>
                <asp:DropDownList ID="DropDownList" runat="server">
                    <asp:ListItem Text="S" Value="S"></asp:ListItem>
                    <asp:ListItem Text="M" Value="M"></asp:ListItem>
                    <asp:ListItem Text="L" Value="L"></asp:ListItem>
                    <asp:ListItem Text="XL" Value="XL"></asp:ListItem>
                </asp:DropDownList>
                <a style="margin-left: 8px; color: #999; font-style: italic" href="Size.aspx">Hướng dẫn chọn size</a>
                <div>
                    <div class="form-group mb-3 mt-4" style="display: flex; column-gap: 12px">
                        <div>
                            Số Lượng: <asp:TextBox ID="txtSL" runat="server" Width="50px" type="number" Text="1" data-max="<%=infoQuanAo.SLTonKho %>" onchange="updateQuantity()" oninput="validateQuantity(this)" onkeypress="return isNumberKey(event)"></asp:TextBox>
                        </div>
                        <div>
                            Màu Sắc: <%=infoQuanAo.MauSac %>
                        </div>
                        <div>
                            Số Lượng còn lại: <%=infoQuanAo.SLTonKho %>
                        </div>
                    </div>
                    <asp:Label ID="lblMessage" runat="server" CssClass="error-message" Visible="false"></asp:Label>
                </div>
            </div>
            <asp:Button CssClass="btn btn-danger" Style="padding: 8px 16px; font-size: 2rem; border-radius: 15px" runat="server" ID="btnDatHang" Text="Mua ngay" OnClick="btnDatHang_Click"></asp:Button>
            <asp:Button CssClass="btn btn-warning" Style="margin-left: 30px; padding: 8px 16px; font-size: 2rem; border-radius: 15px" runat="server" ID="btnGioHang" Text="Thêm vào giỏ hàng" OnClick="btnGioHang_Click"></asp:Button>
        </div>
    </div>
    <div id="reviewSection">
        <h2>Đánh Giá Của Người Dùng</h2>
        <p><strong>Điểm đánh giá trung bình:</strong> <asp:Label ID="lblDiemDanhGia" runat="server" /></p>
        <asp:Repeater ID="rptReviews" runat="server">
            <ItemTemplate>
                <div class="review-item">
                    <p><strong>Người dùng:</strong> <%# Eval("TenDangNhap") %></p>
                    <p><strong>Số sao:</strong> <%# Eval("SoSao") %> ★</p>
                    <p><strong>Nội dung:</strong> <%# Eval("NoiDung") %></p>
                    <hr />
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <script type="text/javascript">
        function updateQuantity() {
            var txtSL = document.getElementById('<%= txtSL.ClientID %>');
            var maxQuantity = parseInt(txtSL.getAttribute('data-max'));
            var currentQuantity = parseInt(txtSL.value);

            if (currentQuantity < 1 || isNaN(currentQuantity)) {
                txtSL.value = "1";
            } else if (currentQuantity > maxQuantity) {
                txtSL.value = maxQuantity.toString();
            }
        }
    </script>
</body>
</html>
