<%@page import="modal.GioHang"%>
<%@page import="modal.giohangbo"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modal.sachbo"%>
<%@page import="modal.loaibo"%>
<%@page import="modal.Loai"%>
<%@page import="modal.Sach"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Giỏ hàng - Công ty Sách</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <style>
        body { background-color: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        /* Sidebar tinh tế hơn */
        .sidebar-card { border: none; border-radius: 12px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        .sidebar-title { font-weight: bold; padding: 15px; border-bottom: 1px solid #eee; color: #333; }
        .category-link { 
            display: block; padding: 12px 15px; text-decoration: none; color: #555; 
            transition: 0.3s; border-radius: 8px; margin: 5px 10px;
        }
        .category-link:hover { background-color: #e7f1ff; color: #0d6efd; padding-left: 20px; }

        /* Giỏ hàng chính */
        .cart-card { border: none; border-radius: 12px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); background: #fff; padding: 20px; }
        .cart-item { 
            display: flex; align-items: center; padding: 15px 0; border-bottom: 1px solid #f0f0f0; 
            transition: background 0.2s;
        }
        .cart-item:hover { background-color: #fafafa; }
        .img-gh { width: 80px; height: 110px; object-fit: cover; border-radius: 6px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        
        .item-info { flex: 1; padding-left: 20px; }
        .item-name { font-weight: 600; font-size: 1.1rem; color: #222; margin-bottom: 5px; }
        .item-price { color: #dc3545; font-weight: bold; }
        
        .qty-input { width: 60px; text-align: center; border-radius: 5px; border: 1px solid #ddd; padding: 2px; }
        
        /* Nút bấm */
        .btn-update { color: #0d6efd; border: 1px solid #0d6efd; background: transparent; padding: 2px 10px; border-radius: 5px; font-size: 0.85rem; }
        .btn-update:hover { background: #0d6efd; color: #fff; }
        .btn-remove { color: #dc3545; border: 1px solid #dc3545; background: transparent; padding: 2px 10px; border-radius: 5px; font-size: 0.85rem; }
        .btn-remove:hover { background: #dc3545; color: #fff; }
        
        .summary-box { background: #f9f9f9; padding: 20px; border-radius: 10px; margin-top: 20px; }
        .total-price { font-size: 1.5rem; color: #dc3545; font-weight: 800; }
        
        .sticky-sidebar { position: sticky; top: 20px; }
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
                    </c:if>
                    <c:if test="${!empty sessionScope.un}">
                        <li class="nav-item"><a class="nav-link" href="dangxuatController">Đăng xuất</a></li>
                        <li class="nav-item"><a class="nav-link text-info">Xin chào: ${un.hoten}</a></li>
                    </c:if>
                </ul>
                <form class="d-flex" action="tcController">
                    <input class="form-control me-2" type="text" placeholder="Tìm kiếm sách..." name="txttk">
                    <button class="btn btn-primary" type="submit">Tìm</button>
                </form>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row">
            <div class="col-lg-3 d-none d-lg-block">
                <div class="card sidebar-card sticky-sidebar">
                    <div class="sidebar-title"><i class="fa-solid fa-list me-2"></i> DANH MỤC</div>
                    <div class="py-2">
                        <c:forEach var="L" items="${ds}">
                            <a href="tcController?ml=${L.maLoai}" class="category-link">
                                ${L.tenLoai}
                            </a>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <div class="col-lg-9 col-md-12">
                <div class="cart-card">
                    <h4 class="mb-4"><i class="fa-solid fa-cart-shopping me-2 text-primary"></i> GIỎ HÀNG CỦA BẠN</h4>
                    <hr>

                    <c:choose>
                        <c:when test="${empty gh}">
                            <div class="text-center py-5">
                                <img src="https://cdn-icons-png.flaticon.com/512/11329/11329060.png" width="100" class="mb-3" style="opacity: 0.5;">
                                <p class="text-muted">Giỏ hàng của bạn hiện đang trống.</p>
                                <a href="tcController" class="btn btn-outline-primary mt-2">Tiếp tục mua sắm</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <form action="suaxoaController" method="post">
                                <c:forEach var="x" items="${gh}">
                                    <div class="cart-item">
                                        <div class="px-3">
                                            <input type="checkbox" class="form-check-input" value="${x.maSach}" name="cxoa">
                                        </div>
                                        
                                        <img src="${x.anh}" class="img-gh" alt="${x.tenSach}">

                                        <div class="item-info">
                                            <div class="item-name">${x.tenSach}</div>
                                            <div class="mb-2">
                                                <span class="text-muted small">Đơn giá:</span> 
                                                <span class="item-price">${x.gia} đ</span>
                                            </div>
                                            
                                            <div class="d-flex align-items-center flex-wrap gap-3">
                                                <div class="d-flex align-items-center">
                                                    <input type="hidden" name="ms" value="${x.maSach}">
                                                    <input type="number" name="${x.maSach}" value="${x.soLuong}" class="qty-input me-2" min="1">
                                                    <span class="fw-bold text-dark">= ${x.thanhTien} đ</span>
                                                </div>
                                                
                                                <div class="btn-group">
                                                    <button type="submit" name="capnhat" value="${x.maSach}" class="btn-update me-2">
                                                        <i class="fa-solid fa-rotate"></i> Cập nhật
                                                    </button>
                                                    <button type="submit" name="tralai" value="${x.maSach}" class="btn-remove">
                                                        <i class="fa-solid fa-trash-can"></i> Xóa
                                                    </button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>

                                <div class="mt-4 d-flex justify-content-between">
                                    <button type="submit" name="xoachon" class="btn btn-outline-danger btn-sm">
                                        <i class="fa-solid fa-square-minus me-1"></i> Xóa mục đã chọn
                                    </button>
                                </div>

                                <div class="summary-box text-end">
                                    <p class="mb-1 text-muted">Tổng số tiền cần thanh toán:</p>
                                    <h2 class="total-price mb-3">${tt} VNĐ</h2>
                                    <button type="submit" name="thanhtoan" value="thanhtoan" class="btn btn-danger btn-lg px-5 shadow-sm">
                                        <i class="fa-solid fa-credit-card me-2"></i> TIẾN HÀNH THANH TOÁN
                                    </button>
                                </div>
                            </form>

                            <form action="GioHangController" method="post" class="mt-4 d-flex gap-2 justify-content-center">
                                <button type="submit" name="tralaiall" class="btn btn-light text-muted border">
                                    <i class="fa-solid fa-eraser me-1"></i> Xóa hết giỏ hàng
                                </button>
                                <button type="submit" name="tieptuc" class="btn btn-light text-primary border">
                                    <i class="fa-solid fa-arrow-left me-1"></i> Tiếp tục mua hàng
                                </button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <footer class="mt-5 py-4 text-center text-muted border-top">
        &copy; 2024 Công Ty Sách - Chất lượng và Tri thức
    </footer>
</body>
</html>