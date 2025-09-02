<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Topbar</title>
<style>
  body {
    margin: 0;
    font-family: Arial, sans-serif;
  }
  .topbar {
    background: #2c3e50; /* màu nền tối */
    color: #ecf0f1;
    padding: 10px 30px;
    display: flex;
    justify-content: flex-end;
    align-items: center;
    box-shadow: 0 2px 5px rgba(0,0,0,0.2);
  }
  .topbar ul {
    margin: 0;
    padding: 0;
    list-style: none;
    display: flex;
    gap: 20px;
  }
  .topbar ul li a {
    color: #ecf0f1;
    text-decoration: none;
    font-weight: bold;
    transition: color 0.3s ease;
  }
  .topbar ul li a:hover {
    color: #1abc9c; /* xanh nhấn */
  }
  .topbar i {
    cursor: pointer;
    margin-left: 10px;
    transition: color 0.3s ease;
  }
  .topbar i:hover {
    color: #f39c12; /* vàng nhấn */
  }
</style>
</head>
<body>

<div class="topbar">
<%
    Object acc = session.getAttribute("account");
    if (acc == null) {
%>
    <!-- Khi chưa đăng nhập -->
    <ul>
        <li>
            <a href="<%= request.getContextPath() %>/login">Đăng nhập</a> |
            <a href="<%= request.getContextPath() %>/register">Đăng ký</a>
        </li>
        <li><i class="search fa fa-search search-button"></i></li>
    </ul>
<%
    } else {
%>
    <!-- Khi đã đăng nhập -->
    <ul>
        <li>
            <a href="<%= request.getContextPath() %>/member/myaccount">
                ${sessionScope.account.fullName}
            </a> |
            <a href="<%= request.getContextPath() %>/logout">Đăng Xuất</a>
        </li>
        <li><i class="search fa fa-search search-button"></i></li>
    </ul>
<%
    }
%>
</div>

</body>
</html>
