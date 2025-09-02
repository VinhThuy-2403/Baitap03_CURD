<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng nhập</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background: #f2f2f2;
    display: flex;
    align-items: center;
    justify-content: center;
    height: 100vh;
  }
  .login-container {
    background: #fff;
    padding: 30px 40px;
    border-radius: 10px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.1);
    width: 350px;
  }
  h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #333;
  }
  .alert {
    color: #fff;
    background: #e74c3c;
    padding: 10px;
    margin-bottom: 15px;
    border-radius: 6px;
    text-align: center;
  }
  label {
    display: block;
    margin-bottom: 6px;
    font-weight: bold;
    color: #444;
  }
  input[type=text], input[type=password] {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 6px;
    box-sizing: border-box;
  }
  .options {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 15px;
    font-size: 14px;
  }
  .options a {
    text-decoration: none;
    color: #3498db;
  }
  .btn-submit {
    width: 100%;
    padding: 12px;
    background: #3498db;
    border: none;
    border-radius: 6px;
    color: white;
    font-weight: bold;
    cursor: pointer;
    transition: background 0.3s ease;
  }
  .btn-submit:hover {
    background: #2980b9;
  }
  .register-link {
    margin-top: 15px;
    text-align: center;
    font-size: 14px;
  }
  .register-link a {
    color: #27ae60;
    text-decoration: none;
    font-weight: bold;
  }
</style>
</head>
<body>
  <div class="login-container">
    <form action="login" method="post">
      <h2>Đăng nhập</h2>

      <% 
        Object alertObj = request.getAttribute("alert");
        if (alertObj != null) { 
      %>
        <div class="alert"><%= alertObj %></div>
      <% 
        } 
      %>

      <!-- Username -->
      <label for="username">Tài khoản</label>
      <input id="username" type="text" placeholder="Nhập tài khoản" 
             name="username" required>

      <!-- Password -->
      <label for="password">Mật khẩu</label>
      <input id="password" type="password" placeholder="Nhập mật khẩu" 
             name="password" required>

      <!-- Remember me + Forgot password -->
      <div class="options">
        <label><input type="checkbox" name="remember"> Nhớ tôi</label>
        <a href="forgot.jsp">Quên mật khẩu?</a>
      </div>

      <!-- Button -->
      <button type="submit" class="btn-submit">Đăng nhập</button>

      <div class="register-link">
        Chưa có tài khoản? <a href="register.jsp">Đăng ký</a>
      </div>
    </form>
  </div>
</body>
</html>
