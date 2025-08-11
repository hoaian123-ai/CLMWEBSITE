<%@ Control Language="C#" AutoEventWireup="true" CodeFile="DanhSachTaiKhoan.ascx.cs" Inherits="Admin_Admin_UI_DanhSachTaiKhoan" %>

<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<style>
    select#ContentPlaceHolder1_DanhSachTaiKhoan1_ddlLoaiTaiKhoan {
    width: 160px;
    margin-bottom: 20px;
}
    tr {
        text-align: center
    }
    .btn-add-acc {
        width: auto;
        margin-bottom:20px
    }
    .sub-menu.active {
        min-height:100px
    }
    input {
        width: 80%;
}

</style>

<h2 style="text-align:center">Danh Sách Tài Khoản</h2>

<label style="font-size: 1.3rem" for="ddlLoaiTaiKhoan">Lọc theo loại tài khoản:</label>
    <asp:DropDownList ID="ddlLoaiTaiKhoan" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlLoaiTaiKhoan_SelectedIndexChanged" CssClass="form-control">
        <asp:ListItem Text="Tất cả" Value="0"></asp:ListItem>
        <asp:ListItem Text="Admin" Value="1"></asp:ListItem>
        <asp:ListItem Text="Nhân viên" Value="2"></asp:ListItem>
        <asp:ListItem Text="Người dùng" Value="3"></asp:ListItem>
    </asp:DropDownList>

<asp:Button ID="btnAddAccount" runat="server" Text="Thêm Tài Khoản" CssClass="btn btn-primary btn-add-acc" OnClick="btnAddAccount_Click" />

<asp:GridView ID="GridViewAccounts" runat="server" CssClass="table table-striped" AutoGenerateColumns="False" OnRowCommand="GridViewAccounts_RowCommand">
    <Columns>
        <asp:BoundField DataField="TaiKhoanID" HeaderText="ID" />
        <asp:BoundField DataField="TenDangNhap" HeaderText="Tên Tài Khoản" />
        <asp:BoundField DataField="Email" HeaderText="Email" />
        <asp:BoundField DataField="SoDienThoai" HeaderText="Số Điện Thoại" />
        <asp:BoundField DataField="DiaChi" HeaderText="Địa Chỉ" />
        <asp:BoundField DataField="TenLoaiTaiKhoan" HeaderText="Loại Tài Khoản" />
        <asp:TemplateField HeaderText="Hành Động">
            <ItemTemplate>
                <asp:Button ID="btnDelete" runat="server" Text="Xóa" CommandName="DeleteAccount" CommandArgument='<%# Eval("TaiKhoanID") %>' CssClass="btn btn-danger" />
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Chuyển nhượng">
            <ItemTemplate>
                <asp:Button ID="btnChuyenNhuong" runat="server" Text="Chuyển Nhượng" CommandName="ChuyenNhuong" CommandArgument='<%# Eval("TaiKhoanID") %>' CssClass="btn btn-primary" OnClientClick="return confirm('Bạn có muốn chuyển nhượng quyền quản trị không? Khi chuyển nhượng bạn sẽ mất quyền quản trị và quay về tài khoản người dùng.');" />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>

<!-- Modal xác nhận xóa tài khoản -->
<div class="modal fade" id="deleteAccountModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">Xác nhận xóa tài khoản</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                Bạn có chắc chắn muốn xóa tài khoản này không?
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Hủy</button>
                <asp:Button ID="btnConfirmDelete" runat="server" CssClass="btn btn-danger" style="width: 75px" OnClick="btnConfirmDelete_Click" Text="Xóa" />
            </div>
        </div>
    </div>
</div>

<!-- Modal thêm tài khoản -->
<div class="modal fade" id="addAccountModal" tabindex="-1" role="dialog" aria-labelledby="addAccountModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header" style="margin: 0 auto">
                <h5 class="modal-title" id="addAccountModalLabel">Thêm Tài Khoản Mới</h5>
            </div>
            <div class="modal-body">
                <div class="form-group">
                    <label for="txtTenDangNhap">Tên Đăng Nhập: (*)</label>
                    <asp:TextBox ID="txtTenDangNhap" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtEmail">Email: (*)</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtMatKhau">Mật Khẩu: (*)</label>
                    <asp:TextBox ID="txtMatKhau" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtSoDienThoai">Số Điện Thoại: (*)</label>
                    <asp:TextBox ID="txtSoDienThoai" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtDiaChi">Địa Chỉ:</label>
                    <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="ddlLoaiTaiKhoanModal">Loại Tài Khoản: (*)</label>
                    <asp:DropDownList ID="ddlLoaiTaiKhoanModal" runat="server" CssClass="form-control">
                        <asp:ListItem Text="Admin" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Nhân viên" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Người dùng" Value="3"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="modal-footer">
                <asp:Button ID="btnSaveAccount" runat="server" Text="Lưu" CssClass="btn btn-primary" OnClick="btnSaveAccount_Click" />
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Hủy</button>
            </div>
        </div>
    </div>
</div>