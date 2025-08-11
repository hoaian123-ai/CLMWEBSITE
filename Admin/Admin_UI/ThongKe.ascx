<%@ Control Language="C#" AutoEventWireup="true" CodeFile="ThongKe.ascx.cs" Inherits="Admin_Admin_UI_ThongKe" %>
<style>
#danhMucChartWrapper {
    width: 510px !important;
    height: 510px !important;
    display: flex;
    justify-content: center;
    align-items: center;
}

#danhMucChart {
    width: 100%; 
    height: 100%;
}

.container {
    max-width: 1500px;
}
</style>
    <div class="container">
        <h2 style="text-align:center; margin: 0 0 40px 0">Thống Kê Số Người Mua Hàng</h2>
            <asp:GridView ID="GridViewThongKe" runat="server" AutoGenerateColumns="False" CssClass="table table-striped" OnRowDataBound="GridViewThongKe_RowDataBound">
                <Columns>
                    <asp:BoundField DataField="SanPhamID" HeaderText="ID Sản Phẩm" />
                    <asp:BoundField DataField="TenSanPham" HeaderText="Tên Sản Phẩm" />
                    <asp:BoundField DataField="LuotMua" HeaderText="Lượt Mua" />
                </Columns>
            </asp:GridView>
        <div style="display:flex; justify-content: space-around">
            <div>
                <h3 style="text-align:center; margin: 20px 0 40px 0">Biểu Đồ Thống Kê Lượng Mua Hàng</h3>
                <canvas id="thongKeChart" style="width: 900px !important; height: 700px !important" width="400" height="200"></canvas>
            </div>

            <div>
                <h3 style="text-align:center; margin: 20px 0 40px 0">Biểu Đồ Thống Kê Số Lượng Sản Phẩm</h3>
                <div id="danhMucChartWrapper">
                    <canvas id="danhMucChart" width="400" height="400"></canvas>
                </div>
            </div>
        </div>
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
