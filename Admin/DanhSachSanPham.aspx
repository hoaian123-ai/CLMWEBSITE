<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="DanhSachSanPham.aspx.cs" Inherits="Admin_DanhSachSanPham" %>

<%@ Register src="Admin_UI/Product_List.ascx" tagname="Product_List" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:Product_List ID="Product_List1" runat="server" />
</asp:Content>

