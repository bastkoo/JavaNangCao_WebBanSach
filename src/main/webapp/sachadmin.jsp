<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Thêm Sách Mới - Admin</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        background-color: #f4f7f6;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    .form-container {
        max-width: 800px;
        margin: 50px auto;
        background: white;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.1);
    }
    .form-title {
        color: #333;
        font-weight: 700;
        margin-bottom: 25px;
        border-bottom: 2px solid #007bff;
        padding-bottom: 10px;
        display: inline-block;
    }
    .btn-add {
        background-color: #28a745;
        border: none;
        padding: 12px 30px;
        font-weight: 600;
        transition: 0.3s;
    }
    .btn-add:hover {
        background-color: #218838;
        transform: translateY(-2px);
    }
    .form-label {
        font-weight: 600;
        color: #555;
    }
    .input-group-text {
        background-color: #f8f9fa;
    }
</style>
</head>
<body>

<div class="container">
    <div class="form-container">
        <h2 class="form-title">Thêm Sách Mới</h2>
        
        <form method="post" action="sachAdminController" enctype="multipart/form-data" class="row g-3">
            <div class="col-md-4">
                <label class="form-label">Mã sách</label>
                <input type="text" name="txtmasach" class="form-control" placeholder="Ví dụ: S001" required>
            </div>
            <div class="col-md-8">
                <label class="form-label">Tên sách</label>
                <input type="text" name="txttensach" class="form-control" placeholder="Nhập tên sách..." required>
            </div>

            <div class="col-md-6">
                <label class="form-label">Tác giả</label>
                <input type="text" name="txttacgia" class="form-control" placeholder="Tên tác giả">
            </div>
            <div class="col-md-6">
                <label class="form-label">Mã loại</label>
                <input type="text" name="txtmaloai" class="form-control" placeholder="Nhập mã loại">
            </div>

            <div class="col-md-4">
                <label class="form-label">Giá bán</label>
                <div class="input-group">
                    <input type="number" name="txtgia" class="form-control" value="0">
                    <span class="input-group-text">₫</span>
                </div>
            </div>
            <div class="col-md-4">
                <label class="form-label">Số lượng</label>
                <input type="number" name="txtsoluong" class="form-control" value="0">
            </div>
            <div class="col-md-4">
                <label class="form-label">Số tập</label>
                <input type="number" name="txtsotap" class="form-control" value="1">
            </div>

            <div class="col-md-6">
                <label class="form-label">Ngày nhập</label>
                <input type="date" name="txtngaynhap" class="form-control">
            </div>
            <div class="col-md-6">
                <label class="form-label">Ảnh bìa sách</label>
                <input type="file" name="txtfile" class="form-control">
            </div>

            <div class="col-12 mt-4 d-flex justify-content-between">
                <a href="quanlySachController" class="btn btn-outline-secondary px-4">Quay lại</a>
                <button type="submit" class="btn btn-primary btn-add text-white px-5">
                    Thêm sách vào hệ thống
                </button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>