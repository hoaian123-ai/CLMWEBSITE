<%@ Control Language="C#" AutoEventWireup="true" CodeFile="DoiMatKhau.ascx.cs" Inherits="User_User_UI_DoiMatKhau" %>

<style>
    .cssDoiMK {
        color: blue !important;
        margin-top: 10px !important
    }
</style>

        <div>
            <h2>Thay Đổi Mật Khẩu</h2>
            <asp:TextBox ID="txtOldPassword" style="margin-top:20px"  runat="server" TextMode="Password" Placeholder="Mật khẩu cũ"></asp:TextBox><br />
            <asp:TextBox ID="txtNewPassword" style="margin-top:20px" runat="server" TextMode="Password" Placeholder="Mật khẩu mới"></asp:TextBox><br />
            <asp:TextBox ID="txtConfirmPassword" style="margin-top:20px" runat="server" TextMode="Password" Placeholder="Xác nhận mật khẩu"></asp:TextBox><br />
            <asp:Button ID="btnChangePassword" style="margin-top:20px" runat="server" Text="Đổi Mật Khẩu" OnClick="btnChangePassword_Click" />
        </div>
        <asp:Label ID="lblmessage1" runat="server" ForeColor="Red"></asp:Label>
        <a class="cssDoiMK" href="/QuenMatKhau.aspx">Bạn quên mật khẩu?</a>