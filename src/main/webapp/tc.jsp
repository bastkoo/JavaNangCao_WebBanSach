<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modal.sachbo"%>
<%@page import="modal.loaibo"%>
<%@page import="modal.Loai"%>
<%@page import="modal.Sach"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Trang Chủ Công Ty Sách</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<style>
    body {
        background-color: #f4f6f9;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    /* ===== Sidebar Danh Mục ===== */
    .sidebar-container {
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0,0,0,0.05);
    }
    .sidebar-header {
        background: #343a40;
        color: white;
        padding: 15px;
        font-weight: bold;
        text-transform: uppercase;
        font-size: 0.9rem;
    }
    .sidebar-item {
        padding: 12px 20px;
        border-bottom: 1px solid #eee;
        display: block;
        text-decoration: none;
        color: #495057;
        transition: all 0.3s;
        font-weight: 500;
    }
    .sidebar-item:hover {
        background-color: #e9ecef;
        color: #007bff;
        padding-left: 25px;
    }
    .sidebar-item.active {
        background-color: #007bff;
        color: white;
    }

    /* ===== Book Card ===== */
    .book-card {
        border: none;
        border-radius: 12px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        background: white;
        height: 100%;
        display: flex;
        flex-direction: column;
        overflow: hidden;
        box-shadow: 0 2px 8px rgba(0,0,0,0.06);
    }
    .book-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 12px 24px rgba(0,0,0,0.12);
    }
    .img-wrapper {
        height: 250px;
        padding: 15px;
        background: #f8f9fa;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .book-img {
        max-height: 100%;
        max-width: 100%;
        object-fit: contain;
        transition: transform 0.3s;
    }
    .book-card:hover .book-img {
        transform: scale(1.05);
    }
    .card-body {
        padding: 15px;
        display: flex;
        flex-direction: column;
        flex-grow: 1;
    }
    .book-title {
        font-size: 1rem;
        font-weight: 600;
        margin-bottom: 5px;
        color: #212529;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
        height: 2.8rem;
    }
    .book-author {
        font-size: 0.85rem;
        color: #6c757d;
        margin-bottom: 10px;
    }
    .book-price {
        color: #d9534f;
        font-weight: bold;
        font-size: 1.1rem;
        margin-top: auto;
    }
    .btn-buy {
        background-color: #007bff;
        color: white;
        border-radius: 8px;
        padding: 8px;
        margin-top: 10px;
        text-decoration: none;
        font-weight: 500;
        transition: 0.3s;
        text-align: center;
    }
    .btn-buy:hover {
        background-color: #0056b3;
        color: white;
    }

    /* ===== Pagination ===== */
    .pagination-container {
        margin: 40px 0;
    }
    .page-link-custom {
        padding: 8px 16px;
        margin: 0 4px;
        border-radius: 8px !important;
        border: 1px solid #dee2e6;
        color: #007bff;
        text-decoration: none;
        transition: 0.3s;
        background: white;
    }
    .page-link-custom.active {
        background: #007bff;
        color: white;
        border-color: #007bff;
    }
    .page-link-custom:hover:not(.active) {
        background: #e9ecef;
    }
</style>
</head>
<body>

	<nav class="navbar navbar-expand-sm navbar-dark bg-dark">
		<div class="container-fluid">
			<a class="navbar-brand" href="javascript:void(0)">Công ty sách</a>
			<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mynavbar">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="mynavbar">
				<ul class="navbar-nav me-auto">
					<li class="nav-item"><a class="nav-link" href="tcController">Trang chủ</a></li>
					<li class="nav-item"><a class="nav-link" href="GioHangController">Giỏ hàng</a></li>
					<li class="nav-item"><a class="nav-link" href="thanhtoanController">Thanh toán</a></li>
					<li class="nav-item"><a class="nav-link" href="lichsuController">Lịch sử mua hàng</a></li>
					<c:if test="${empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link" href="dangnhapController">Đăng nhập</a></li>
						<li class="nav-item"><a class="nav-link" href="dangkyController">Đăng ký</a></li>
					</c:if>
					<c:if test="${!empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link" href="dangxuatController">Đăng xuất</a></li>
						<li class="nav-item"><a class="nav-link text-info">Xin chào: ${un.hoten}</a></li>
					</c:if>
				</ul>
				<form class="d-flex" action="tcController">
					<input class="form-control me-2" type="text" placeholder="Tìm tên sách, tác giả..." name="txttk">
					<button class="btn btn-primary" type="submit">Tìm</button>
				</form>
			</div>
		</div>
	</nav>

	<div class="container mt-4">
		<div class="row">
			<div class="col-lg-3 col-md-4 mb-4">
				<div class="sidebar-container">
					<div class="sidebar-header">
						<i class="fas fa-list-ul me-2"></i> Danh mục sách
					</div>
					<c:forEach var="L" items="${dsloai}">
						<a href="tcController?ml=${L.maLoai}" 
						   class="sidebar-item ${param.ml == L.maLoai ? 'active' : ''}">
							${L.tenLoai}
						</a>
					</c:forEach>
				</div>
			</div>

			<div class="col-lg-9 col-md-8">
				<div class="d-flex justify-content-between align-items-center mb-4">
					<h4 class="fw-bold text-dark">
						<c:choose>
							<c:when test="${!empty param.ml}">
								Loại sách: <span class="text-primary">${param.ml}</span>
							</c:when>
							<c:when test="${!empty key}">
								Kết quả tìm kiếm cho: "${key}"
							</c:when>
							<c:otherwise>Tất cả sách</c:otherwise>
						</c:choose>
					</h4>
					<span class="text-muted small">Trang ${page != null ? page : 1}</span>
				</div>

				<div class="row g-4">
					<c:forEach var="x" items="${dssach}">
						<div class="col-xl-3 col-lg-4 col-sm-6">
							<div class="book-card">
								<div class="img-wrapper">
									<img src="${x.anh}" class="book-img" alt="${x.tenSach}">
								</div>
								<div class="card-body">
									<div class="book-title" title="${x.tenSach}">${x.tenSach}</div>
									<div class="book-author"><i class="far fa-user me-1"></i> ${x.tacGia}</div>
									<div class="book-price">
										<fmt:formatNumber value="${x.gia}" type="number"/> đ
									</div>
									<a href="themController?ms=${x.maSach}&ts=${x.tenSach}&gia=${x.gia}" class="btn-buy">
										<i class="fas fa-cart-plus me-1"></i> Mua ngay
									</a>
								</div>
							</div>
						</div>
					</c:forEach>
				</div>

				<div class="d-flex justify-content-center pagination-container">
					<c:forEach var="i" begin="1" end="${soTrangTC}" step="1">
						<c:url var="pageUrl" value="tcController">
							<c:param name="page" value="${i}"/>
							<c:if test="${!empty ml}"><c:param name="ml" value="${ml}"/></c:if>
							<c:if test="${!empty key}"><c:param name="txttk" value="${key}"/></c:if>
						</c:url>
						<a href="${pageUrl}" class="page-link-custom ${i == (page != null ? page : 1) ? 'active' : ''}">
							${i}
						</a>
					</c:forEach>
				</div>
			</div>
		</div>
	</div>

	<footer class="bg-dark text-white text-center py-4 mt-5">
		<p class="mb-0">&copy; 2024 Công Ty Sách. Kiến thức là sức mạnh.</p>
	</footer>
</body>
</html>