<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ChatSirvice.aspx.cs" Inherits="User_User_UI_ChatSirvice" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Chat with admin</title>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
    </div>
    </form>
    
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        $.ajax({
            url: '/User/User_UI/ChatSirvice.aspx/SendMessage',
            method: 'POST',
            data: JSON.stringify({ messageText: messageText }),
            contentType: 'application/json; charset=utf-8',
            dataType: 'json',
            success: function (response) {
                console.log("Message sent successfully."); // Debug line
                $('#messageText').val('');
                loadMessages();
            },
            error: function (error) {
                console.error("Error sending message:", error); // Debug line
            }
        });
    </script>
</body>
</html>
