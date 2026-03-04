<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 1/19/2026
  Time: 9:44 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Danh sách tin</title>
    <link rel="stylesheet" href="<c:url value='/css/style.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/news.css'/>">
</head>

<body>

<!-- HEADER -->
<jsp:include page="/layout/header.jsp"/>

<!-- MENU -->
<jsp:include page="/layout/menu.jsp"/>

<!-- MAIN CONTENT -->
<main class="main-wrapper">
    <h2 class="section-title">
        Danh sách tin
    </h2>

    <div class="news-list">
        <c:forEach var="n" items="${newsList}">
            <a class="news-card"
               href="<c:url value='/news?id=${n.id}'/>">

                <img src="<c:url value='/images/news/${n.image}'/>"
                     alt="${n.title}">

                <h3>${n.title}</h3>
            </a>

        </c:forEach>
    </div>

    <a href="<c:url value='/home'/>" class="btn-back">
        ⬅ Về trang chủ
    </a>
</main>

<!-- FOOTER -->
<jsp:include page="/layout/footer.jsp"/>

</body>
</html>



