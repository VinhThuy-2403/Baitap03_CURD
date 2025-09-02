<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đặt lại mật khẩu</title>
<style>
body {
	font-family: Arial, sans-serif;
	background: #f4f6f9;
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
	margin: 0;
}

.forgot-container {
	background: #fff;
	padding: 30px 40px;
	border-radius: 8px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	width: 360px;
}

h2 {
	margin: 0 0 20px;
	text-align: center;
	color: #333;
}

.alert {
	background: #e74c3c;
	color: #fff;
	padding: 10px;
	border-radius: 5px;
	margin-bottom: 15px;
	text-align: center;
}

.info {
	background: #2ecc71;
	color: #fff;
	padding: 10px;
	border-radius: 5px;
	margin-bottom: 15px;
	text-align: center;
}

label {
	font-weight: bold;
	color: #444;
	display: block;
	margin-bottom: 6px;
}

input[type=email], input[type=password] {
	width: 100%;
	padding: 10px;
	margin-bottom: 15px;
	border: 1px solid #ccc;
	border-radius: 6px;
	box-sizing: border-box;
}

button {
	width: 100%;
	padding: 12px;
	background: #3498db;
	color: #fff;
	border: none;
	border-radius: 6px;
	font-weight: bold;
	cursor: pointer;
	transition: background 0.3s ease;
}

button:hover {
	background: #2980b9;
}

.back-login {
	text-align: center;
	margin-top: 15px;
}

.back-login a {
	color: #3498db;
	text-decoration: none;
	font-weight: bold;
}
</style>
</head>
<body>
	<div class="forgot-container">
		<form action="<%=request.getContextPath()%>/forgot" method="post">
			<h2>Đặt lại mật khẩu</h2>

			<%
			if (request.getAttribute("msg") != null) {
			%>
			<div class="info"><%=request.getAttribute("msg")%></div>
			<%
			}
			%>
			<%
			if (request.getAttribute("error") != null) {
			%>
			<div class="alert"><%=request.getAttribute("error")%></div>
			<%
			}
			%>

			<!-- Email -->
			<label for="email">Email</label> <input type="email" id="email"
				name="email" placeholder="example@gmail.com" required />

			<!-- Mật khẩu mới -->
			<label for="password">Mật khẩu mới</label> <input type="password"
				id="password" name="password" placeholder="Nhập mật khẩu mới"
				required />

			<!-- Nhập lại mật khẩu -->
			<label for="confirm">Xác nhận mật khẩu</label> <input type="password"
				id="confirm" name="confirmPassword" placeholder="Nhập lại mật khẩu"
				required />

			<button type="submit">Cập nhật mật khẩu</button>

			<div class="back-login">
				<a href="<%=request.getContextPath()%>/login">Quay lại đăng nhập</a>
			</div>
		</form>
	</div>
</body>
</html>
