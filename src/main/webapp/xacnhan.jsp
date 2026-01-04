<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Xác nhận thanh toán - Admin Bookstore</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Nunito', sans-serif;
        background-color: #f0f2f5; /* Màu nền xám xanh hiện đại */
    }

    /* --- Navbar Customization (Giữ cấu trúc, chỉ tinh chỉnh nhỏ) --- */
    .navbar {
        background: linear-gradient(to right, #212529, #343a40) !important;
        padding-top: 0.8rem;
        padding-bottom: 0.8rem;
    }
    .navbar-brand {
        font-weight: 700;
        letter-spacing: 1px;
    }
    .nav-link {
        transition: color 0.3s ease;
    }
    .nav-link:hover {
        color: #ffc107 !important; /* Màu vàng khi hover */
    }

    /* --- Main Content Styling --- */
    .main-container {
        padding: 40px 15px;
    }

    .card-custom {
        border: none;
        border-radius: 15px;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
        background: #fff;
        overflow: hidden;
    }

    .card-header-custom {
        background: linear-gradient(135deg, #0d6efd 0%, #0a58ca 100%);
        color: white;
        padding: 20px 25px;
        border-bottom: none;
    }

    /* --- Table Styling --- */
    .table thead th {
        background-color: transparent; /* Dùng màu của card header */
        color: white;
        font-weight: 600;
        border: none;
        padding: 15px;
        font-size: 0.95rem;
        text-transform: uppercase;
    }
    
    .table tbody tr {
        transition: all 0.2s ease;
    }

    .table tbody tr:hover {
        background-color: #f8f9fa;
        transform: scale(1.002); /* Hiệu ứng nổi nhẹ khi di chuột */
        box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        z-index: 2;
        position: relative;
    }

    .table tbody td {
        padding: 15px;
        vertical-align: middle;
        color: #495057;
        border-bottom: 1px solid #f0f0f0;
    }

    .table-link {
        text-decoration: none;
        color: #0d6efd;
        font-weight: 700;
        background-color: #e7f1ff;
        padding: 5px 10px;
        border-radius: 8px;
        transition: 0.3s;
    }
    .table-link:hover {
        background-color: #0d6efd;
        color: white;
    }

    /* --- Status Badge --- */
    .status-badge {
        display: inline-flex;
        align-items: center;
        padding: 6px 12px;
        border-radius: 50px;
        font-size: 0.85rem;
        font-weight: 700;
    }
    
    .status-pending {
        background-color: #fff3cd;
        color: #856404;
        border: 1px solid #ffeeba;
    }

    /* --- Buttons --- */
    .btn-confirm {
        background-color: #198754;
        border: none;
        padding: 6px 15px;
        border-radius: 8px;
        font-weight: 600;
        transition: all 0.3s;
        box-shadow: 0 2px 5px rgba(25, 135, 84, 0.2);
    }
    .btn-confirm:hover {
        background-color: #146c43;
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(25, 135, 84, 0.3);
    }

    .price-text {
        font-family: 'Consolas', monospace;
        color: #dc3545;
        font-weight: bold;
        font-size: 1.1rem;
    }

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
					<li class="nav-item"><a class="nav-link" href="tcAdminController">Trang chủ</a></li>
					<li class="nav-item"><a class="nav-link " href="LoaiController">Quản lý loại</a></li>
					<li class="nav-item"><a class="nav-link" href="quanlySachController">Quản lý sách</a></li>
					<li class="nav-item  active"><a class="nav-link text-white" href="XacNhanController">Xác nhận đơn hàng</a></li>
					<li class="nav-item"><a class="nav-link" href="HoaDonDaTTController">Hóa đơn đã thanh toán</a></li>
					<c:if test="${!empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link"
							href="dangxuatController">Đăng xuất</a></li>
					</c:if>
				</ul>
			</div>
		</div>
	</nav>

    <div class="container main-container">
        <div class="row justify-content-center">
            <div class="col-12 col-xl-11">
                
                <div class="card card-custom">
                    <div class="card-header-custom d-flex justify-content-between align-items-center">
                        <div>
                            <h4 class="mb-1 fw-bold"><i class="fa-solid fa-list-check me-2"></i>Xác nhận thanh toán</h4>
                            <p class="mb-0 opacity-75 small">Danh sách các đơn hàng đang chờ Admin phê duyệt</p>
                        </div>
                        <div class="d-none d-md-block">
                             </div>
                    </div>

                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table class="table mb-0">
                                <thead class="card-header-custom"> <tr>
                                        <th>Mã HĐ</th>
                                        <th>Mã KH</th>
                                        <th>Khách hàng</th>
                                        <th class="text-center">Số lượng</th>
                                        <th class="text-end">Thành tiền</th>
                                        <th class="text-center">Trạng thái</th>
                                        <th class="text-center">Thao tác</th>
                                    </tr>
                                </thead>

                                <tbody>
                                    <c:forEach var="item" items="${dsXacNhan}">
                                        <tr>
                                            <td>
                                                <a href="XacNhanCTController?maHD=${item.maHoaDon}" class="table-link">
                                                    #${item.maHoaDon}
                                                </a>
                                            </td>
                                            
                                            <td><span class="text-muted">ID:</span> ${item.makh}</td>
                                            
                                            <td>
                                                <div class="d-flex align-items-center">
                                                    <div class="bg-light rounded-circle p-2 me-2 text-primary">
                                                        <i class="fa-solid fa-user"></i>
                                                    </div>
                                                    <span class="fw-bold">${item.hoTen}</span>
                                                </div>
                                                <small class="text-muted d-block mt-1" style="font-size: 0.75rem;">
                                                    <i class="fa-regular fa-envelope me-1"></i>${item.email}
                                                </small>
                                            </td>
                                            
                                            <td class="text-center">
                                                <span class="badge bg-secondary rounded-pill">${item.soLuong}</span>
                                            </td>
                                            
                                            <td class="text-end">
                                                <span class="price-text">
                                                    <fmt:formatNumber value="${item.thanhTien}" type="number" groupingUsed="true"/> ₫
                                                </span>
                                            </td>

                                            <td class="text-center">
                                                <span class="status-badge status-pending">
                                                    <i class="fa-solid fa-spinner fa-spin me-2"></i>Chờ xử lý
                                                </span>
                                            </td>

                                            <td class="text-center">
                                                <form action="XacNhanController" method="post">
                                                    <input type="hidden" name="maHD" value="${item.maHoaDon}">
                                                    <input type="hidden" name="email" value="${item.email}">
                                                    <button class="btn btn-primary btn-sm btn-confirm text-white" 
                                                            name="btnxn" value="btnxn" type="submit"
                                                            onclick="return confirm('Xác nhận thanh toán cho đơn hàng #${item.maHoaDon}?');">
                                                        <i class="fa-solid fa-check me-1"></i> Xác nhận
                                                    </button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>

                        <c:if test="${empty dsXacNhan}">
                            <div class="text-center py-5">
                                <img src="https://cdn-icons-png.flaticon.com/512/4076/4076432.png" alt="Empty" width="80" class="mb-3 opacity-50">
                                <h5 class="text-muted">Tuyệt vời! Không có đơn hàng nào cần xác nhận.</h5>
                            </div>
                        </c:if>
                    </div>
                    
                    <div class="card-footer bg-white border-top-0 py-3 text-end text-muted small">
                        Dữ liệu cập nhật theo thời gian thực
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>