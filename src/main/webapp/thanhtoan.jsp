<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thanh toán đơn hàng</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        .qr-box {
            width: 200px;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 10px;
            background: #fff;
        }
        .qr-img {
            width: 100%;
            border-radius: 10px;
        }
        .table-img {
            width: 70px;
            height: auto;
            border-radius: 5px;
        }
        .small-title {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 20px;
        }
        .confirm-btn {
            width: 250px;
            font-size: 1.1rem;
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
<div class="container mt-4">

    <h2 class="text-center mb-4">Thanh toán đơn hàng</h2>

    <div class="row justify-content-center">

        <!-- BẢNG SẢN PHẨM -->
        <div class="col-md-8">
            <h5 class="small-title">Danh sách sản phẩm</h5>

            <div class="table-responsive">
                <table class="table table-striped table-hover align-middle">
                    <thead class="table-dark">
                    <tr>
                    	<th>Mã hóa đơn</th>
                        <th>Ảnh</th>
                        <th>Tên sách</th>
                        <th>Số lượng</th>
                        <th>Thành tiền</th>
                        <th>Trạng thái</th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:forEach var="item" items="${dstt}">
                        <tr>
                        	<td>#${item.maHoaDon}</td>
                            <td><img src="${item.anh}" class="table-img"></td>
                            <td class="fw-bold">${item.tenSach}</td>
                            <td>${item.soLuongMua}</td>
                            <td>${item.thanhTien}₫</td>
                            <td>
                                <span class="badge bg-${item.daMua ? 'success' : 'danger'}">
                                    ${item.daMua ? 'Đã thanh toán' : 'Chưa thanh toán'}
                                </span>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <c:if test="${empty dstt}">
                <div class="alert alert-info text-center mt-3">
                    Không có sản phẩm nào cần thanh toán.
                </div>
            </c:if>
        </div>

        <!-- QR THANH TOÁN -->
        <div class="col-md-4 text-center">
            <h5 class="small-title">Quét mã QR để thanh toán</h5>

            <div class="qr-box m-auto">
                <img src="images/qr.png" alt="QR thanh toán" class="qr-img">
            </div>

            <p class="mt-2 text-muted">Vui lòng quét mã để thanh toán đơn hàng. Nhập mã hóa đơn trong đơn hàng của bạn.
             </p>
        </div>

    </div>

    <!-- NÚT XÁC NHẬN ĐÃ THANH TOÁN -->
    <div class="text-center mt-4">
        <form action="thanhtoanController" method="post">
            <button class="btn btn-success confirm-btn" type="submit" name="btnxn" value="xn">
                ✔ Xác nhận đã thanh toán
            </button>
        </form>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
