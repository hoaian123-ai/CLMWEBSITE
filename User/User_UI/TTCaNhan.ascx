<%@ Control Language="C#" AutoEventWireup="true" CodeFile="TTCaNhan.ascx.cs" Inherits="User_User_UI_TTCaNhan" %>

<style>
    .block {
        margin-top: 12px;
        margin-bottom: 12px;
    }
</style>

<div class="block">
    <asp:Label ID="lblUsername" runat="server" Text=""></asp:Label>
    Tên đăng nhập: <asp:Label ID="lblUsernameValue" runat="server" Text=""></asp:Label>
</div>

<div class="block">
    <asp:Label ID="lblPhone" runat="server" Text="Số Điện Thoại: "></asp:Label>
    <asp:Label ID="lblPhoneValue" runat="server" Visible="true"></asp:Label>
    <asp:TextBox ID="txtPhoneValue" runat="server" Visible="false"></asp:TextBox>
</div>

<div class="block">
    <asp:Label ID="lblEmail" runat="server" Text="Email: "></asp:Label>
    <asp:Label ID="lblEmailValue" runat="server" Visible="true"></asp:Label>
    <asp:TextBox ID="txtEmailValue" runat="server" Visible="false"></asp:TextBox>
</div>

<div class="block">
    <asp:Label ID="lblDiaChi" runat="server" Text="Địa chỉ: "></asp:Label>
    <asp:Label ID="lblDiaChiValue" runat="server" Visible="true"></asp:Label>
    <asp:TextBox ID="txtDiaChiValue" runat="server" Visible="false"></asp:TextBox>
</div>


<asp:PlaceHolder ID="Placeholder1" runat="server"></asp:PlaceHolder>
<asp:Button ID="btnEditUserInfo" runat="server" Text="Sửa thông tin cá nhân" OnClick="btnEditUserInfo_Click" />
<asp:Button ID="btnSaveChanges" runat="server" Text="Lưu thông tin" OnClick="btnSaveChanges_Click" visible="false"/>
