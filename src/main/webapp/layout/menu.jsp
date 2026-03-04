<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 1/19/2026
  Time: 11:00 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:set var="uri" value="${pageContext.request.requestURI}" />
<c:set var="cid" value="${param.cid}" />

<nav class="menu">

    <!-- Trang chủ -->
    <a href="${pageContext.request.contextPath}/home"
       class="${uri.endsWith('/home') ? 'active' : ''}">
        Trang chủ
    </a>

    <!-- Danh mục -->
    <c:forEach var="cat" items="${applicationScope.categories}">
        <a href="${pageContext.request.contextPath}/news?cid=${cat.id}"
           class="${cid == cat.id ? 'active' : ''}">
                ${cat.name}
        </a>
    </c:forEach>

</nav>



