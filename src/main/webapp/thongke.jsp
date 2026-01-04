<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Thống kê</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
    body {
        background: #f8f9fa;
    }
    .sidebar {
        width: 220px;
        min-height: 100vh;
        background: #ffffff;
        border-right: 1px solid #ddd;
        padding-top: 30px;
    }
    .sidebar a {
        display: block;
        padding: 12px 20px;
        font-size: 18px;
        color: #000;
        text-decoration: none;
    }
    .sidebar a.active {
        font-weight: bold;
        text-decoration: underline;
    }
    .sidebar a:hover {
        background: #f1f1f1;
    }
    .content {
        margin-left: 230px;
        padding: 30px;
    }
</style>
</head>

<body>

<!-- NAVBAR -->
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
					<li class="nav-item"><a class="nav-link" href="XacNhanController">Xác nhận đơn hàng</a></li>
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

<div class="d-flex">

    <!-- MAIN CONTENT -->
    <div class="content">
        <h3 class="mb-4">📊 Thống kê hệ thống</h3>

        <div class="card p-4 shadow-sm">

            <p class="fs-5">- Tổng số sách là: <strong>${tongSach}</strong></p>
            <p class="fs-5">- Tổng số loại là: <strong>${tongLoai}</strong></p>

            <p class="fs-5 mb-2">- Số sách theo từng loại:</p>
            <ul class="fs-5">
                <c:forEach var="l" items="${dsLoai}">
                    <li>+ ${l.tenloai}: ${l.sosach}</li>
                </c:forEach>
            </ul>

        </div>
    </div>

</div>

</body>
</html>
