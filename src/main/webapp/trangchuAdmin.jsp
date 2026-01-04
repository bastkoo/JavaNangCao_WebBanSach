<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Trang chủ Admin - Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .card-custom { border: none; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); transition: 0.3s; }
        .card-custom:hover { transform: translateY(-3px); }
        .bg-gradient-primary { background: linear-gradient(45deg, #4e73df, #224abe); color: white; }
        .bg-gradient-warning { background: linear-gradient(45deg, #f6c23e, #dda20a); color: white; }
        .table-responsive { max-height: 400px; overflow-y: auto; }
        .status-true { color: #198754; font-weight: bold; background: #d1e7dd; padding: 2px 8px; border-radius: 10px; font-size: 0.85rem;}
        .status-false { color: #dc3545; font-weight: bold; background: #f8d7da; padding: 2px 8px; border-radius: 10px; font-size: 0.85rem;}
        
        /* Navbar Custom */
        .navbar { background: linear-gradient(to right, #212529, #343a40) !important; }
        .nav-link:hover { color: #ffc107 !important; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-sm navbar-dark bg-dark shadow-sm">
		<div class="container-fluid">
			<a class="navbar-brand" href="#">ADMIN BOOKSTORE</a>
			<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mynavbar">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="mynavbar">
				<ul class="navbar-nav me-auto">
					<li class="nav-item active"><a class="nav-link text-white" href="tcAdminController">Trang chủ</a></li>
					<li class="nav-item"><a class="nav-link " href="LoaiController">Quản lý loại</a></li>
					<li class="nav-item "><a class="nav-link" href="quanlySachController">Quản lý sách</a></li>
					<li class="nav-item"><a class="nav-link" href="XacNhanController">Xác nhận đơn hàng</a></li>
					<li class="nav-item"><a class="nav-link" href="HoaDonDaTTController">Hóa đơn đã thanh toán</a></li>
					<c:if test="${!empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link"
							href="dangxuatController">Đăng xuất</a></li>
					</c:if>
				</ul>

			</div>
		</div>
	</nav>

    <div class="container mt-4 mb-5">
        
        <div class="row mb-4">
            <div class="col-md-4 mb-3">
                <div class="card card-custom bg-gradient-primary h-100">
                    <div class="card-body">
                        <h6 class="text-uppercase opacity-75">Doanh thu hôm nay</h6>
                        <h3 class="fw-bold mb-0">
                            <fmt:formatNumber value="${tongThuNhap}" type="currency" currencySymbol="₫"/>
                        </h3>
                        <small>Từ các đơn hàng đã thanh toán</small>
                    </div>
                </div>
            </div>
            
            <div class="col-md-8 mb-3">
                <div class="card card-custom h-100">
                    <div class="card-header bg-white fw-bold border-0 pt-3">
                        <i class="fa-solid fa-chart-line me-2 text-primary"></i>Biểu đồ doanh thu 3 tháng gần đây
                    </div>
                    <div class="card-body">
                        <canvas id="revenueChart" style="max-height: 200px;"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            
            <div class="col-xl-8 col-lg-7 mb-4">
                <div class="card card-custom">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                        <h5 class="m-0 fw-bold text-primary"><i class="fa-solid fa-cart-shopping me-2"></i>Đơn hàng hôm nay</h5>
                        <span class="badge bg-primary rounded-pill">${dsHoaDonHomNay.size()} đơn</span>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0">
                                <thead class="table-light">
                                    <tr>
                                        <th>Mã HĐ</th>
                                        <th>Khách hàng</th>
                                        <th>Tổng tiền</th>
                                        <th>Trạng thái</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="hd" items="${dsHoaDonHomNay}">
                                        <tr>
                                            <td><span class="fw-bold text-muted">#${hd.maHoaDon}</span></td>
                                            <td>
                                                <div class="fw-bold">${hd.hoten}</div>
                                                <small class="text-muted">SL: ${hd.tongsoluong}</small>
                                            </td>
                                            <td class="fw-bold text-dark">
                                                <fmt:formatNumber value="${hd.thanhtien}" type="number"/>₫
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${hd.damua}">
                                                        <span class="status-true">Đã TT</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="status-false">Chưa TT</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty dsHoaDonHomNay}">
                                        <tr><td colspan="4" class="text-center py-4 text-muted">Chưa có đơn hàng nào hôm nay</td></tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="card-footer bg-white text-end">
                        <strong>Tổng thực thu hôm nay: <span class="text-danger"><fmt:formatNumber value="${tongThuNhap}" type="number"/>₫</span></strong>
                    </div>
                </div>
            </div>

            <div class="col-xl-4 col-lg-5 mb-4">
                <div class="card card-custom">
                    <div class="card-header bg-white py-3 text-danger border-bottom border-danger-subtle">
                        <h5 class="m-0 fw-bold"><i class="fa-solid fa-triangle-exclamation me-2"></i>Sách sắp hết hàng (<=5)</h5>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive" style="max-height: 450px;">
                            <table class="table table-hover align-middle mb-0">
                                <thead class="table-light">
                                    <tr>
                                        <th>Sách</th>
                                        <th class="text-center">SL</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="s" items="${dsSachSapHet}">
                                        <tr>
                                            <td>
                                                <div class="d-flex align-items-center">
                                                    <img src="${s.anh}" class="rounded me-2" width="40" height="50" style="object-fit:cover;" alt="img">
                                                    <div>
                                                        <div class="fw-semibold text-truncate" style="max-width: 150px;">${s.tenSach}</div>
                                                        <small class="text-muted">${s.maSach}</small>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="text-center">
                                                <span class="badge bg-danger rounded-pill fs-6">${s.soLuong}</span>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty dsSachSapHet}">
                                        <tr><td colspan="2" class="text-center py-4 text-success"><i class="fa-solid fa-check-circle me-1"></i> Kho hàng ổn định</td></tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <script>
        const ctx = document.getElementById('revenueChart');
        
        // Lấy dữ liệu từ JSP Controller truyền sang
        const labels = [${chartLabels}]; // Ví dụ: ['Tháng 10', 'Tháng 11', 'Tháng 12']
        const data = [${chartData}];     // Ví dụ: [5000000, 7000000, 4500000]

        new Chart(ctx, {
            type: 'bar', // Loại biểu đồ cột
            data: {
                labels: labels,
                datasets: [{
                    label: 'Doanh thu (VNĐ)',
                    data: data,
                    backgroundColor: 'rgba(54, 162, 235, 0.6)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 1,
                    borderRadius: 5
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            callback: function(value) {
                                return value.toLocaleString('vi-VN') + ' ₫';
                            }
                        }
                    }
                }
            }
        });
    </script>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>