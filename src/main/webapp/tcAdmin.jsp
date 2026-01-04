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
<title>Trang Chủ Công Ty Sách</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<style>
/* ===== Sidebar danh mục ===== */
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
}
.sidebar a:hover {
	background-color: #007bff;
	color: white;
}

/* Hình sách */
.col-sm-3__img {
	margin-top: 8px;
	padding: 4px;
	border: 1px solid black;
	width: 100%;
	height: auto;
	object-fit: cover;
}

/* Pagination */
.pagination {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 6px;
	margin: 25px 0;
	font-family: "Segoe UI", Arial, sans-serif;
}
.pagination a {
	display: inline-block;
	padding: 8px 14px;
	border: 1px solid #ccc;
	border-radius: 8px;
	text-decoration: none;
	color: #333;
	font-size: 15px;
	transition: all 0.2s ease;
	background-color: white;
	box-shadow: 0 1px 2px rgba(0,0,0,0.08);
}
.pagination a:hover {
	background-color: #007bff;
	color: white;
	border-color: #007bff;
	box-shadow: 0 2px 6px rgba(0,0,0,0.15);
}
.pagination a.active {
	background-color: #007bff;
	color: white;
	border-color: #007bff;
	font-weight: 600;
}

/* ===== Responsive ===== */
@media (max-width: 991.98px) { /* tablet */
	.col-lg-3 { flex: 0 0 33.333%; max-width: 33.333%; }
	.col-lg-9 { flex: 0 0 66.666%; max-width: 66.666%; }
	.col-lg-3.col-md-6 { flex: 0 0 50%; max-width: 50%; }
}
@media (max-width: 767.98px) { /* mobile */
	.col-lg-3, .col-lg-9 { flex: 0 0 100%; max-width: 100%; }
	.col-lg-3.col-md-6 { flex: 0 0 100%; max-width: 100%; }
}
</style>
</head>
<body>
	<!-- Navbar -->
	<nav class="navbar navbar-expand-sm navbar-dark bg-dark">
		<div class="container-fluid">
			<a class="navbar-brand" href="javascript:void(0)">Công ty sách</a>
			<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mynavbar">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="mynavbar">
				<ul class="navbar-nav me-auto">
					<li class="nav-item"><a class="nav-link" href="tcAdminController">Trang chủ</a></li>
					<li class="nav-item"><a class="nav-link" href="QuanlyLoaiController">Quản lý loại</a></li>
					<li class="nav-item"><a class="nav-link" href="QuanLySachController">Quản lý sách</a></li>
					<li class="nav-item"><a class="nav-link" href="XacNhanDonHangController">Xác nhận đơn hàng</a></li>
					<li class="nav-item"><a class="nav-link" href="HoaDonDaThanhToanController">Hóa đơn đã thanh toán</a></li>
					<c:if test="${empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link" href="dangnhapController">Đăng nhập</a></li>
						<li class="nav-item"><a class="nav-link" href="dangkyController">Đăng ký</a></li>
					</c:if>
					<c:if test="${!empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link" href="dangxuatController">Đăng xuất</a></li>
						<li class="nav-item"><a class="nav-link">Xin chào: ${un.hoten}</a></li>
					</c:if>
				</ul>
				<form class="d-flex" action="tcController">
					<input class="form-control me-2" type="text" placeholder="Search" name="txttk">
					<button class="btn btn-primary" type="submit">Search</button>
				</form>
			</div>
		</div>
	</nav>

	<!-- Main content -->
	<div class="container mt-3">
		<div class="row">
			<!-- Sidebar danh mục -->
			<div class="col-lg-3 col-md-4 col-12 sidebar">
				<c:forEach var="L" items="${dsloai}">
					<a href="tcController?ml=${L.maLoai}">${L.tenLoai}</a>
				</c:forEach>
			</div>

			<!-- Hiển thị sách -->
			<div class="col-lg-9 col-md-8 col-12">
				<h4>
				<c:choose>
					<c:when test="${!empty param.ml}">
						<c:out value="${param.ml}" />
					</c:when>
					<c:otherwise>
						Tất cả sách
					</c:otherwise>
				</c:choose>
				</h4>
				<div class="row">
					<c:forEach var="x" items="${dssach}">
						<div class="col-lg-3 col-md-6 col-12 text-center mb-3">
							<img src="${x.anh}" class="col-sm-3__img">
							<div class="mt-2">
								<c:out value="${x.tenSach}" /><br>
								<c:out value="${x.tacGia}" /><br>
								<c:out value="${x.gia}" /><br>
								<a href="themController?ms=${x.maSach}&ts=${x.tenSach}&gia=${x.gia}">
									<img src="https://minhkhai.com.vn/store/images/buynow.jpg" class="mt-1">
								</a>
							</div>
						</div>
					</c:forEach>
				</div>
			</div>
		</div>

		<!-- Pagination -->
		<div class="pagination">
			<c:forEach var="i" begin="1" end="${soTrangTC}" step="1">
				<c:choose>
					<c:when test="${i==page}">
						<c:choose>
							<c:when test="${!empty ml}">
								<a href="?page=${i}&ml=${ml}" class="active">${i}</a>
							</c:when>
							<c:when test="${!empty key}">
								<a href="?page=${i}&txttk=${key}" class="active">${i}</a>
							</c:when>
							<c:otherwise>
								<a href="?page=${i}" class="active">${i}</a>
							</c:otherwise>
						</c:choose>
					</c:when>
					<c:otherwise>
						<c:choose>
							<c:when test="${!empty ml}">
								<a href="?page=${i}&ml=${ml}">${i}</a>
							</c:when>
							<c:when test="${!empty key}">
								<a href="?page=${i}&txttk=${key}">${i}</a>
							</c:when>
							<c:otherwise>
								<a href="?page=${i}">${i}</a>
							</c:otherwise>
						</c:choose>
					</c:otherwise>
				</c:choose>
			</c:forEach>
		</div>
	</div>
</body>
</html>
