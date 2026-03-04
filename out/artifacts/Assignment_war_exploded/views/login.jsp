<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 1/19/2026
  Time: 9:45 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng nhập | TechnologyNews</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/login.css">
</head>
<body>

<div class="login-page">

    <div class="login-card">
        <h2>Đăng nhập</h2>
        <p class="subtitle">TechnologyNews</p>

        <form method="post" action="${pageContext.request.contextPath}/login">

            <div class="form-group">
                <label>Tài khoản</label>
                <input type="text" name="id" placeholder="Nhập tài khoản" required>
            </div>

            <div class="form-group password-group">
                <label>Mật khẩu</label>

                <div class="password-wrapper">
                    <input type="password"
                           name="password"
                           id="password"
                           placeholder="Nhập mật khẩu"
                           required>

                    <span class="toggle-password"
                          onclick="togglePassword()"
                          title="Hiện / Ẩn mật khẩu">
                        👁
                     </span>
                </div>
            </div>


            <button type="submit">Đăng nhập</button>

            <c:if test="${not empty error}">
                <p class="error">${error}</p>
            </c:if>

        </form>
    </div>
</div>

<script>
    function togglePassword() {
        const input = document.getElementById("password");
        const icon = document.querySelector(".toggle-password");

        if (input.type === "password") {
            input.type = "text";
            icon.textContent = "🙈";
        } else {
            input.type = "password";
            icon.textContent = "👁";
        }
    }
</script>

</body>
</html>


