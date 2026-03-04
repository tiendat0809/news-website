<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý người dùng</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-user.css">

    <!-- JS đổ dữ liệu -->
    <script>
        function selectUser(row) {
            // highlight dòng được chọn
            document.querySelectorAll("tbody tr").forEach(tr =>
                tr.classList.remove("selected")
            );
            row.classList.add("selected");

            // đổ dữ liệu
            document.getElementById("id").value = row.dataset.id || "";
            document.getElementById("fullname").value = row.dataset.fullname || "";
            document.getElementById("email").value = row.dataset.email || "";
            document.getElementById("mobile").value = row.dataset.mobile || "";
            document.getElementById("birthday").value = row.dataset.birthday || "";
            document.getElementById("gender").value = row.dataset.gender || "";
            document.getElementById("role").checked = row.dataset.role === "true";
        }
    </script>

    <style>
        /* highlight row */
        tr.selected {
            background: #e0f2fe !important;
        }
    </style>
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

<h2>👤 Quản lý người dùng</h2>

<div class="container">

    <!-- ===== FORM ===== -->
    <div class="form-box">
        <h3>📝 Thông tin người dùng</h3>

        <form method="post">
            <div class="form-group">
                <label>Tài khoản</label>
                <input type="text" name="id" id="id" required>
            </div>

            <div class="form-group">
                <label>Mật khẩu</label>
                <input type="password" name="password"
                       placeholder="Để trống nếu không đổi">
            </div>

            <div class="form-group">
                <label>Họ tên</label>
                <input type="text" name="fullname" id="fullname" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" id="email">
            </div>

            <div class="form-group">
                <label>Điện thoại</label>
                <input type="text" name="mobile" id="mobile">
            </div>

            <div class="form-group">
                <label>Ngày sinh</label>
                <input type="date" name="birthday" id="birthday">
            </div>

            <div class="form-group">
                <label>Giới tính</label>
                <select name="gender" id="gender">
                    <option value="">-- Chọn --</option>
                    <option value="true">Nam</option>
                    <option value="false">Nữ</option>
                </select>
            </div>

            <div class="form-group checkbox-group">
                <label>
                    <input type="checkbox" name="role" id="role">
                    <span>Quyền quản trị</span>
                </label>
            </div>

            <div class="btn-group">
                <button class="btn-add" name="action" value="insert">Thêm</button>
                <button class="btn-edit" name="action" value="update">Sửa</button>
                <button class="btn-delete" name="action" value="delete"
                        onclick="return confirm('Xóa người dùng này?')">Xóa</button>
            </div>
        </form>
    </div>

    <!-- ===== TABLE ===== -->
    <div class="table-box">
        <h3>📋 Danh sách người dùng</h3>

        <div class="table-scroll">
            <table>
                <thead>
                <tr>
                    <th>Tài khoản</th>
                    <th>Họ tên</th>
                    <th>Email</th>
                    <th>Điện thoại</th>
                    <th>Ngày sinh</th>
                    <th>Giới tính</th>
                    <th>Quyền</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="u" items="${users}">
                    <tr onclick="selectUser(this)"
                        data-id="${u.id}"
                        data-fullname="${u.fullname}"
                        data-email="${u.email}"
                        data-mobile="${u.mobile}"
                        data-birthday="<fmt:formatDate value='${u.birthday}' pattern='yyyy-MM-dd'/>"
                        data-gender="${u.gender}"
                        data-role="${u.role}">

                        <td>${u.id}</td>
                        <td>${u.fullname}</td>

                        <td>${empty u.email ? '-' : u.email}</td>
                        <td>${empty u.mobile ? '-' : u.mobile}</td>

                        <td>
                            <c:choose>
                                <c:when test="${u.birthday != null}">
                                    <fmt:formatDate value="${u.birthday}" pattern="dd/MM/yyyy"/>
                                </c:when>
                                <c:otherwise>-</c:otherwise>
                            </c:choose>
                        </td>

                        <td>
                            <c:choose>
                                <c:when test="${u.gender == true}">Nam</c:when>
                                <c:when test="${u.gender == false}">Nữ</c:when>
                                <c:otherwise>-</c:otherwise>
                            </c:choose>
                        </td>

                        <td>
                            <span class="${u.role ? 'role-admin' : 'role-pv'}">
                                    ${u.role ? 'Quản trị' : 'PV'}
                            </span>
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
