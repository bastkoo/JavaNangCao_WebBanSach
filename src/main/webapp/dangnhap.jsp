<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html>
<head>
<title>Bootstrap Example</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</head>

<body>
	<!-- Thanh Navbar -->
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

					
				</ul>

			</div>
		</div>
	</nav>

	<!-- Khu vực nội dung -->
	<div class="container py-5">
		<div class="row justify-content-center">

			<!-- Form đăng nhập -->
			<div class="col-sm-6">
				<div class="card shadow-lg border-0">
					<div class="card-body p-4">
						<h3 class="text-center text-primary mb-4">Đăng nhập tài khoản</h3>

						<form action="dangnhapController" method="post">
							<div class="mb-3">
								<label for="username" class="form-label">Tên đăng nhập</label> <input
									type="text" class="form-control" id="username" name="txtun"
									placeholder="Nhập tên đăng nhập" required>
							</div>
							<div class="mb-3">
								<label for="password" class="form-label">Mật khẩu</label> <input
									type="password" class="form-control" id="password"
									name="txtpass" placeholder="Nhập mật khẩu" required>
							</div>
							<c:if test="${sessionScope.slDN>3 }">
							<center>
								<img src="simpleCaptcha.jpg" />
									<input type="text" name="answer" required /><br> 
							</center>
							</c:if>
							<div class="d-grid" style="margin-top:10px">
								<button type="submit" class="btn btn-primary btn-lg">Đăng
									nhập</button>
							</div>
			
						</form>

						<%
						String err = (String) request.getAttribute("err");
						if (err != null) {
						%>
						<div class="alert alert-danger mt-3 text-center"><%=err%></div>
						<%
						}
						%>

						<div class="text-center mt-3">
							<p class="text-muted">
								Chưa có tài khoản? <a href="dangkyController"
									class="text-decoration-none">Đăng ký ngay</a>
							</p>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>
