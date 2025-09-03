<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="vn.iotstar.model.Category" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8" />
    <title>Danh mục</title>
</head>
<body>
    <table>
        <thead>
            <tr>
                <th>STT</th>
                <th>Ảnh</th>
                <th>Tên</th>
                <th>Hành động</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<Category> cateList = (List<Category>) request.getAttribute("cateList");

                if (cateList != null && !cateList.isEmpty()) {
                    for (int i = 0; i < cateList.size(); i++) {
                        Category cate = cateList.get(i);
                        String imgUrl = request.getContextPath() + "/image?fname=" + cate.getIcon();
            %>
            <tr class="odd gradeX">
                <td><%= i + 1 %></td> <!-- Đếm từ 1 -->
                <td><img height="150" width="200" src="<%= imgUrl %>" /></td>
                <td><%= cate.getCatename() %></td>
                <td>
                    <a href="<%= request.getContextPath() + "/admin/category/edit?id=" + cate.getCateid() %>" class="center">Sửa</a> |
                    <a href="<%= request.getContextPath() + "/admin/category/delete?id=" + cate.getCateid() %>" class="center">Xóa</a>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="4" style="text-align: center; color: red;">Không có danh mục nào.</td>
                </tr>
            <%
                }
            %>
        </tbody>
    </table>
</body>
</html>
