<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Loại Sản Phẩm</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
    <style>
        /* 1. Thiết lập cơ bản */
        :root {
            --primary-color: #4a90e2;
            --success-color: #2ecc71;
            --danger-color: #e74c3c;
            --text-color: #333;
            --bg-color: #f4f6f9;
            --card-bg: #ffffff;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--bg-color);
            color: var(--text-color);
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
            margin: 0;
            
        }

        /* 2. Container chính dạng Card */
        .container {
            background-color: var(--card-bg);
            width: 100%;
            max-width: 800px;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            margin-top: 20px;
        }

        h3 {
            text-align: center;
            color: #2c3e50;
            font-size: 24px;
            margin-bottom: 30px;
            text-transform: uppercase;
            letter-spacing: 1px;
            border-bottom: 2px solid var(--primary-color);
            display: inline-block;
            padding-bottom: 10px;
            /* Căn giữa tiêu đề so với container */
            position: relative;
            left: 50%;
            transform: translateX(-50%);
        }

        /* 3. Form nhập liệu */
        .form-group {
            margin-bottom: 20px;
        }

        /* Thay thế table layout cũ bằng flexbox/block để hiện đại hơn */
        .input-group {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
        }

        .input-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        label {
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 14px;
            color: #555;
        }

        input[type="text"] {
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
            transition: all 0.3s ease;
            outline: none;
        }

        input[type="text"]:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.15);
        }

        .btn-group {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 20px;
        }

        input[type="submit"] {
            padding: 10px 30px;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s, opacity 0.2s;
            color: white;
        }

        input[type="submit"]:active {
            transform: scale(0.98);
        }

        .btn-add { background-color: var(--success-color); }
        .btn-update { background-color: var(--primary-color); }
        
        input[type="submit"]:hover { opacity: 0.9; }

        hr {
            border: 0;
            height: 1px;
            background: #eee;
            margin: 30px 0;
        }

        /* 4. Bảng dữ liệu */
        table.data-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
            overflow: hidden;
            border-radius: 8px;
            box-shadow: 0 0 0 1px #eee;
        }

        .data-table th, .data-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        .data-table th {
            background-color: #34495e;
            color: white;
            font-weight: 500;
            text-transform: uppercase;
            font-size: 13px;
        }

        .data-table tr:last-child td {
            border-bottom: none;
        }

        .data-table tr:hover {
            background-color: #f8f9fa;
        }

        /* 5. Nút thao tác trong bảng */
        .action-link {
            text-decoration: none;
            font-size: 14px;
            padding: 6px 12px;
            border-radius: 4px;
            transition: background 0.2s;
            display: inline-block;
        }

        .edit-link {
            color: var(--primary-color);
            background-color: rgba(74, 144, 226, 0.1);
            margin-right: 5px;
        }
        
        .edit-link:hover { background-color: var(--primary-color); color: white; }

        .delete-link {
            color: var(--danger-color);
            background-color: rgba(231, 76, 60, 0.1);
        }

        .delete-link:hover { background-color: var(--danger-color); color: white; }

        /* Empty state styling (optional) */
        .empty-message { text-align: center; color: #999; padding: 20px; }

    </style>
</head>
<body>
	<!-- Navbar -->
	<nav class="navbar navbar-expand-sm navbar-dark bg-dark shadow-sm">
		<div class="container-fluid">
			<a class="navbar-brand" href="#">ADMIN BOOKSTORE</a>
			<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mynavbar">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="mynavbar">
				<ul class="navbar-nav me-auto">
					<li class="nav-item"><a class="nav-link" href="tcAdminController">Trang chủ</a></li>
					<li class="nav-item"><a class="nav-link text-white" href="LoaiController">Quản lý loại</a></li>
					<li class="nav-item active"><a class="nav-link" href="quanlySachController">Quản lý sách</a></li>
					<li class="nav-item"><a class="nav-link" href="XacNhanController">Xác nhận đơn hàng</a></li>
					<li class="nav-item"><a class="nav-link" href="HoaDonDaTTController">Hóa đơn đã thanh toán</a></li>
					<c:if test="${!empty sessionScope.un}">
						<li class="nav-item"><a class="nav-link"
							href="dangxuatController">Đăng xuất</a></li>
					</c:if>
				</ul>
				<form class="d-flex" action="tcController">
					<input class="form-control me-2" type="text" placeholder="Tìm kiếm sách..." name="txttk" value="${key}">
					<button class="btn btn-primary" type="submit">Search</button>
				</form>
			</div>
		</div>
	</nav>
	
    <div class="container">
        <h3>Quản Lý Danh Mục Loại</h3>
        
        <form action="LoaiController" method="post">
            <div class="input-group">
                <div class="input-wrapper">
                    <label>Mã loại</label>
                    <input type="text" name="txtmaloai" value="${param.ml}" placeholder="Nhập mã loại..." required>
                </div>
                <div class="input-wrapper">
                    <label>Tên loại</label>
                    <input type="text" name="txttenloai" value="${param.tl}" placeholder="Nhập tên loại..." required>
                </div>
            </div>

            <div class="btn-group">
                <input type="submit" name="btnAdd" value="Thêm mới" class="btn-add">
                <input type="submit" name="btnUpdate" value="Cập nhật" class="btn-update">
            </div>
        </form>

        <hr>

        <table class="data-table">
            <thead>
                <tr>
                    <th width="20%">Mã Loại</th>
                    <th width="50%">Tên Loại</th>
                    <th width="30%">Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${dsloai}" var="l">
                    <tr>
                        <td>${l.maLoai}</td>
                        <td>${l.tenLoai}</td>
                        <td>
                         
                            
                            <a href="LoaiController?mlXoa=${l.maLoai}" 
                               onclick="return confirm('Bạn có chắc chắn muốn xóa loại: ${l.tenLoai}?');" 
                               class="action-link delete-link">
                               <i class="fas fa-trash-alt"></i> Xóa
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        
        <c:if test="${empty dsloai}">
            <div class="empty-message">Chưa có dữ liệu nào.</div>
        </c:if>
    </div>
</body>
</html>