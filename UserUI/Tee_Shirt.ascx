<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Tee_Shirt.ascx.cs" Inherits="UserUI_Tee_Shirt" %>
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


    <!-- fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
        href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700;800;900&display=swap"
        rel="stylesheet" />

   
    <meta name="theme-color" content="#ffffff" />

    <!-- Link to Bootstrap JS -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>

    <style>
        .main-contact {
            margin: 20px 400px 0;
        }

        .contact__btn {
            margin: 16px 0;
            max-width: 20%;
            padding: 12px 20px;
            text-align: center;
            background-image: linear-gradient( 135deg, #8bc6ec 0%, #9599e2 100% );
            border-radius: 18px;
            text-decoration: none;
        }
        
.carousel-control-prev,
.carousel-control-next {
    position:absolute !important;
    border-radius: 50% !important; /* Bo tròn nút */
   
}    

.carousel-control-prev {
    top: 50% !important;
    transform: translateY(-50%) !important;
    left: -150px !important;
}

.carousel-control-next {
    top: 50% !important;
    transform: translateY(-50%) !important;
    right: -150px!important;
}

.carousel-control-prev-icon,
.carousel-control-next-icon {
    width: 44px !important;
    height: 44px !important;
}

.carousel-control-prev-icon,
.carousel-control-next-icon {
    background-color: black !important; /* Màu biểu tượng */
    border-radius: 50% !important; /* Bo tròn biểu tượng */
    color: black !important;
}
.tab-content{
    margin: 50px 0 !important;
}
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav style="background-color: #000">
        <div class="nav">
            <ul>
                <li>
                    <a href="TrangChu.aspx">TRANG CHỦ</a>
                </li>
                <li class="tag-father">
                    <a href="QuanNam.aspx">QUẦN NAM</a>

                </li>
                <li class="tag-father">
                    <a class="nav-active" href="AoNam.aspx">ÁO NAM</a>

                </li>
                <li>
                    <a href="VeCLM.aspx">VỀ C-L-M</a>
                </li>
                <li>
                    <a href="KhuyenMai.aspx">KHUYẾN MÃI</a>
                </li>
                <li>
                    <a href="LienHe.aspx">LIÊN HỆ</a>
                </li>
            </ul>
        </div>
    </nav>

      <div style="padding: 16px 0"></div>
    <!-- Product -->
<div class="tab-content">
    <div class="main-content">
        <div id="myCarousel" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">
                <% for (int i = 0; i < listAoNam.Count; i += 4)
                   { %>
                <div class="carousel-item <% if (i == 0) { %>active<% } %>">
                    <div class="list-product">
                        <% for (int j = i; j < i + 4 && j < listAoNam.Count; j++)
                           { %>
                        
                            <!-- Nội dung sản phẩm -->
                            <div class="product-item" style="width: 99%; object-fit: cover; max-width: auto">
                    <div class="tag-product-item">
                        <div class="row_flex">
                            <div class="evalute">
                                <span><%=listAoNam[j].DanhGia%></span>
                                <i class="ti-star"></i>
                                <span>(<%=listAoNam[j].LuotXem%>)</span>
                            </div>
                            <div class="tag-container text-center">
                                <div class="reduction-rate">
                                    <%=listAoNam[j].PTGiam%> %
                                </div>
                                <% if (!string.IsNullOrEmpty(listAoNam[j].Hot))
                                   { %>
                                <div class="hot"><%=listAoNam[j].Hot%> </div>
                                <% } %>
                            </div>
                        </div>
                    </div>

                    <div>
                        <!-- Button to trigger modal -->
                        <img src='<%="./assets/img/" + listAoNam[j].HinhAnh%>' class="feature" onclick="openModal('<%=listAoNam[j].SanPhamID%>')" alt="" data-toggle="modal" data-target="#myModal<%=j%>">
                        <asp:HiddenField runat="server" ID="hidSanPhamID" />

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
                                                <img src='<%="./assets/img/" + listAoNam[j].HinhAnh%>' class="feature" style="height: auto" alt="">
                                            </div>
                                            <div class="col" style="border-left: 1px solid black; margin-left: 1px">
                                                <div class="row mt-4">
                                                    <h2 style="font-size: 2.2rem; font-weight: 600"><%=listAoNam[j].TenSanPham%> - <%=listAoNam[j].SanPhamID%></h2>
                                                    <div class="price">
                                                        <div class="row_flex" style="align-items: center; justify-content: center; column-gap: 20px">
                                                            <div class="price-amount">
                                                                <%= string.Format("{0:N0}", listAoNam[j].Gia) %> VNĐ
                                                            </div>
                                                            <% if (listAoNam[j].GiaGoc != "")
                                                               { %>
                                                            <div class="old-amount" style="font-size: 1.8rem">
                                                                <%= string.Format("{0:N0}", listAoNam[j].GiaGoc) %> VNĐ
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
                                                                <%=listAoNam[j].SLTonKho %>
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
                                                        <p>Màu Sắc: <%=listAoNam[j].MauSac%></p>
                                                        <p>Kiểu Dáng: <%=listAoNam[j].KieuDang%></p>
                                                        <p>Khuyến Mãi: Đang giảm giá <%=listAoNam[j].KhuyenMai%> VNĐ</p>
                                                        <p>Lượt em: <%=listAoNam[j].LuotXem%></p>
                                                        <p>Đánh Giá: <%=listAoNam[j].DanhGia%></p>
                                                        <%if (listAoNam[j].Hot != null)
                                                          {%>
                                                        <p>Độ Hot: <%=listAoNam[j].Hot%></p>
                                                        <% } %>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <a href='<%="CTSP.aspx?SanPhamID=" + listAoNam[j].SanPhamID%>'>
                                            <button type="button" class="btn btn-secondary" style="padding: 8px 24px; font-size: 1.8rem; font-weight: 500" data-bs-dismiss="modal">Chi Tiết</button>
                                        </a>
                                        <asp:Button CssClass="btn btn-warning" Style="margin-left: 30px; padding: 8px 16px; font-size: 2rem; border-radius: 15px" runat="server" ID="BtnGioHang" Text="Thêm vào giỏ hàng" OnClick="btnGioHang_Click"></asp:Button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="info">
                        <h3 class="product-title">
                            <%=listAoNam[j].TenSanPham%> - <%=listAoNam[j].SanPhamID%>
                        </h3>
                        <div class="price">
                            <div class="row_flex">
                                <div class="price-amount">
                                    <%= string.Format("{0:N0}", listAoNam[j].Gia) %> VNĐ
                                </div>
                                <div class="old-amount">
                                    <%= string.Format("{0:N0}", listAoNam[j].GiaGoc) %> VNĐ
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

        <div style="border-bottom: 2px solid #ebebeb; margin: 30px 0"></div>
   <!-- Product 2-->
<div class="tab-content">
    <div class="main-content">
        <div id="myCarousel1" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">
                <% for (int i = 0; i < listAoNam1.Count; i += 4)
                   { %>
                <div class="carousel-item <% if (i == 0) { %>active<% } %>">
                    <div class="list-product">
                        <% for (int j = i; j < i + 4 && j < listAoNam1.Count; j++)
                           { %>
                        
                            <!-- Nội dung sản phẩm -->
                            <div class="product-item" style="width: 99%; object-fit: cover; max-width: auto">
                    <div class="tag-product-item">
                        <div class="row_flex">
                            <div class="evalute">
                                <span><%=listAoNam1[j].DanhGia%></span>
                                <i class="ti-star"></i>
                                <span>(<%=listAoNam1[j].LuotXem%>)</span>
                            </div>
                            <div class="tag-container text-center">
                                <div class="reduction-rate">
                                    <%=listAoNam1[j].PTGiam%> %
                                </div>
                                <% if (!string.IsNullOrEmpty(listAoNam1[j].Hot))
                                   { %>
                                <div class="hot"><%=listAoNam1[j].Hot%> </div>
                                <% } %>
                            </div>
                        </div>
                    </div>

                    <div>
                        <!-- Button to trigger modal -->
                        <img src='<%="./assets/img/" + listAoNam1[j].HinhAnh%>' class="feature" alt="" onclick="openModal('<%=listAoNam1[j].SanPhamID%>')" data-toggle="modal" data-target="#myModal11<%=j%>">
                        <asp:HiddenField runat="server" ID="hidSanPhamID1" />

                        <!-- The Modal -->
                        <div class="modal fade" id="myModal11<%=j%>" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h1 class="modal-title" style="font-size: 2.5rem; font-weight: 700" id="exampleModalLabel">Thông tin sản phẩm</h1>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>

                                    </div>

                                    <div class="modal-body">
                                        <div class="row">
                                            <div class="col">
                                                <img src='<%="./assets/img/" + listAoNam1[j].HinhAnh%>' class="feature" style="height: auto" alt="">
                                            </div>
                                            <div class="col" style="border-left: 1px solid black; margin-left: 1px">
                                                <div class="row mt-4">
                                                    <h2 style="font-size: 2.2rem; font-weight: 600"><%=listAoNam1[j].TenSanPham%> - <%=listAoNam1[j].SanPhamID%></h2>
                                                    <div class="price">
                                                        <div class="row_flex" style="align-items: center; justify-content: center; column-gap: 20px">
                                                            <div class="price-amount">
                                                                <%= string.Format("{0:N0}", listAoNam1[j].Gia) %> VNĐ
                                                            </div>
                                                            <% if (listAoNam1[j].GiaGoc != "")
                                                               { %>
                                                            <div class="old-amount" style="font-size: 1.8rem">
                                                                <%= string.Format("{0:N0}", listAoNam1[j].GiaGoc) %> VNĐ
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
                                                                <%=listAoNam1[j].SLTonKho %>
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
                                                        <p>Màu Sắc: <%=listAoNam1[j].MauSac%></p>
                                                        <p>Kiểu Dáng: <%=listAoNam1[j].KieuDang%></p>
                                                        <p>Khuyến Mãi: Đang giảm giá <%=listAoNam1[j].KhuyenMai%> VNĐ</p>
                                                        <p>Lượt em: <%=listAoNam1[j].LuotXem%></p>
                                                        <p>Đánh Giá: <%=listAoNam1[j].DanhGia%></p>
                                                        <%if (listAoNam1[j].Hot != null)
                                                          {%>
                                                        <p>Độ Hot: <%=listAoNam1[j].Hot%></p>
                                                        <% } %>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <a href='<%="CTSP.aspx?SanPhamID=" + listAoNam1[j].SanPhamID%>'>
                                            <button type="button" class="btn btn-secondary" style="padding: 8px 24px; font-size: 1.8rem; font-weight: 500" data-bs-dismiss="modal">Chi Tiết</button>
                                        </a>
                                        <asp:Button CssClass="btn btn-warning" Style="margin-left: 30px; padding: 8px 16px; font-size: 2rem; border-radius: 15px" runat="server" ID="btnGioHang1" Text="Thêm vào giỏ hàng" OnClick="btnGioHang1_Click"></asp:Button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="info">
                        <h3 class="product-title">
                            <%=listAoNam1[j].TenSanPham%> - <%=listAoNam1[j].SanPhamID%>
                        </h3>
                        <div class="price">
                            <div class="row_flex">
                                <div class="price-amount">
                                    <%= string.Format("{0:N0}", listAoNam1[j].Gia) %> VNĐ
                                </div>
                                <div class="old-amount">
                                    <%= string.Format("{0:N0}", listAoNam1[j].GiaGoc) %> VNĐ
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
            <button class="carousel-control-prev" type="button" data-bs-target="#myCarousel1" data-bs-slide="prev1">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#myCarousel1" data-bs-slide="next1">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </div>
</div>

    <div style="border-bottom: 2px solid #ebebeb; margin: 30px 0"></div>
     <h2 style ="text-align:center; font-size: 4rem; font-weight:550; margin-bottom: 20px">Sản Phẩm Nổi Bật</h2>
    <!-- Product 3-->
<div class="tab-content">
    <div class="main-content">
        <div id="myCarousel2" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">
                <% for (int i = 0; i < listAoNam2.Count; i += 4)
                   { %>
                <div class="carousel-item <% if (i == 0) { %>active<% } %>">
                    <div class="list-product">
                        <% for (int j = i; j < i + 4 && j < listAoNam2.Count; j++)
                           { %>
                        
                            <!-- Nội dung sản phẩm -->
                            <div class="product-item" style="width: 99%; object-fit: cover; max-width: auto">
                    <div class="tag-product-item">
                        <div class="row_flex">
                            <div class="evalute">
                                <span><%=listAoNam2[j].DanhGia%></span>
                                <i class="ti-star"></i>
                                <span>(<%=listAoNam2[j].LuotXem%>)</span>
                            </div>
                            <div class="tag-container text-center">
                                <div class="reduction-rate">
                                    <%=listAoNam2[j].PTGiam%> %
                                </div>
                                <% if (!string.IsNullOrEmpty(listAoNam2[j].Hot))
                                   { %>
                                <div class="hot"><%=listAoNam2[j].Hot%> </div>
                                <% } %>
                            </div>
                        </div>
                    </div>

                    <div>
                        <!-- Button to trigger modal -->
                        <img src='<%="./assets/img/" + listAoNam2[j].HinhAnh%>' class="feature" alt="" onclick="openModal('<%=listAoNam2[j].SanPhamID%>')" data-toggle="modal" data-target="#myModal22<%=j%>">
                            <asp:HiddenField runat="server" ID="hidSanPhamID2" />

                        <!-- The Modal -->
                        <div class="modal fade" id="myModal22<%=j%>" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h1 class="modal-title" style="font-size: 2.5rem; font-weight: 700" id="exampleModalLabel">Thông tin sản phẩm</h1>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>

                                    </div>

                                    <div class="modal-body">
                                        <div class="row">
                                            <div class="col">
                                                <img src='<%="./assets/img/" + listAoNam2[j].HinhAnh%>' class="feature" style="height: auto" alt="">
                                            </div>
                                            <div class="col" style="border-left: 1px solid black; margin-left: 1px">
                                                <div class="row mt-4">
                                                    <h2 style="font-size: 2.2rem; font-weight: 600"><%=listAoNam2[j].TenSanPham%> - <%=listAoNam2[j].SanPhamID%></h2>
                                                    <div class="price">
                                                        <div class="row_flex" style="align-items: center; justify-content: center; column-gap: 20px">
                                                            <div class="price-amount">
                                                                <%= string.Format("{0:N0}", listAoNam2[j].Gia) %> VNĐ
                                                            </div>
                                                            <% if (listAoNam2[j].GiaGoc != "")
                                                               { %>
                                                            <div class="old-amount" style="font-size: 1.8rem">
                                                                <%= string.Format("{0:N0}", listAoNam2[j].GiaGoc) %> VNĐ
                                                            </div>
                                                            <% } %>
                                                        </div>
                                                    </div>
                                                    <div>
                                                        <a style="margin-left: 8px; color: #999; font-style: italic" href="Size.aspx">Hướng dẫn chọn size</a>
                                                        <div>
                                                            <div class="form-group mb-3 mt-4" style="display: flex; column-gap: 12px">
                                                                <div>
                                                                    Số Lượng còn lại:
                                                                <%=listAoNam2[j].SLTonKho %>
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
                                                        <p>Màu Sắc: <%=listAoNam2[j].MauSac%></p>
                                                        <p>Kiểu Dáng: <%=listAoNam2[j].KieuDang%></p>
                                                        <p>Khuyến Mãi: Đang giảm giá <%=listAoNam2[j].KhuyenMai%> VNĐ</p>
                                                        <p>Lượt em: <%=listAoNam2[j].LuotXem%></p>
                                                        <p>Đánh Giá: <%=listAoNam2[j].DanhGia%></p>
                                                        <%if (listAoNam2[j].Hot != null)
                                                          {%>
                                                        <p>Độ Hot: <%=listAoNam2[j].Hot%></p>
                                                        <% } %>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <a href='<%="CTSP.aspx?SanPhamID=" + listAoNam2[j].SanPhamID%>'>
                                            <button type="button" class="btn btn-secondary" style="padding: 8px 24px; font-size: 1.8rem; font-weight: 500" data-bs-dismiss="modal">Chi Tiết</button>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="info">
                        <h3 class="product-title">
                            <%=listAoNam2[j].TenSanPham%>  - <%=listAoNam2[j].SanPhamID%>
                        </h3>
                        <div class="price">
                            <div class="row_flex">
                                <div class="price-amount">
                                    <%= string.Format("{0:N0}", listAoNam2[j].Gia) %> VNĐ
                                </div>
                                <div class="old-amount">
                                    <%= string.Format("{0:N0}", listAoNam2[j].GiaGoc) %> VNĐ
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
            <button class="carousel-control-prev" type="button" data-bs-target="#myCarousel2" data-bs-slide="prev2">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#myCarousel2" data-bs-slide="next2">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </div>
</div>

    <div style="padding: 16px 0"></div>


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
                $('#myCarousel1').carousel('next1');
            });

            // Go to the previous slide when the previous button is clicked
            $('.carousel-control-prev').click(function () {
                $('#myCarousel1').carousel('prev1');
            });
        });

        $(document).ready(function () {
            // Activate Carousel
            $('#myCarousel2').carousel();

            // Go to the next slide when the next button is clicked
            $('.carousel-control-next').click(function () {
                $('#myCarousel2').carousel('next2');
            });

            // Go to the previous slide when the previous button is clicked
            $('.carousel-control-prev').click(function () {
                $('#myCarousel2').carousel('prev2');
            });
        });
        function openModal(sanPhamID) {
            document.getElementById('<%= hidSanPhamID.ClientID %>').value = sanPhamID;
            document.getElementById('<%= hidSanPhamID1.ClientID %>').value = sanPhamID;
            }
    </script>
</body>
