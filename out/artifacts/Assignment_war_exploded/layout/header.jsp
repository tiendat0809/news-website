<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 1/19/2026
  Time: 9:46 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" %>

<header class="header">
    <div class="header-inner">

        <!-- LEFT: LOGO -->
        <div class="header-left">
            <img src="${pageContext.request.contextPath}/images/logo1.png"
                 class="logo"
                 alt="TechnologyNews">

            <div class="header-text">
                <h1>TechnologyNews</h1>
                <p>Cập nhật công nghệ mỗi ngày</p>
            </div>
        </div>

        <!-- CENTER: SEARCH -->
        <div class="header-center">
            <form action="${pageContext.request.contextPath}/search" method="get">
                <input type="text" name="q" placeholder="Nhập nội dung tìm kiếm">
                <button type="submit">🔍</button>
            </form>
        </div>

        <!-- RIGHT: LOGIN -->
        <div class="header-right">
            <a href="${pageContext.request.contextPath}/login" class="btn-login">
                <span class="icon">👤</span>
                <span>Đăng nhập</span>
            </a>
        </div>

    </div>
</header>

