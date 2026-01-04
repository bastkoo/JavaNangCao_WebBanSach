<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Danh sách hóa đơn đã thanh toán</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #f8f9fa; /* Màu nền xám nhẹ */
}

.card-custom {
	border: none;
	border-radius: 15px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
	overflow: hidden;
}

.table-header-custom {
	background: linear-gradient(45deg, #0d6efd, #0dcaf0);
	/* Màu xanh gradient */
	color: white;
}

.status-badge {
	background-color: #d1e7dd;
	color: #0f5132;
	padding: 5px 12px;
	border-radius: 20px;
	font-weight: 600;
	font-size: 0.85rem;
}

.table-hover tbody tr:hover {
	background-color: #f1f1f1;
	transition: 0.3s;
}
</style>
</head>
<body>
	<nav class="navbar navbar-expand-sm navbar-dark bg-dark shadow-sm">
		<div class="container-fluid">
			<a class="navbar-brand" href="#">ADMIN BOOKSTORE</a>
			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#mynavbar">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="mynavbar">
				<ul class="navbar-nav me-auto">
					<li class="nav-item"><a class="nav-link"
						href="tcAdminController">Trang chủ</a></li>
					<li class="nav-item"><a class="nav-link" href="LoaiController">Quản
							lý loại</a></li>
					<li class="nav-item "><a class="nav-link "
						href="quanlySachController">Quản lý sách</a></li>
					<li class="nav-item"><a class="nav-link"
						href="XacNhanController">Xác nhận đơn hàng</a></li>
					<li class="nav-item active"><a class="nav-link text-white"
						href="HoaDonDaTTController">Hóa đơn đã thanh toán</a></li>
					<c:if test="${!empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link"
							href="dangxuatController">Đăng xuất</a></li>
					</c:if>
				</ul>
			</div>
		</div>
	</nav>
	<div class="container mt-5 mb-5">
		<div class="row justify-content-center">
			<div class="col-md-10">

				<div class="card card-custom">
					<div class="card-header bg-white py-3">
						<h3 class="text-primary mb-0 text-center fw-bold">
							<i class="fa-solid fa-file-invoice-dollar me-2"></i> HÓA ĐƠN ĐÃ
							THANH TOÁN
						</h3>
					</div>

					<div class="card-body p-0">
						<div class="table-responsive">
							<table class="table table-striped table-hover mb-0 align-middle">
								<thead class="table-header-custom">
									<tr>
										<th scope="col" class="py-3 ps-4">Mã HĐ</th>
										<th scope="col" class="py-3">Mã KH</th>
										<th scope="col" class="py-3">Họ và Tên Khách Hàng</th>
										<th scope="col" class="py-3">Ngày Mua</th>
										<th scope="col" class="py-3 text-center">Trạng Thái</th>
									</tr>
								</thead>
								<tbody>
									<c:if test="${empty dsHoaDon}">
										<tr>
											<td colspan="5" class="text-center py-4 text-muted"><i
												class="fa-regular fa-folder-open fa-2x mb-2"></i><br>
												Không có dữ liệu hóa đơn nào.</td>
										</tr>
									</c:if>

									<c:forEach items="${dsHoaDon}" var="hd">
										<tr>
											<td class="ps-4 fw-bold">#${hd.maHoaDon}</td>
											<td>${hd.maKhachHang}</td>
											<td class="fw-semibold text-primary">${hd.hoTen}</td>
											<td><fmt:formatDate value="${hd.ngayMua}"
													pattern="dd/MM/yyyy" /></td>
											<td class="text-center"><span class="status-badge">
													<i class="fa-solid fa-check-circle me-1"></i> Đã thanh toán
											</span></td>
										</tr>
									</c:forEach>
								</tbody>
							</table>
						</div>
					</div>

					<div class="card-footer bg-white text-end py-3">
						<small class="text-muted">Tổng số hóa đơn: <strong>${dsHoaDon.size()}</strong></small>
					</div>
				</div>

			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>