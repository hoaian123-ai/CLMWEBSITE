<%@ Control Language="C#" AutoEventWireup="true" CodeFile="QuenMatKhau.ascx.cs" Inherits="UserUI_QuenMatKhau" %>
        <div style="width: 700px; margin: 0 auto">
            <h2 style="text-align:center">Quên Mật Khẩu</h2>
            <asp:Label ID="lblMessage" runat="server" ForeColor="Red" style="display: block; text-align:center; margin: 20px 0;"></asp:Label>
            <asp:Label ID="lblStep1" runat="server" Text="Nhập địa chỉ email tài khoản của bạn:"/><br />
            <asp:TextBox ID="txtEmailOrPhone" style="margin: 10px 0"  runat="server" Width="300px" /><br />
            <asp:Button ID="btnSendCode" runat="server" Text="Gửi mã xác nhận" OnClick="btnSendCode_Click" /><br /><br />

            <asp:Label ID="lblStep2" runat="server" Text="Nhập mã xác nhận đã gửi đến email của bạn:" Visible="false" /><br />
            <asp:TextBox ID="txtVerificationCode" style="margin: 10px 0"  runat="server" Width="300px" Visible="false" /><br />
            <asp:Button ID="btnVerifyCode" runat="server" Text="Xác nhận mã" OnClick="btnVerifyCode_Click" Visible="false" /><br /><br />

            <asp:Label ID="lblStep3" runat="server" Text="Nhập mật khẩu mới:" Visible="false" /><br />
            <asp:TextBox ID="txtNewPassword" style="margin: 10px 0"  runat="server" TextMode="Password" Width="300px" Visible="false" /><br />
            <asp:Label ID="lblStep4" runat="server" Text="Nhập lại mật khẩu:" Visible="false" /><br />
            <asp:TextBox ID="txtConfirmPassword" style="margin: 10px 0" runat="server" TextMode="Password" Width="300px" Visible="false" /><br />
            <asp:Button ID="btnResetPassword" runat="server" Text="Đặt lại mật khẩu" OnClick="btnResetPassword_Click" Visible="false" /><br /><br />
        </div>