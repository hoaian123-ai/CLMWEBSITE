<%@ Control Language="C#" AutoEventWireup="true" CodeFile="CTDanhMuc.ascx.cs" Inherits="UserUI_CTDanhMuc" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Về C-L-M</title>

    <!-- reset css -->
    <link rel="stylesheet" href="./assets/css/reset.css" />

    <!-- add bootstrap -->
    <link
        rel="preconnect"
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist" />
    <link
        rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- style css -->
    <link rel="stylesheet" href="./assets/css/style.css" />

    <!-- style about html -->
    <link rel="stylesheet" href="./assets/css/styleabout.css" />

    <!-- fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
        href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700;800;900&display=swap"
        rel="stylesheet" />

    <!-- icon -->
    <link
        rel="stylesheet"
        href="./assets/icon/themify-icons/themify-icons.css" />

    <link
        rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />

    <link rel="manifest" href="./assets/favicon/manifest.json" />
    <meta name="msapplication-TileColor" content="#ffffff" />
    <meta
        name="msapplication-TileImage"
        content="./assets/favicon/ms-icon-144x144.png" />
    <meta name="theme-color" content="#ffffff" />
    <!-- Link to Bootstrap JS -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>

    <style>
.carousel-control-prev,
.carousel-control-next {
    position:absolute;
    border-radius: 50%; /* Bo tròn nút */
    top: auto;
}    

.carousel-control-prev {
    top: 50%;
    transform: translateY(-50%);
    left: -150px;
}

.carousel-control-next {
    top: 50%;
    transform: translateY(-50%);
    right: -150px;
}

.carousel-control-prev-icon,
.carousel-control-next-icon {
    width: 44px;
    height: 44px;
}

.carousel-control-prev-icon,
.carousel-control-next-icon {
    background-color: black; /* Màu biểu tượng */
    border-radius: 50%; /* Bo tròn biểu tượng */
    color: black;
}
.tab-content{
    margin: 50px 0;
}
    </style>
</head>
<body>


        <!-- Product -->
<div class="tab-content">
    <div class="main-content">
        <div id="myCarousel" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">
                <% for (int i = 0; i < listSanPham.Count; i += 4)
                   { %>
                <div class="carousel-item <% if (i == 0) { %>active<% } %>">
                    <div class="list-product">
                        <% for (int j = i; j < i + 4 && j < listSanPham.Count; j++)
                           { %>
                        
                            <!-- Nội dung sản phẩm -->
                            <div class="product-item" style="width: 99%; object-fit: cover; max-width: auto">
                    <div class="tag-product-item">
                        <div class="row_flex">
                            <div class="evalute">
                                <span><%=listSanPham[j].DanhGia%></span>
                                <i class="ti-star"></i>
                                <span>(<%=listSanPham[j].LuotXem%>)</span>
                            </div>
                            <div class="tag-container text-center">
                                <div class="reduction-rate">
                                    <%=listSanPham[j].PTGiam%> %
                                </div>
                                <% if (!string.IsNullOrEmpty(listSanPham[j].Hot))
                                   { %>
                                <div class="hot"><%=listSanPham[j].Hot%> </div>
                                <% } %>
                            </div>
                        </div>
                    </div>

                    <div>
                        <!-- Button to trigger modal -->
                        <img src='<%="./assets/img/" + listSanPham[j].HinhAnh%>' class="feature" alt="" data-toggle="modal" data-target="#myModal<%=j%>">

                        <!-- The Modal -->
                        <div class="modal fade" id="myModal<%=j%>" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h1 class="modal-title" style="font-size: 2.5rem; font-weight: 700" id="exampleModalLabel">Thông tin sản phẩm</h1>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>

                                    </div>

                                    <div class="modal-body">
                                        <div class="row">
                                            <div class="col">
                                                <img src='<%="./assets/img/" + listSanPham[j].HinhAnh%>' class="feature" style="height: auto" alt="">
                                            </div>
                                            <div class="col" style="border-left: 1px solid black; margin-left: 1px">
                                                <div class="row mt-4">
                                                    <h2 style="font-size: 2.2rem; font-weight: 600"><%=listSanPham[j].TenSanPham%></h2>
                                                    <div class="price">
                                                        <div class="row_flex" style="align-items: center; justify-content: center; column-gap: 20px">
                                                            <div class="price-amount">
                                                                <%= string.Format("{0:N0}", listSanPham[j].Gia) %> VNĐ
                                                            </div>
                                                            <% if (listSanPham[j].GiaGoc != "")
                                                               { %>
                                                            <div class="old-amount" style="font-size: 1.8rem">
                                                                <%= string.Format("{0:N0}", listSanPham[j].GiaGoc) %> VNĐ
                                                            </div>
                                                            <% } %>
                                                        </div>
                                                    </div>
                                                    <div>
                                                        <label for="size">Chọn Size:</label>
                                                        <asp:DropDownList ID="DropDownList2" runat="server">
                                                            <asp:ListItem Text="S" Value="S"></asp:ListItem>
                                                            <asp:ListItem Text="M" Value="M"></asp:ListItem>
                                                            <asp:ListItem Text="L" Value="L"></asp:ListItem>
                                                            <asp:ListItem Text="XL" Value="XL"></asp:ListItem>
                                                        </asp:DropDownList>
                                                        <a style="margin-left: 8px; color: #999; font-style: italic" href="Size.aspx">Hướng dẫn chọn size</a>
                                                        <div>
                                                            <div class="form-group mb-3 mt-4" style="display: flex; column-gap: 12px">
                                                                <div>
                                                                    Số Lượng:
                                                                <asp:TextBox ID="TextBox3" runat="server" Width="50px" type="number" Text="1" data-max="<%=listSanPham[j].SLTonKho %>" oninput="validateQuantity(this)" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                                </div>
                                                                <div>
                                                                    Số Lượng còn lại:
                                                                <%=listSanPham[j].SLTonKho %>
                                                                </div>
                                                            </div>

                                                            <!-- Thêm collapse -->
                                                            <div class="collapse" id="collapseExample">
                                                                <div class="alert alert-danger" role="alert">
                                                                    Vui lòng nhập số lượng hợp lý!
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div>
                                                        <p>Màu Sắc: <%=listSanPham[j].MauSac%></p>
                                                        <p>Kiểu Dáng: <%=listSanPham[j].KieuDang%></p>
                                                        <p>Khuyến Mãi: Đang giảm giá <%=listSanPham[j].KhuyenMai%> VNĐ</p>
                                                        <p>Lượt em: <%=listSanPham[j].LuotXem%></p>
                                                        <p>Đánh Giá: <%=listSanPham[j].DanhGia%></p>
                                                        <%if (listSanPham[j].Hot != null) {%>
                                                        <p>Độ Hot: <%=listSanPham[j].Hot%></p>
                                                        <% } %>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <a href='<%="CTSP.aspx?SanPhamID=" + listSanPham[j].SanPhamID%>'>
                                            <button type="button" class="btn btn-secondary" style="padding: 8px 24px; font-size: 1.8rem; font-weight: 500" data-bs-dismiss="modal">Chi Tiết</button>
                                        </a>
                                        <button type="button" class="btn btn-warning" style="padding: 8px; font-size: 1.8rem; font-weight: 500">Thêm vào giỏ hàng</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="info">
                        <h3 class="product-title">
                            <%=listSanPham[j].TenSanPham%>
                        </h3>
                        <div class="price">
                            <div class="row_flex">
                                <div class="price-amount">
                                    <%= string.Format("{0:N0}", listSanPham[j].Gia) %> VNĐ
                                </div>
                                <div class="old-amount">
                                    <%= string.Format("{0:N0}", listSanPham[j].GiaGoc) %> VNĐ
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                        <% } %>
                    </div>
                </div>
                <% } %>
            </div>
            <!-- Controls -->
            <button class="carousel-control-prev" type="button" data-bs-target="#myCarousel" data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#myCarousel" data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </div>
</div>

<div style="border-bottom: 2px solid #ebebeb; padding: 15px 0; margin-bottom: 30px"></div>
        <script type="text/javascript">
            function validateQuantity(input) {
                const max = parseInt(input.getAttribute('data-max'), 10);
                const value = parseInt(input.value, 10);

                if (isNaN(value) || value < 1) {
                    input.value = 1;
                } else if (value > max) {
                    // Nếu số lượng nhập vào lớn hơn số lượng tồn kho, hiển thị collapse
                    $('#collapseExample').collapse('show');
                    input.value = max;
                } else {
                    $('#collapseExample').collapse('hide');
                }
            }

            function isNumberKey(evt) {
                var charCode = (evt.which) ? evt.which : evt.keyCode;
                if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                    return false;
                }
                return true;
            }

            $(document).ready(function () {
                // Activate Carousel
                $('#myCarousel').carousel();

                // Go to the next slide when the next button is clicked
                $('.carousel-control-next').click(function () {
                    $('#myCarousel').carousel('next');
                });

                // Go to the previous slide when the previous button is clicked
                $('.carousel-control-prev').click(function () {
                    $('#myCarousel').carousel('prev');
                });
            });

            $(document).ready(function () {
                // Activate Carousel
                $('#myCarousel1').carousel();

                // Go to the next slide when the next button is clicked
                $('.carousel-control-next').click(function () {
                    $('#myCarousel1').carousel('next');
                });

                // Go to the previous slide when the previous button is clicked
                $('.carousel-control-prev').click(function () {
                    $('#myCarousel1').carousel('prev');
                });
            });

            $(document).ready(function () {
                // Activate Carousel
                $('#myCarousel2').carousel();

                // Go to the next slide when the next button is clicked
                $('.carousel-control-next').click(function () {
                    $('#myCarousel2').carousel('next');
                });

                // Go to the previous slide when the previous button is clicked
                $('.carousel-control-prev').click(function () {
                    $('#myCarousel2').carousel('prev');
                });
            });
    </script>

</body>
</html>