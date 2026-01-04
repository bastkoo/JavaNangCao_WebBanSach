<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!doctype html>
<html lang="vi">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Form đăng ký đẹp - Bootstrap</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body {
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
      font-family: Inter, system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial;
    }
    .register-card {
      width: 100%;
      max-width: 900px;
      border-radius: 18px;
      box-shadow: 0 10px 30px rgba(20,20,50,0.08);
      overflow: hidden;
    }
    .left-side {
      background: linear-gradient(180deg,#5ee7df 0%,#b490ca 100%);
      color: #fff;
      padding: 36px;
    }
    .brand-circle {
      width: 72px;
      height: 72px;
      border-radius: 50%;
      background: rgba(255,255,255,0.15);
      display:flex;align-items:center;justify-content:center;font-weight:700;font-size:22px;
      margin-bottom:18px;
    }
    .form-title { font-weight:700; }
    .small-muted { opacity:0.9 }
    .input-group .form-control:focus{box-shadow:none;border-color:#7b61ff}
    .btn-primary {
      background-image: linear-gradient(90deg,#7b61ff,#4ad0ff);
      border: none;
      box-shadow: 0 6px 18px rgba(123,97,255,0.18);
    }
  </style>
</head>
<body>
  <div class="card register-card">
    <div class="row g-0">
      <div class="col-md-5 left-side d-flex flex-column justify-content-center">
        <div class="p-4">
          <div class="brand-circle">SG</div>
          <h3 class="form-title">Tạo tài khoản</h3>
          <p class="small-muted">Nhanh chóng và an toàn. Điền thông tin bên cạnh để bắt đầu.</p>
        </div>
      </div>

      <div class="col-md-7">
        <div class="p-4 p-md-5">
          <form id="registerForm" class="needs-validation" action="dangkyController" method="post" novalidate>
            <div class="row g-3">
              <div class="col-12">
                <label for="fullName" class="form-label">Họ và tên</label>
                <input type="text" class="form-control form-control-lg" id="fullName" name="fullname" placeholder="Nguyễn Văn A" required>
                <div class="invalid-feedback">Vui lòng nhập họ tên.</div>
              </div>

              <div class="col-12">
                <label for="address" class="form-label">Địa chỉ</label>
                <input type="text" class="form-control" id="address" name="dc" placeholder="Số nhà, đường, quận, tỉnh" required>
                <div class="invalid-feedback">Vui lòng nhập địa chỉ.</div>
              </div>

              <div class="col-md-6">
                <label for="phone" class="form-label">Số điện thoại</label>
                <div class="input-group">
                  <span class="input-group-text">+84</span>
                  <input type="tel" name="sdt" class="form-control" id="phone" placeholder="9xxxxxxxx" pattern="[0-9]{8,12}" required>
                  <div class="invalid-feedback">Nhập số điện thoại hợp lệ (8-12 chữ số).</div>
                </div>
              </div>

              <div class="col-md-6">
                <label for="email" class="form-label">Email</label>
                <input type="email" class="form-control" id="email" placeholder="email@domain.com" name="email" required>
                <div class="invalid-feedback">Nhập địa chỉ email hợp lệ.</div>
              </div>

              <div class="col-md-6">
                <label for="username" class="form-label">Tài khoản (username)</label>
                <div class="input-group">
                  <span class="input-group-text"><i class="bi bi-person-fill"></i></span>
                  <input type="text" name="tk" class="form-control" id="username" placeholder="username" minlength="4" required>
                  <div class="invalid-feedback">Tài khoản cần ít nhất 4 ký tự.</div>
                </div>
              </div>

              <div class="col-md-6">
                <label for="password" class="form-label">Mật khẩu</label>
                <div class="input-group">
                  <input type="password" name ="mk" class="form-control" id="password" placeholder="Mật khẩu" minlength="6" required>
                  <button class="btn btn-outline-secondary" type="button" id="togglePass" title="Hiển thị/Ẩn mật khẩu"><i class="bi bi-eye"></i></button>
                  <div class="invalid-feedback">Mật khẩu cần ít nhất 6 ký tự.</div>
                </div>
              </div>

              <div class="col-md-12">
                <label for="confirmPassword" class="form-label">Nhập lại mật khẩu</label>
                <input type="password" class="form-control" id="confirmPassword" placeholder="Nhập lại mật khẩu" required>
                <div class="invalid-feedback" id="confirmFeedback">Mật khẩu không khớp.</div>
              </div>

              

              <div class="col-12 d-grid mt-3">
                <button class="btn btn-primary btn-lg" name = "btndk" value="btn" type="submit">Đăng ký</button>
              </div>

              <div class="col-12 text-center mt-3">
                <small>Đã có tài khoản? <a href="dangnhapController">Đăng nhập</a></small>
              </div>

            </div>
          </form>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <script>
    // Toggle show/hide password
    document.getElementById('togglePass').addEventListener('click', function() {
      const pass = document.getElementById('password');
      const icon = this.querySelector('i');
      if (pass.type === 'password') { pass.type = 'text'; icon.className = 'bi bi-eye-slash'; }
      else { pass.type = 'password'; icon.className = 'bi bi-eye'; }
    });

    // Form validation and password match
    (function () {
      'use strict'
      const form = document.getElementById('registerForm');

      form.addEventListener('submit', function (event) {
        // built-in validation
        if (!form.checkValidity()) {
          event.preventDefault();
          event.stopPropagation();
        }

        // custom: password match
        const pw = document.getElementById('password').value;
        const cpw = document.getElementById('confirmPassword').value;
        const conf = document.getElementById('confirmPassword');
        const feedback = document.getElementById('confirmFeedback');

        if (pw !== cpw) {
          conf.classList.add('is-invalid');
          conf.classList.remove('is-valid');
          feedback.style.display = 'block';
          event.preventDefault();
          event.stopPropagation();
        } else if (cpw.length > 0) {
          conf.classList.remove('is-invalid');
          conf.classList.add('is-valid');
          feedback.style.display = 'none';
        }

        form.classList.add('was-validated');
      }, false)
    })();
  </script>
</body>
</html>
