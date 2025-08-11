<%@ Control Language="C#" AutoEventWireup="true" CodeFile="TrangDanhGia.ascx.cs" Inherits="User_User_UI_TrangDanhGia" %>

<style>
    .rating {
        direction: rtl;
        unicode-bidi: bidi-override;
        display: flex;
        justify-content: flex-end;
        gap: 44px;
        align-items: center;
    }
    .rating > input {
        z-index: 1;
        margin-left: -77px;
        width: 30px;
        height: 30px;
        opacity: 0;
    }
    .rating > label {
        display: inline-block;
        position: relative;
        width: 1.1em;
        font-size: 2rem;
        color: #ddd;
        cursor: pointer;
    }
    .rating > input:checked ~ label,
    .rating > input:checked ~ label ~ label,
    .rating > input:hover ~ label,
    .rating > input:hover ~ label ~ label {
        color: #FFD700;
    }
    .rating > label:hover,
    .rating > label:hover ~ label {
        color: #FFED85;
    }
</style>

<h2 style="text-align: center; margin-bottom: 15px; font-size: 2.5rem">Đánh Giá Sản Phẩm</h2>
<asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
<div style="margin: 20px;">
    <asp:Label ID="lblProductName" runat="server" Font-Size="Large"></asp:Label>
    <br /><br />
    <asp:Label ID="lblRating" runat="server" Font-Size="Large" Text="Đánh giá của bạn:"></asp:Label>
    <div class="rating">
        <input type="radio" id="star5" name="rating" value="5" runat="server" />
        <label for="star5">★</label>
        <input type="radio" id="star4" name="rating" value="4" runat="server" />
        <label for="star4">★</label>
        <input type="radio" id="star3" name="rating" value="3" runat="server" />
        <label for="star3">★</label>
        <input type="radio" id="star2" name="rating" value="2" runat="server" />
        <label for="star2">★</label>
        <input type="radio" id="star1" name="rating" value="1" runat="server" />
        <label for="star1">★</label>
    </div>
    <br /><br />
    <asp:TextBox ID="txtReview" runat="server" TextMode="MultiLine" Rows="5" Columns="50" Placeholder="Viết đánh giá của bạn ở đây..."></asp:TextBox>
    <br /><br />
    <asp:Button ID="btnSubmit" runat="server" Text="Gửi Đánh Giá" OnClick="btnSubmit_Click" />
    <asp:HiddenField ID="hfReviewID" runat="server" />
</div>
