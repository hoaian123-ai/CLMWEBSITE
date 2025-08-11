<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="ThongTinLienHe.aspx.cs" Inherits="User_ThongTinLienHe" %>

<%@ Register src="../UserUI/Menu.ascx" tagname="Menu" tagprefix="uc1" %>
<%@ Register src="User_UI/ThongTinLienHe.ascx" tagname="ThongTinLienHe" tagprefix="uc2" %>
<%@ Register src="../UserUI/Footer.ascx" tagname="Footer" tagprefix="uc3" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:Menu ID="Menu1" runat="server" />
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
    <uc2:ThongTinLienHe ID="ThongTinLienHe1" runat="server" />
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder3" Runat="Server">
    <uc3:Footer ID="Footer1" runat="server" />
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="ContentPlaceHolder4" Runat="Server">
</asp:Content>

