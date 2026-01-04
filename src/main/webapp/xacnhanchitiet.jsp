<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Chi tiết xác nhận thanh toán</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Nunito', sans-serif;
        background-color: #f0f2f5;
    }

    /* --- Navbar Styles --- */
    .navbar {
        background: linear-gradient(to right, #212529, #343a40) !important;
        padding-top: 0.8rem;
        padding-bottom: 0.8rem;
    }
    .nav-link {
        transition: color 0.3s ease;
    }
    .nav-link:hover {
        color: #ffc107 !important;
    }

    /* --- Card & Content Styles --- */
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
        background: linear-gradient(135deg, #198754 0%, #157347 100%); /* Màu xanh lá đậm cho trang chi tiết */
        color: white;
        padding: 20px 25px;
    }

    /* --- Table Styles --- */
    .table thead th {
        background-color: transparent;
        color: white;
        font-weight: 600;
        border: none;
        text-transform: uppercase;
        font-size: 0.85rem;
        padding: 15px;
    }

    .table tbody tr:hover {
        background-color: #f8f9fa;
        transform: scale(1.001);
        box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        z-index: 1;
        position: relative;
        transition: all 0.2s;
    }

    .table tbody td {
        vertical-align: middle;
        padding: 12px 15px;
        color: #555;
    }

    /* --- Elements Styles --- */
    .book-title {
        color: #0d6efd;
        font-weight: 600;
    }
    
    .price-tag {
        font-family: 'Consolas', monospace;
        font-weight: bold;
    }

    .status-badge {
        background-color: #fff3cd;
        color: #856404;
        padding: 5px 10px;
        border-radius: 20px;
        font-size: 0.8rem;
        font-weight: 700;
        border: 1px solid #ffeeba;
    }

    .id-badge {
        background-color: #e9ecef;
        padding: 4px 8px;
        border-radius: 6px;
        font-size: 0.85rem;
        font-weight: 600;
        color: #495057;
    }
</style>
</head>

<body>

    <nav class="navbar navbar-expand-sm navbar-dark bg-dark shadow-sm sticky-top">
        <div class="container-fluid container-lg">
            <a class="navbar-brand fw-bold" href="#"><i class="fa-solid fa-book-open me-2"></i>ADMIN BOOKSTORE</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mynavbar">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="mynavbar">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="tcAdminController">Trang chủ</a></li>
                    <li class="nav-item"><a class="nav-link" href="LoaiController">Quản lý loại</a></li>
                    <li class="nav-item"><a class="nav-link" href="quanlySachController">Quản lý sách</a></li>
                    <li class="nav-item active"><a class="nav-link text-white fw-bold" href="XacNhanController">
                        <i class="fa-regular fa-circle-check me-1"></i>Xác nhận đơn hàng
                    </a></li>
                    <li class="nav-item"><a class="nav-link" href="HoaDonDaTTController">Hóa đơn đã TT</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container main-container">
        <div class="row justify-content-center">
            <div class="col-12">
                
                <div class="card card-custom">
                    <div class="card-header-custom d-flex justify-content-between align-items-center">
                        <div>
                            <h4 class="mb-1 fw-bold"><i class="fa-solid fa-file-invoice me-2"></i>Chi Tiết Đơn Hàng Cần Xác Nhận</h4>
                            <p class="mb-0 opacity-75 small">Duyệt từng cuốn sách trong đơn hàng</p>
                        </div>
                        <a href="XacNhanController" class="btn btn-outline-light btn-sm">
                            <i class="fa-solid fa-arrow-left me-1"></i> Quay lại
                        </a>
                    </div>

                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table class="table mb-0">
                                <thead class="card-header-custom">
                                    <tr>
                                        <th>Mã HĐ</th>
                                        <th>Mã CTHD</th>
                                        <th>Người mua</th>
                                        <th style="width: 25%;">Tên sách</th>
                                        <th class="text-center">SL</th>
                                        <th class="text-end">Đơn giá</th>
                                        <th class="text-end">Thành tiền</th>
                                        <th class="text-center">Trạng thái</th>
                                        <th class="text-center">Thao tác</th>
                                    </tr>
                                </thead>

                                <tbody>
                                    <c:forEach var="item" items="${dsXacNhan}">
                                        <tr>
                                            <td><span class="id-badge">#${item.maHoaDon}</span></td>
                                            
                                            <td class="text-muted small">${item.maChiTietHD}</td>
                                            
                                            <td>
                                                <div class="d-flex align-items-center">
                                                    <i class="fa-regular fa-circle-user me-2 text-secondary"></i>
                                                    <span class="fw-bold text-dark">${item.hoTen}</span>
                                                </div>
                                            </td>
                                            
                                            <td>
                                                <div class="book-title">
                                                    <i class="fa-solid fa-book me-2 opacity-50"></i>${item.tenSach}
                                                </div>
                                            </td>
                                            
                                            <td class="text-center">
                                                <span class="badge bg-secondary rounded-pill">${item.soLuongMua}</span>
                                            </td>
                                            
                                            <td class="text-end text-muted">
                                                <fmt:formatNumber value="${item.gia}" type="number" />₫
                                            </td>
                                            
                                            <td class="text-end price-tag text-danger">
                                                <fmt:formatNumber value="${item.thanhTien}" type="number" />₫
                                            </td>

                                            <td class="text-center">
                                                <span class="status-badge">
                                                    <i class="fa-solid fa-clock me-1"></i>Chờ duyệt
                                                </span>
                                            </td>

                                            <td class="text-center">
                                                <form action="XacNhanCTController" method="post">
                                                    <input type="hidden" name="maCTHD" value="${item.maChiTietHD}">
                                                    <input type="hidden" name="maHD" value="${item.maHoaDon}">
                                                    <button class="btn btn-success btn-sm shadow-sm" name="btnxn"
                                                        value="btnxn" type="submit" title="Xác nhận mục này">
                                                        <i class="fa-solid fa-check"></i>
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
                                <i class="fa-regular fa-circle-check fa-4x text-success mb-3 opacity-50"></i>
                                <h5 class="text-muted">Không có chi tiết đơn hàng nào cần xác nhận.</h5>
                            </div>
                        </c:if>
                    </div>
                </div>
                
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>