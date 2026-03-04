<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý loại tin</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-category.css">

    <script>
        function selectCategory(id, name) {
            document.getElementById("id").value = id;
            document.getElementById("name").value = name;
        }
    </script>
</head>

<body>
<!-- ===== MENU ===== -->
<nav class="admin-menu">
    <a href="${pageContext.request.contextPath}/admin/news">📰 Tin tức</a>
    <a href="${pageContext.request.contextPath}/admin/category">📁 Loại tin</a>
    <a href="${pageContext.request.contextPath}/admin/user">👤 Người dùng</a>
    <a href="${pageContext.request.contextPath}/admin/newsletter">📧 Newsletter</a>
    <a href="${pageContext.request.contextPath}/views/logout.jsp">🚪 Đăng xuất</a>
</nav>

<h2> 📁 Quản lý loại tin</h2>

<div class="container">

    <!-- FORM -->
    <div class="form-box">
        <form method="post">
            <div class="form-group">
                <label>Mã loại</label>
                <input type="text" name="id" id="id">
            </div>

            <div class="form-group">
                <label>Tên loại</label>
                <input type="text" name="name" id="name">
            </div>

            <div class="btn-group">
                <button class="btn-add" name="action" value="insert">Thêm</button>
                <button class="btn-edit" name="action" value="update">Sửa</button>
                <button class="btn-delete" name="action" value="delete">Xóa</button>
            </div>
        </form>
    </div>

    <!-- TABLE -->
    <div class="table-box">
        <table>
            <thead>
            <tr>
                <th>Mã</th>
                <th>Tên loại</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="c" items="${categories}">
                <tr onclick="selectCategory('${c.id}', '${c.name}')">
                    <td>${c.id}</td>
                    <td>${c.name}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

</div>

</body>
</html>