<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8" />
<title>Đăng ký</title>
<style>
body {
	font-family: Arial, sans-serif;
	background: #f5f7fb;
	margin: 0;
	display: flex;
	justify-content: center;
	align-items: flex-start;
	min-height: 100vh
}

.wrap {
	width: 420px;
	background: #fff;
	margin: 40px 16px;
	padding: 28px;
	border-radius: 10px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, .08)
}

h2 {
	margin: 0 0 18px;
	color: #2c3e50
}

.alert {
	background: #e74c3c;
	color: #fff;
	padding: 10px 12px;
	border-radius: 6px;
	margin-bottom: 14px;
	text-align: center
}

.input-group {
	display: flex;
	align-items: center;
	border: 1px solid #dfe6ee;
	border-radius: 6px;
	background: #fff;
	margin-bottom: 12px
}

.input-group .addon {
	padding: 10px 12px;
	color: #7f8c8d
}

.input-group input {
	flex: 1;
	border: 0;
	outline: none;
	padding: 10px 12px;
	background: transparent
}

.btn {
	width: 100%;
	padding: 12px;
	border: none;
	border-radius: 6px;
	background: #0ea5e9;
	color: #fff;
	font-weight: 700;
	cursor: pointer
}

.btn:hover {
	background: #0284c7
}

.foot {
	margin-top: 14px;
	text-align: center;
	color: #6b7280
}

.foot a {
	color: #0ea5e9;
	text-decoration: none
}
</style>
</head>
<body>
	<div class="wrap">
		<form action="register" method="post">
			<h2>Tạo tài khoản mới</h2>

			<%
			Object alert = request.getAttribute("alert");
			if (alert != null) {
			%>
			<div class="alert"><%=alert%></div>
			<%
			}
			%>

			<!-- Tài khoản -->
			<label class="input login-input">
				<div class="input-group">
					<span class="addon"><i class="fa fa-user"></i></span> <input
						type="text" placeholder="Tài khoản" name="username" required>
				</div>
			</label>

			<!-- Họ tên -->
			<label class="input login-input">
				<div class="input-group">
					<span class="addon"><i class="fa fa-id-card"></i></span> <input
						type="text" placeholder="Họ tên" name="fullname" required>
				</div>
			</label>

			<!-- Email -->
			<label class="input login-input">
				<div class="input-group">
					<span class="addon"><i class="fa fa-envelope"></i></span> <input
						type="email" placeholder="Nhập Email" name="email" required>
				</div>
			</label>

			<!-- Số điện thoại -->
			<label class="input login-input">
				<div class="input-group">
					<span class="addon"><i class="fa fa-phone"></i></span> <input
						type="tel" placeholder="Số điện thoại" name="phone">
				</div>
			</label>

			<!-- Mật khẩu -->
			<label class="input login-input">
				<div class="input-group">
					<span class="addon"><i class="fa fa-lock"></i></span> <input
						type="password" placeholder="Mật khẩu" name="password" required>
				</div>
			</label>

			<!-- Nhập lại mật khẩu -->
			<label class="input login-input">
				<div class="input-group">
					<span class="addon"><i class="fa fa-lock"></i></span> <input
						type="password" placeholder="Nhập lại mật khẩu"
						name="confirmPassword" required>
				</div>
			</label>

			<button type="submit" class="btn">Tạo tài khoản</button>

			<div class="foot">
				Nếu bạn đã có tài khoản? <a href="login">Đăng nhập</a>
			</div>
		</form>
	</div>
</body>
</html>
