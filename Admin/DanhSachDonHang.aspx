<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="DanhSachDonHang.aspx.cs" Inherits="Admin_DanhSachDonHang" %>

<%@ Register src="Admin_UI/Order_List.ascx" tagname="Order_List" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:Order_List ID="Order_List1" runat="server" />
</asp:Content>
