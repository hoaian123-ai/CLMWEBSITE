<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ThongKe.aspx.cs" Inherits="Admin_ThongKe" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Thống Kê</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
    <div class="container">
        <h2>Thống Kê Số Người Mua Hàng Trong Tháng</h2>
        <form id="form1" runat="server">
            <asp:GridView ID="GridViewThongKe" runat="server" AutoGenerateColumns="False" CssClass="table table-striped" OnRowDataBound="GridViewThongKe_RowDataBound">
                <Columns>
                    <asp:BoundField DataField="SanPhamID" HeaderText="ID Sản Phẩm" />
                    <asp:BoundField DataField="TenSanPham" HeaderText="Tên Sản Phẩm" />
                    <asp:BoundField DataField="LuotMua" HeaderText="Lượt Mua" />
                </Columns>
            </asp:GridView>
        </form>
        <h3>Biểu Đồ Thống Kê</h3>
        <canvas id="thongKeChart" width="400" height="200"></canvas>
        <canvas id="danhMucChart" width="400" height="200"></canvas>
    </div>

    <script>
        $(document).ready(function () {
            $.ajax({
                type: "POST",
                url: "/Admin/ThongKe.aspx/GetThongKeData",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var labels = [];
                    var data = [];
                    response.d.forEach(function (item) {
                        labels.push(item.TenSanPham);
                        data.push(item.LuotMua);
                    });

                    var ctx = document.getElementById('thongKeChart').getContext('2d');
                    var chart = new Chart(ctx, {
                        type: 'bar',
                        data: {
                            labels: labels,
                            datasets: [{
                                label: 'Số Người Mua Hàng',
                                data: data,
                                backgroundColor: 'rgba(75, 192, 192, 0.2)',
                                borderColor: 'rgba(75, 192, 192, 1)',
                                borderWidth: 1
                            }]
                        },
                        options: {
                            scales: {
                                y: {
                                    beginAtZero: true
                                }
                            }
                        }
                    });
                }
            });
        });


        $(document).ready(function () {
            $.ajax({
                type: "POST",
                url: "/Admin/ThongKe.aspx/GetDanhMucData",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var labels = [];
                    var data = [];
                    response.d.forEach(function (item) {
                        labels.push(item.TenDanhMuc);
                        data.push(item.SoLuongTon);
                    });

                    var ctx = document.getElementById('danhMucChart').getContext('2d');
                    var chart = new Chart(ctx, {
                        type: 'pie',
                        data: {
                            labels: labels,
                            datasets: [{
                                data: data,
                                backgroundColor: [
                                    'rgba(255, 99, 132, 0.5)',
                                    'rgba(54, 162, 235, 0.5)',
                                    'rgba(255, 206, 86, 0.5)',
                                    'rgba(75, 192, 192, 0.5)',
                                    'rgba(153, 102, 255, 0.5)',
                                    'rgba(255, 159, 64, 0.5)'
                                ],
                                borderColor: [
                                    'rgba(255, 99, 132, 1)',
                                    'rgba(54, 162, 235, 1)',
                                    'rgba(255, 206, 86, 1)',
                                    'rgba(75, 192, 192, 1)',
                                    'rgba(153, 102, 255, 1)',
                                    'rgba(255, 159, 64, 1)'
                                ],
                                borderWidth: 1
                            }]
                        },
                        options: {
                            responsive: true
                        }
                    });
                }
            });
        });

    </script>
</body>
</html>
