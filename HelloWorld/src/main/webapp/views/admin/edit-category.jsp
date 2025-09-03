<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="vn.iotstar.model.Category"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Chỉnh sửa danh mục</title>
</head>
<body>
	<form role="form"
		action="<%= request.getContextPath() + "/admin/category/edit" %>"
		method="post" enctype="multipart/form-data">

		<!-- Truyền id -->
		<input name="id"
			value="<%= ((Category) request.getAttribute("category")).getCateid() %>"
			hidden="true">

		<div class="form-group">
			<label>Tên danh mục:</label> <input type="text" class="form-control"
				value="<%= ((Category) request.getAttribute("category")).getCatename() %>"
				name="name" />
		</div>

		<div class="form-group">
			<% 
                // Lấy đối tượng category từ request
                Category category = (Category) request.getAttribute("category");
                String imgUrl = request.getContextPath() + "/image?fname=" + category.getIcon();
            %>
			<img class="img-responsive" width="100px" src="<%= imgUrl %>"
				alt="Ảnh đại diện"> <label>Ảnh đại diện</label> <input
				type="file" name="icon" value="<%= category.getIcon() %>" />
		</div>

		<button type="submit" class="btn btn-default">Chỉnh sửa</button>
		<button type="reset" class="btn btn-primary">Reset</button>
	</form>
</body>
</html>
