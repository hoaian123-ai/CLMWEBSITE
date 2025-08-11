<%@ Control Language="C#" AutoEventWireup="true" CodeFile="CapNhatDiaChi.ascx.cs" Inherits="User_User_UI_CapNhatDiaChi" %>
                <div>
                    <h2>Cập Nhật Địa Chỉ</h2>
                    <p>Địa chỉ hiện tại: <%= Session["DiaChi"] %></p>
                    <asp:TextBox ID="txtAddress" runat="server" Width="300px"></asp:TextBox>
                    <asp:Button ID="btnUpdateAddress" runat="server" Text="Cập Nhật" OnClick="btnUpdateAddress_Click" />
                    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
                </div>