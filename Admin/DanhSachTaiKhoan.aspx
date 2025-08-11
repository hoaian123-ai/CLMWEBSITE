<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/admin.master" AutoEventWireup="true" CodeFile="DanhSachTaiKhoan.aspx.cs" Inherits="Admin_DanhSachTaiKhoan" %>

<%@ Register src="Admin_UI/DanhSachTaiKhoan.ascx" tagname="DanhSachTaiKhoan" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:DanhSachTaiKhoan ID="DanhSachTaiKhoan1" runat="server" />
</asp:Content>

