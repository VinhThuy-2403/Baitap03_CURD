<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.io.File"%>
<%@ page import="java.nio.file.*"%>
<%@ page import="java.util.*"%>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8" />
<title>Thêm Danh Mục</title>
</head>
<body>
	<form role="form" action="<%= request.getContextPath() + "/admin/category/add" %>" method="post" enctype="multipart/form-data">
		<div class="form-group">
			<label>Tên danh mục:</label> <input class="form-control"
				placeholder="Vui lòng nhập tên danh mục" name="name" required />
		</div>
		<div class="form-group">
			<label>Ảnh đại diện</label> <input type="file" name="icon" required />
		</div>
		<button type="submit" class="btn btn-default">Thêm</button>
		<button type="reset" class="btn btn-primary">Hủy</button>
	</form>

</body>
</html>
