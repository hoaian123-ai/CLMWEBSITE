<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="DanhSachLienHe.aspx.cs" Inherits="Admin_DanhSachLienHe" %>

<%@ Register src="Admin_UI/DanhSachLienHe.ascx" tagname="DanhSachLienHe" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:DanhSachLienHe ID="DanhSachLienHe1" runat="server" />
</asp:Content>

