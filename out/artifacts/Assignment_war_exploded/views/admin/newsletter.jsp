<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Newsletter</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-newsletter.css">

    <script>
        function selectNewsletter(email, enabled) {
            document.getElementById("email").value = email;
            document.getElementById("enabled").checked = (enabled === 'true');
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

<h2 class="page-title">📧 Quản lý Newsletter</h2>

<div class="newsletter-layout">

    <!-- ===== FORM ===== -->
    <div class="card form-card">
        <h3>✉️ Thông tin email</h3>

        <form method="post"
              action="${pageContext.request.contextPath}/admin/newsletter">

            <div class="form-group">
                <label>Email</label>
                <input type="email"
                       name="email"
                       id="email"
                       required>
            </div>

            <div class="form-group checkbox-group">
                <label>
                    <input type="checkbox"
                           name="enabled"
                           id="enabled">
                    Còn hiệu lực
                </label>
            </div>

            <div class="form-actions">
                <button class="btn btn-add" name="action" value="insert">➕ Thêm</button>
                <button class="btn btn-edit" name="action" value="update">✏️ Cập nhật</button>
                <button class="btn btn-delete" name="action" value="delete">🗑 Xóa</button>
            </div>
        </form>
    </div>

    <!-- ===== TABLE ===== -->
    <div class="card table-card">
        <h3>📋 Danh sách đã đăng ký</h3>

        <div class="table-scroll">
            <table>
                <thead>
                <tr>
                    <th>Email</th>
                    <th>Trạng thái</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="n" items="${newsletters}">
                    <tr onclick="selectNewsletter(
                            '${n.email}',
                            '${n.enabled}'
                            )">
                        <td class="text-left">${n.email}</td>
                        <td>
                            <c:choose>
                                <c:when test="${n.enabled}">
                                    ✔ Còn hiệu lực
                                </c:when>
                                <c:otherwise>
                                    ❌ Đã hủy
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

</div>

</body>
</html>
