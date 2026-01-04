<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Lịch sử mua hàng</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .table-img {
            width: 80px;
            height: auto;
            border-radius: 5px;
        }
        .status {
            font-weight: bold;
            padding: 5px 10px;
            border-radius: 5px;
        }
        .status.true {
            background-color: #d4edda;
            color: #155724;
        }
        .status.false {
            background-color: #f8d7da;
            color: #721c24;
        }
        .card-title {
            font-size: 1.2rem;
            font-weight: 600;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-sm navbar-dark bg-dark">
		<div class="container-fluid">
			<a class="navbar-brand" href="javascript:void(0)">Công ty sách</a>
			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#mynavbar">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="mynavbar">
				<ul class="navbar-nav me-auto">
					<li class="nav-item"><a class="nav-link" href="tcController">Trang
							chủ</a></li>
					<li class="nav-item"><a class="nav-link"
						href="GioHangController">Giỏ hàng</a></li>
					<li class="nav-item"><a class="nav-link"
						href="thanhtoanController">Thanh toán</a></li>
					<li class="nav-item"><a class="nav-link"
						href="lichsuController">Lịch sử mua hàng</a></li>
					<!-- if (session.getAttribute("un") == null) { -->
					<c:if test="${empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link"
							href="dangnhapController">Đăng nhập</a></li>
					</c:if>
					<!-- } -->

					<!-- if (session.getAttribute("un") != null) { -->
					<c:if test="${!empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link"
							href="dangxuatController">Đăng xuất</a></li>
					</c:if>
					<!-- } -->
					<!-- if (session.getAttribute("un") != null) { -->
					<c:if test="${!empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link"
							href="dangxuatController">Xin chao: ${un.hoten }</a></li>
					</c:if>
					<!-- } -->
				</ul>
				<form class="d-flex" action="tcController">
					<input class="form-control me-2" type="text" placeholder="Search"
						name="txttk">
					<button class="btn btn-primary" type="submit">Search</button>
				</form>
			</div>
		</div>
	</nav>
<div class="container mt-5">
    <h2 class="mb-4 text-center">Lịch sử mua hàng của bạn</h2>
    <p>Hiển thị trạng thái mua hàng <b>chưa thanh toán</b>  có thể đang cần chờ được xác nhận</p>
    <div class="table-responsive">
        <table class="table table-striped table-hover align-middle">
            <thead class="table-dark">
            <tr>
            	<th>Mã hóa đơn</th>
                <th>Ảnh</th>
                <th>Tên sách</th>
                <th>Số lượng mua</th>
                <th>Thành tiền</th>
                <th>Trạng thái</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="item" items="${dsls}">
                <tr>
                	<td>#${item.maHoaDon }</td>
                    <td><img src="${item.anh}" alt="${item.tenSach}" class="table-img"></td>
                    <td class="fw-bold">${item.tenSach}</td>
                    <td>${item.soLuongMua}</td>
                    <td>${item.thanhTien}₫</td>
                    <td>
                        <span class="status ${item.daMua}">${item.daMua ? 'Đã thanh toán' : 'Chưa thanh toán'}</span>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
    
    <c:if test="${empty dsls}">
        <div class="alert alert-info text-center mt-4">
            Bạn chưa có lịch sử mua hàng nào!
        </div>
    </c:if>
</div>

<!-- Bootstrap JS (Optional for interactive components) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
