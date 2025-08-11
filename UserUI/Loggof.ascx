<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Loggof.ascx.cs" Inherits="UserUI_Loggof" %>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>C-L-M Website</title>
  
  <link rel="stylesheet" href="./assets./styles-admin.min.css" />
</head>

<body>
  <!--  Body Wrapper -->
  <div class="page-wrapper" id="main-wrapper" data-layout="vertical" data-navbarbg="skin6" data-sidebartype="full"
    data-sidebar-position="fixed" data-header-position="fixed">
    <div
      class="position-relative overflow-hidden radial-gradient min-vh-100 d-flex align-items-center justify-content-center">
      <div class="d-flex align-items-center justify-content-center w-100">
        <div class="row justify-content-center w-100">
          <div class="col-md-2 col-lg-3 col-xxl-3"style="width: 500px">
            <div class="card mb-0">
              <div class="card-body" >
                <a href="./index.html" class="text-nowrap logo-img text-center d-block w-100">
                  <img src="./assets/img/logo_team.png" width="180" style="margin-bottom: -36px" alt="">
                </a>
                <p class="text-center">Nhập tài khoản của bạn</p>
                <form>
                  <div class="mb-3">
                    <label for="exampleInputEmail1" class="form-label">Username</label>
                    <asp:TextBox ID="txtUsername" class="form-control" runat="server"></asp:TextBox>
                  </div>
                  <div class="mb-4">
                    <label for="exampleInputPassword1" class="form-label">Password</label>
                    <asp:TextBox Type="password" ID="txtPassword" class="form-control" runat="server"></asp:TextBox>
                  </div>
                    <div>
                        <asp:Label ID="lblMessage" class="text-center mb-3" style="display: block" runat="server" ForeColor="Red"></asp:Label>
                    </div>
                  <div class="d-flex align-items-center justify-content-between mb-4">
                    <div class="form-check">
                      <input class="form-check-input primary" type="checkbox" value="" id="flexCheckChecked" checked>
                      <label class="form-check-label text-dark" for="flexCheckChecked">
                        Lưu đăng nhập
                      </label>
                    </div>
                    <a class="text-primary fw-bold" href="/QuenMatKhau.aspx">Quên mật khẩu ?</a>
                  </div>
                  
                    <asp:Button Style="height: 58px; color: black; font-weight: 500 !important" class="btn btn-primary w-100 py-8 fs-4 mb-4 rounded-2" runat="server" ID="btnLogin" Text="Đăng Nhập" OnClick="btnLogin_Click" ></asp:Button>
                  <div class="d-flex align-items-center justify-content-center">
                    <p class="fs-4 mb-0 fw-bold" style="font-size: 1.2rem !important">Bạn chưa có tài khoản?</p>
                    <a class="text-primary fw-bold ms-2" href="/DangKi.aspx">Tạo tài khoản</a>
                  </div>
                </form>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
    <script src="../assets/plugins/jquery.min.js"></script>
    <script src="../assets/plugins/bootstrap/js/bootstrap.min.js"></script>
  <script src="../assets/libs/bootstrap/dist/js/bootstrap.bundle.min.js"></script>
</body>
