<%@ Control Language="C#" AutoEventWireup="true" CodeFile="SpXuHuong.ascx.cs" Inherits="UserUI_SpXuHuong" %>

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
    <linky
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
    
    <asp:HiddenField runat="server" ID="hidSanPhamID1" />
    <!-- Product -->
<div class="tab-content">
    <div class="main-content">
        <div id="myCarousel" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">
                <% for (int i = 0; i < listQAXuHuong.Count; i += 4)
                   { %>
                <div class="carousel-item <% if (i == 0) { %>active<% } %>">
                    <div class="list-product">
                        <% for (int j = i; j < i + 4 && j < listQAXuHuong.Count; j++)
                           { %>
                        
                            <!-- Nội dung sản phẩm -->
                            <div class="product-item" style="width: 99%; object-fit: cover; max-width: auto">
                    <div class="tag-product-item">
                        <div class="row_flex">
                            <div class="evalute">
                                <span><%=listQAXuHuong[j].DanhGia%></span>
                                <i class="ti-star"></i>
                                <span>(<%=listQAXuHuong[j].LuotXem%>)</span>
                            </div>
                            <div class="tag-container text-center">
                                <div class="reduction-rate">
                                    <%=listQAXuHuong[j].PTGiam%> %
                                </div>
                                <% if (!string.IsNullOrEmpty(listQAXuHuong[j].Hot))
                                   { %>
                                <div class="hot"><%=listQAXuHuong[j].Hot%> </div>
                                <% } %>
                            </div>
                        </div>
                    </div>

                    <div>
                        <!-- Button to trigger modal -->
                        <img src='<%="/assets/img/" + listQAXuHuong[j].HinhAnh%>' class="feature" alt="" onclick="openModal1('<%=listQAXuHuong[j].SanPhamID%>')" data-toggle="modal" data-target="#myModal<%=j%>">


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
                                                <img src='<%="./assets/img/" + listQAXuHuong[j].HinhAnh%>' class="feature" style="height: auto" alt="">
                                            </div>
                                            <div class="col" style="border-left: 1px solid black; margin-left: 1px">
                                                <div class="row mt-4">
                                                    <h2 style="font-size: 2.2rem; font-weight: 600"><%=listQAXuHuong[j].TenSanPham%> - <%=listQAXuHuong[j].SanPhamID%></h2>
                                                    <div class="price">
                                                        <div class="row_flex" style="align-items: center; justify-content: center; column-gap: 20px">
                                                            <div class="price-amount">
                                                                <%= string.Format("{0:N0}", listQAXuHuong[j].Gia) %> VNĐ
                                                            </div>
                                                            <% if (listQAXuHuong[j].GiaGoc != "")
                                                               { %>
                                                            <div class="old-amount" style="font-size: 1.8rem">
                                                                <%= string.Format("{0:N0}", listQAXuHuong[j].GiaGoc) %> VNĐ
                                                            </div>
                                                            <% } %>
                                                        </div>
                                                    </div>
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
                                                                    Số Lượng còn lại:
                                                                    <%=listQAXuHuong[j].SLTonKho%>
                                                                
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
                                                        <p>Màu Sắc: <%=listQAXuHuong[j].MauSac%></p>
                                                        <p>Kiểu Dáng: <%=listQAXuHuong[j].KieuDang%></p>
                                                        <p>Khuyến Mãi: Đang giảm giá <%=listQAXuHuong[j].KhuyenMai%> VNĐ</p>
                                                        <p>Lượt Xem: <%=listQAXuHuong[j].LuotXem%></p>
                                                        <p>Đánh Giá: <%=listQAXuHuong[j].DanhGia%></p>
                                                        <%if (listQAXuHuong[j].Hot != null) {%>
                                                        <p>Độ Hot: <%=listQAXuHuong[j].Hot%></p>
                                                        <% } %>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <a href='<%="CTSP.aspx?SanPhamID=" + listQAXuHuong[j].SanPhamID%>'>
                                            <button type="button" class="btn btn-secondary" style="padding: 8px 24px; font-size: 1.8rem; font-weight: 500" data-bs-dismiss="modal">Chi Tiết</button>
                                        </a>
                                   
                                          <asp:Button CssClass="btn btn-warning" Style="margin-left: 30px; padding: 8px 16px; font-size: 2rem; border-radius: 15px" runat="server" ID="btnGioHang" Text="Thêm vào giỏ hàng" OnClick="btnGioHang_Click"></asp:Button>
                                        </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="info">
                        <h3 class="product-title">
                            <%=listQAXuHuong[j].TenSanPham%> - <%=listQAXuHuong[j].SanPhamID%>
                        </h3>
                        <div class="price">
                            <div class="row_flex">
                                <div class="price-amount">
                                    <%= string.Format("{0:N0}", listQAXuHuong[j].Gia) %> VNĐ
                                </div>
                                <div class="old-amount">
                                    <%= string.Format("{0:N0}", listQAXuHuong[j].GiaGoc) %> VNĐ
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

    <!-- Banner -->
    <div class="banner_2">
        <img
            src="./assets/img/banner_2.jpg"
            alt="banner_2"
            class="banner" />
    </div>

    <!-- Product 2 -->
<div class="tab-content">
    <div class="main-content">
        <div id="myCarousel1" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">
                <% for (int i = 0; i < listQAXuHuong1.Count; i += 4)
                   { %>
                <div class="carousel-item <% if (i == 0) { %>active<% } %>">
                    <div class="list-product">
                        <% for (int j = i; j < i + 4 && j < listQAXuHuong1.Count; j++)
                           { %>
                        
                            <!-- Nội dung sản phẩm -->
                            <div class="product-item" style="width: 99%; object-fit: cover; max-width: auto">
                    <div class="tag-product-item">
                        <div class="row_flex">
                            <div class="evalute">
                                <span><%=listQAXuHuong1[j].DanhGia%></span>
                                <i class="ti-star"></i>
                                <span>(<%=listQAXuHuong1[j].LuotXem%>)</span>
                            </div>
                            <div class="tag-container text-center">
                                <div class="reduction-rate">
                                    <%=listQAXuHuong1[j].PTGiam%> %
                                </div>
                                <% if (!string.IsNullOrEmpty(listQAXuHuong1[j].Hot))
                                   { %>
                                <div class="hot"><%=listQAXuHuong1[j].Hot%> </div>
                                <% } %>
                            </div>
                        </div>
                    </div>

                    <div>
                        <!-- Button to trigger modal -->
                        <img src='<%="./assets/img/" + listQAXuHuong1[j].HinhAnh%>' class="feature" alt="" onclick="openModal1('<%=listQAXuHuong1[j].SanPhamID%>')" data-toggle="modal" data-target="#myModal11<%=j%>">
                               
                        <!-- The Modal -->
                        <div class="modal fade" id="myModal11<%=j%>" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h1 class="modal-title" style="font-size: 2.5rem; font-weight: 700" id="exampleModalLabel11<%=j %>">Thông tin sản phẩm</h1>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>

                                    </div>

                                    <div class="modal-body">
                                        <div class="row">
                                            <div class="col">
                                                <img src='<%="./assets/img/" + listQAXuHuong1[j].HinhAnh%>' class="feature" style="height: auto" alt="">
                                            </div>
                                            <div class="col" style="border-left: 1px solid black; margin-left: 1px">
                                                <div class="row mt-4">
                                                    <h2 style="font-size: 2.2rem; font-weight: 600"><%=listQAXuHuong1[j].TenSanPham%> - <%=listQAXuHuong1[j].SanPhamID%></h2>
                                                    <div class="price">
                                                        <div class="row_flex" style="align-items: center; justify-content: center; column-gap: 20px">
                                                            <div class="price-amount">
                                                                <%= string.Format("{0:N0}", listQAXuHuong1[j].Gia) %> VNĐ
                                                            </div>
                                                            <% if (listQAXuHuong1[j].GiaGoc != "")
                                                               { %>
                                                            <div class="old-amount" style="font-size: 1.8rem">
                                                                <%= string.Format("{0:N0}", listQAXuHuong1[j].GiaGoc) %> VNĐ
                                                            </div>
                                                            <% } %>
                                                        </div>
                                                    </div>
                                                    <div>
                                                        <label for="size">Chọn Size:</label>
                                                        <asp:DropDownList ID="DropDownList1" runat="server">
                                                            <asp:ListItem Text="S" Value="S"></asp:ListItem>
                                                            <asp:ListItem Text="M" Value="M"></asp:ListItem>
                                                            <asp:ListItem Text="L" Value="L"></asp:ListItem>
                                                            <asp:ListItem Text="XL" Value="XL"></asp:ListItem>
                                                        </asp:DropDownList>
                                                        <a style="margin-left: 8px; color: #999; font-style: italic" href="Size.aspx">Hướng dẫn chọn size</a>
                                                        <div>
                                                            <div class="form-group mb-3 mt-4" style="display: flex; column-gap: 12px">
                                                                <div>
                                                                    Số Lượng còn lại:
                                                                <%=listQAXuHuong1[j].SLTonKho %>
                                                                </div>
                                                            </div>

                                                            <!-- Thêm collapse -->
                                                            <div class="collapse" id="collapseExample1">
                                                                <div class="alert alert-danger" role="alert">
                                                                    Vui lòng nhập số lượng hợp lý!
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div>
                                                        <p>Màu Sắc: <%=listQAXuHuong1[j].MauSac%></p>
                                                        <p>Kiểu Dáng: <%=listQAXuHuong1[j].KieuDang%></p>
                                                        <p>Khuyến Mãi: Đang giảm giá <%=listQAXuHuong1[j].KhuyenMai%> VNĐ</p>
                                                        <p>Lượt Xem: <%=listQAXuHuong1[j].LuotXem%></p>
                                                        <p>Đánh Giá: <%=listQAXuHuong1[j].DanhGia%></p>
                                                        <%if (listQAXuHuong1[j].Hot != null) {%>
                                                        <p>Độ Hot: <%=listQAXuHuong1[j].Hot%></p>
                                                        <% } %>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <a href='<%="CTSP.aspx?SanPhamID=" + listQAXuHuong1[j].SanPhamID%>'>
                                            <button type="button" class="btn btn-secondary" style="padding: 8px 24px; font-size: 1.8rem; font-weight: 500" data-bs-dismiss="modal">Chi Tiết</button>
                                        </a>
                                        <asp:Button CssClass="btn btn-warning" Style="margin-left: 30px; padding: 8px 16px; font-size: 2rem; border-radius: 15px" runat="server" ID="BtnGioHang1" Text="Thêm vào giỏ hàng" OnClick="btnGioHang1_Click"></asp:Button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="info">
                        <h3 class="product-title">
                            <%=listQAXuHuong1[j].TenSanPham%> - <%=listQAXuHuong1[j].SanPhamID%>
                        </h3>
                        <div class="price">
                            <div class="row_flex">
                                <div class="price-amount">
                                    <%= string.Format("{0:N0}", listQAXuHuong1[j].Gia) %> VNĐ
                                </div>
                                <div class="old-amount">
                                    <%= string.Format("{0:N0}", listQAXuHuong1[j].GiaGoc) %> VNĐ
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
            <button class="carousel-control-prev" type="button" data-bs-target="#myCarousel1" data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#myCarousel1" data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </div>
</div>
    <div style="border-bottom: 2px solid #ebebeb; margin-bottom: 30px"></div>
    <!-- Product_3 -->
   <div class="tab-content">
    <div class="main-content">
        <div id="myCarousel2" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">
                <% for (int i = 0; i < listQAXuHuong2.Count; i += 4)
                   { %>
                <div class="carousel-item <% if (i == 0) { %>active<% } %>">
                    <div class="list-product">
                        <% for (int j = i; j < i + 4 && j < listQAXuHuong2.Count; j++)
                           { %>
                        
                            <!-- Nội dung sản phẩm -->
                            <div class="product-item" style="width: 99%; object-fit: cover; max-width: auto">
                    <div class="tag-product-item">
                        <div class="row_flex">
                            <div class="evalute">
                                <span><%=listQAXuHuong2[j].DanhGia%></span>
                                <i class="ti-star"></i>
                                <span>(<%=listQAXuHuong2[j].LuotXem%>)</span>
                            </div>
                            <div class="tag-container text-center">
                                <div class="reduction-rate">
                                    <%=listQAXuHuong2[j].PTGiam%> %
                                </div>
                                <% if (!string.IsNullOrEmpty(listQAXuHuong2[j].Hot))
                                   { %>
                                <div class="hot"><%=listQAXuHuong2[j].Hot%> </div>
                                <% } %>
                            </div>
                        </div>
                    </div>

                    <div>
                        <!-- Button to trigger modal -->
                        <img src='<%="./assets/img/" + listQAXuHuong2[j].HinhAnh%>' class="feature" alt="" onclick="openModal1('<%=listQAXuHuong2[j].SanPhamID%>')" data-toggle="modal" data-target="#myModal22<%=j%>">

                        <!-- The Modal -->
                        <div class="modal fade" id="myModal22<%=j%>" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h1 class="modal-title" style="font-size: 2.5rem; font-weight: 700" id="exampleModalLabel22<%=j %>">Thông tin sản phẩm</h1>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>

                                    </div>

                                    <div class="modal-body">
                                        <div class="row">
                                            <div class="col">
                                                <img src='<%="./assets/img/" + listQAXuHuong2[j].HinhAnh%>' class="feature" style="height: auto" alt="">
                                            </div>
                                            <div class="col" style="border-left: 1px solid black; margin-left: 1px">
                                                <div class="row mt-4">
                                                    <h2 style="font-size: 2.2rem; font-weight: 600"><%=listQAXuHuong2[j].TenSanPham%> - <%=listQAXuHuong2[j].SanPhamID%></h2>
                                                    <div class="price">
                                                        <div class="row_flex" style="align-items: center; justify-content: center; column-gap: 20px">
                                                            <div class="price-amount">
                                                                <%= string.Format("{0:N0}", listQAXuHuong2[j].Gia) %> VNĐ
                                                            </div>
                                                            <% if (listQAXuHuong2[j].GiaGoc != "")
                                                               { %>
                                                            <div class="old-amount" style="font-size: 1.8rem">
                                                                <%= string.Format("{0:N0}", listQAXuHuong2[j].GiaGoc) %> VNĐ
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
                                                                    Số Lượng còn lại:
                                                                <%=listQAXuHuong2[j].SLTonKho %>
                                                                </div>
                                                            </div>

                                                            <!-- Thêm collapse -->
                                                            <div class="collapse" id="collapseExample2">
                                                                <div class="alert alert-danger" role="alert">
                                                                    Vui lòng nhập số lượng hợp lý!
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div>
                                                        <p>Màu Sắc: <%=listQAXuHuong2[j].MauSac%></p>
                                                        <p>Kiểu Dáng: <%=listQAXuHuong2[j].KieuDang%></p>
                                                        <p>Khuyến Mãi: Đang giảm giá <%=listQAXuHuong2[j].KhuyenMai%> VNĐ</p>
                                                        <p>Lượt Xem: <%=listQAXuHuong2[j].LuotXem%></p>
                                                        <p>Đánh Giá: <%=listQAXuHuong2[j].DanhGia%></p>
                                                        <%if (listQAXuHuong2[j].Hot != null) {%>
                                                        <p>Độ Hot: <%=listQAXuHuong2[j].Hot%></p>
                                                        <% } %>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <a href='<%="CTSP.aspx?SanPhamID=" + listQAXuHuong2[j].SanPhamID%>'>
                                            <button type="button" class="btn btn-secondary" style="padding: 8px 24px; font-size: 1.8rem; font-weight: 500" data-bs-dismiss="modal">Chi Tiết</button>
                                        </a>

                                         <asp:Button CssClass="btn btn-warning" Style="margin-left: 30px; padding: 8px 16px; font-size: 2rem; border-radius: 15px" runat="server" ID="BtnGioHang2" Text="Thêm vào giỏ hàng" OnClick="btnGioHang2_Click"></asp:Button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="info">
                        <h3 class="product-title">
                            <%=listQAXuHuong2[j].TenSanPham%> - <%=listQAXuHuong2[j].SanPhamID%>
                        </h3>
                        <div class="price">
                            <div class="row_flex">
                                <div class="price-amount">
                                    <%= string.Format("{0:N0}", listQAXuHuong2[j].Gia) %> VNĐ
                                </div>
                                <div class="old-amount">
                                    <%= string.Format("{0:N0}", listQAXuHuong2[j].GiaGoc) %> VNĐ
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
            <button class="carousel-control-prev" type="button" data-bs-target="#myCarousel2" data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#myCarousel2" data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </div>
</div>
    <div style="border-bottom: 2px solid #ebebeb; margin-bottom: 30px"></div>

    <!-- Banner -->
    <div class="banner_3">
        <img
            src="./assets/img/banner_3.png"
            alt="banner3"
            class="banner" />
    </div>
    <!-- Section -->
    <div class="section">
        <div class="container-section">
            <div class="title">
                LUÔN CẬP NHẬT XU HƯỚNG
            <br />
                THỜI TRANG
                   
            </div>
            <p class="desc">
                Tổng hợp các xu hướng, tin tức và phong cách thời trang
                        hiện đại. Kinh nghiệm, lời khuyên hữu ích về cách phối
                        đồ, mẹo vặt và kiến thức về thời trang.
                   
            </p>
            <a href="KhuyenMai.aspx">Tin tức thời trang <i class="ti-arrow-top-right"></i></a>
        </div>
    </div>
    <!-- Banner -->
    <div class="banner_4">
        <img
            src="./assets/img/banner_4.jpg"
            alt="banner3"
            class="banner" />
    </div>
    <footer>
        <div class="footer">
            <div class="row_flex">
                <div class="column">
                    <div class="logo-team">
                        <a href="#">
                            <img
                                src="./assets/img/logo_team.png"
                                alt="logo-team"
                                class="logo" />
                        </a>
                    </div>
                    <ul class="menu-footer">
                        <li>
                            <a href="VeCLM.aspx">Về C-L-M</a>
                        </li>
                        <li>
                            <a href="LienHe.aspx">Liên hệ</a>
                        </li>
                        <li>
                            <a href="blogg.aspx">Blog</a>
                        </li>
                        <li>
                            <a
                                href="mailto:clmfashion3@gmail.com?cc=caomay2908@gmail.com,voduyman2k3@gmail.com,luanthanh722003@gmail.com&subject=Request Support&body=Please describe your problem">Email: clmfashion3@gmail.com</a>
                        </li>
                        <li>
                            <a href="tel:0787910184">Hotline: 0787910184</a>
                        </li>
                    </ul>
                </div>
                <div class="column">
                    <h3 class="title">TƯ VẤN & CHÍNH SÁCH</h3>
                    <ul class="menu-footer">
                        <li>
                            <a href="HDRowPut.aspx">Hướng dẫn đặt hàng</a>
                        </li>
                        <li>
                            <a href="Size.aspx">Hướng dẫn chọn size</a>
                        </li>
                        <li>
                            <a href="CSDoiTra.aspx">Chính sách đổi trả</a>
                        </li>
                        <li>
                            <a href="TTGiaoHang.aspx">Thanh toán - Giao hàng</a>
                        </li>
                        <li>
                            <a href="BMThongTin.aspx">Bảo mật thông tin</a>
                        </li>
                    </ul>
                </div>
                <div class="column">
                    <h2 class="title">C-L-M luôn lắng nghe quý khách</h2>
                    <p class="desc">
                        Chúng tôi luôn trân trọng và mong đợi nhận được mọi
                            ý kiến đóng góp từ khách hàng.
                       
                    </p>
                    <a href="LienHe.aspx" class="btn-footer">Đóng góp ý kiến</a>
                    <p class="contact">ĐỊA CHỈ LIÊN HỆ</p>
                    <p class="contact-desc">
                        Số 354D ấp Mỹ Lộc, xã Mỹ Khánh, huyện Phong Điền,
                            TP. Cần Thơ
                       
                    </p>
                </div>
                <div class="column">
                    <h2 class="title">Tập đoàn 3 thành viên C-L-M</h2>
                    <ul>
                        <li>Mã số Thuế: 0109922901</li>
                        <li>Ngày thành lập: 09/09/2023</li>
                        <li>Lĩnh Vực: Chuyên thiết kế những thời trang mang
                                tính thời đại phù hợp với khách hàng theo phong
                                cách sang trọng quý phái.
                        </li>
                    </ul>
                    <p class="desc">
                        Cảm ơn quý khách đã tin tưởng chọn lựa cửa hàng của
                            chúng tôi
                       
                    </p>
                    <div class="icon-contact">
                        <a href="https://www.facebook.com/nhoncao.2908/"><i class="ti-facebook icon_contact"></i></a>
                        <a
                            href="https://www.tiktok.com/@_n.luzan02_?_t=8fbu6YcMhh2&_r=1"><i class="fab fa-tiktok icon_contact"></i></a>
                        <a href="https://www.youtube.com/@VoDuyMan--"><i class="ti-youtube icon_contact"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </footer>

    <script type="text/javascript">
      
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



    function openModal1(sanPhamID) {
        document.getElementById('<%= hidSanPhamID1.ClientID %>').value = sanPhamID;
    }
    </script>

</body>
</html>
