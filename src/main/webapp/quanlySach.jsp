<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modal.sachbo"%>
<%@page import="modal.loaibo"%>
<%@page import="modal.Loai"%>
<%@page import="modal.Sach"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Quản lý Sách - Admin</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<style>
/* ===== Sidebar danh mục bên phải ===== */
.sidebar-title {
	font-size: 1.2rem;
	font-weight: bold;
	margin-bottom: 15px;
	padding-bottom: 5px;
	border-bottom: 2px solid #007bff;
}

.sidebar a {
	display: block;
	width: 100%;
	padding: 10px 15px;
	margin-bottom: 8px;
	background-color: #f8f9fa;
	border-radius: 8px;
	color: #333;
	text-decoration: none;
	font-weight: 500;
	transition: 0.2s;
	border-left: 4px solid transparent;
}

.sidebar a:hover {
	background-color: #e9ecef;
	border-left: 4px solid #007bff;
	color: #007bff;
}

.sidebar a.active-category {
	background-color: #007bff;
	color: white;
}

/* Hình sách trong bảng */
.table-img {
	width: 60px;
	height: 80px;
	object-fit: cover;
	border-radius: 4px;
	border: 1px solid #ddd;
}

/* Pagination */
.pagination {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 6px;
	margin: 25px 0;
}

.pagination a {
	padding: 8px 14px;
	border: 1px solid #dee2e6;
	border-radius: 5px;
	text-decoration: none;
	color: #007bff;
}

.pagination a.active {
	background-color: #007bff;
	color: white;
	border-color: #007bff;
}

/* Tinh chỉnh bảng */
.table th {
	text-wrap: nowrap;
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
					<li class="nav-item"><a class="nav-link" href="LoaiController">Quản lý loại</a></li>
					<li class="nav-item active"><a class="nav-link text-white" href="quanlySachController">Quản lý sách</a></li>
					<li class="nav-item"><a class="nav-link" href="XacNhanController">Xác nhận đơn hàng</a></li>
					<li class="nav-item"><a class="nav-link" href="HoaDonDaTTController">Hóa đơn đã thanh toán</a></li>
					<c:if test="${!empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link"
							href="dangxuatController">Đăng xuất</a></li>
					</c:if>
				</ul>
				<form class="d-flex" action="quanlySachController">
					<input class="form-control me-2" type="text" placeholder="Tìm kiếm sách..." name="txttk" value="${key}">
					<button class="btn btn-primary" type="submit">Search</button>
				</form>
			</div>
		</div>
	</nav>

	<div class="container-fluid mt-4 px-4">
		<div class="row">
			<div class="col-lg-3 col-md-4 col-12">
				<div class="sidebar bg-white shadow-sm p-3 rounded">
					<div class="sidebar-title">Danh mục loại</div>
					<a href="quanlySachController" class="${empty ml ? 'active-category' : ''}">Tất cả sản phẩm</a>
					<c:forEach var="L" items="${dsloai}">
						<a href="?ml=${L.maLoai}" class="${ml == L.maLoai ? 'active-category' : ''}">
							${L.tenLoai}
						</a>
					</c:forEach>
				</div>
				
				
			</div>
			
			<div class="col-lg-9 col-md-8 col-12">
				<div class="d-flex justify-content-between align-items-center mb-3">
					<h2>Tất cả sách</h2>
					<a href="sachAdminController" class="btn btn-success">+ Thêm sách mới</a>
				</div>

				<div class="table-responsive bg-white shadow-sm p-3 rounded">
					<table class="table table-hover align-middle">
						<thead class="table-light">
							<tr>
								<th>Mã</th>
								<th>Ảnh</th>
								<th>Tên sách</th>
								<th>Số lượng</th>
								<th>Giá</th>
								<th>Tác giả</th>
								<th>Thao tác</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="item" items="${dssach}">
								<tr>
									<td>#${item.maSach}</td>
									<td><img src="${item.anh}" alt="${item.tenSach}" class="table-img"></td>
									<td>
										<div class="fw-bold">${item.tenSach}</div>
										<small class="text-muted">Số tập: ${item.soTap}</small>
									</td>
									<td>
									<form action="suaSLSachController" style="display: flex;">
										<input type="hidden" name="masach" value="${item.maSach }">
										<input name = "txtsl" type="number" value="${item.soLuong }" style="width: 50px; margin-right:5px;">
										<button type="submit" name="btn" value="btn" class="btn btn-outline-primary">Sửa</button>
									</form>
									</td>
									<td class="text-danger fw-bold">
										<fmt:formatNumber value="${item.gia}" type="currency" currencySymbol="₫" />
									</td>
									<td>${item.tacGia}</td>
									<td>
										<div class="btn-group btn-group-sm">
											<a href="XoaSachController?ms=${item.maSach }&anh=${item.anh}" class="btn btn-outline-danger" onclick="return confirm('Xác nhận xóa?')">Xóa</a>
										</div>
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>

				<div class="pagination">
					<c:forEach var="i" begin="1" end="${soTrangTC}" step="1">
						<c:url var="pageUrl" value="">
							<c:param name="page" value="${i}" />
							<c:if test="${!empty ml}"><c:param name="ml" value="${ml}" /></c:if>
							<c:if test="${!empty key}"><c:param name="txttk" value="${key}" /></c:if>
						</c:url>
						<a href="${pageUrl}" class="${i == page ? 'active' : ''}">${i}</a>
					</c:forEach>
				</div>
			</div>

			

		</div>
	</div>
</body>
</html>