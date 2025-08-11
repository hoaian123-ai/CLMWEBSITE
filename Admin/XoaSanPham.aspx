<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="XoaSanPham.aspx.cs" Inherits="Admin_XoaSanPham" %>

<%@ Register src="Admin_UI/Deleted-Product.ascx" tagname="Deleted" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:Deleted ID="Deleted1" runat="server" />
</asp:Content>

