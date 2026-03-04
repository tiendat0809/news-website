<%--
  Created by IntelliJ IDEA.
  User: Admin
--%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>


<html>
<head>
    <title>${news.title}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/news.css">
</head>

<body>

<jsp:include page="/layout/header.jsp"/>
<jsp:include page="/layout/menu.jsp"/>

<div class="container">

    <!-- MAIN CONTENT -->
    <div class="content">

        <article class="news-detail enhanced">

            <h1>${news.title}</h1>

            <div class="news-meta">
                <span class="author">✍ ${news.author}</span>
                <span class="dot">•</span>

                <span class="date">
        📅 <fmt:formatDate value="${news.postedDate}" pattern="dd/MM/yyyy"/>
    </span>

                <span class="dot">•</span>
                <span class="views">👁 ${news.viewCount} lượt xem</span>

                <span class="tag">AI</span>
            </div>


            <img class="news-cover"
                 src="${pageContext.request.contextPath}/images/news/${news.image}">

            <div class="news-content">
                ${news.content}
            </div>

        </article>

        <!-- RELATED CARD -->
        <section class="related-card">
            <h3>🧠 Tin cùng loại</h3>

            <div class="related-grid">
                <c:forEach var="n" items="${relatedNews}">
                    <a class="related-item"
                       href="${pageContext.request.contextPath}/news?id=${n.id}">
                        <img src="${pageContext.request.contextPath}/images/news/${n.image}">
                        <span>${n.title}</span>
                    </a>
                </c:forEach>
            </div>
        </section>

        <a href="${pageContext.request.contextPath}/home" class="btn-back">
            ⬅ Về trang chủ
        </a>

    </div>

    <!-- SIDEBAR -->
    <aside class="sidebar">
        <div class="box hot">
            <h3 class="box-title">🔥 Nổi bật</h3>
            <ul class="simple-list">
                <c:forEach var="n" items="${relatedNews}">
                    <li>
                        <a href="${pageContext.request.contextPath}/news?id=${n.id}">
                                ${n.title}
                        </a>
                    </li>
                </c:forEach>
            </ul>
        </div>
    </aside>

</div>

<jsp:include page="/layout/footer.jsp"/>

</body>
</html>

