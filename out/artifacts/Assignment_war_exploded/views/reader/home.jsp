<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TechnologyNews - Tin tức công nghệ</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- ===== HEADER ===== -->
<jsp:include page="/layout/header.jsp"/>

<!-- ===== MENU ===== -->
<jsp:include page="/layout/menu.jsp"/>

<!-- ===== MAIN CONTAINER ===== -->
<div class="container">

    <!-- ===== MAIN CONTENT ===== -->
    <main class="content">
        <h2 class="section-title">📰 Tin trang chủ</h2>

        <c:choose>
            <c:when test="${not empty homeNews}">

                <!-- ===== FEATURED NEWS (First item) ===== -->
                <c:set var="featured" value="${homeNews[0]}"/>
                <a class="news-featured"
                   href="${pageContext.request.contextPath}/news?id=${featured.id}">

                    <c:choose>
                        <c:when test="${not empty featured.image}">
                            <img src="${pageContext.request.contextPath}/images/news/${featured.image}"
                                 alt="${featured.title}"
                                 onerror="this.src='${pageContext.request.contextPath}/images/no-image.jpg'">
                        </c:when>
                        <c:otherwise>
                            <img src="${pageContext.request.contextPath}/images/no-image.jpg"
                                 alt="No image">
                        </c:otherwise>
                    </c:choose>

                    <div class="news-featured-content">
                        <h2>${featured.title}</h2>

                        <div class="news-meta">
                            <span class="author">${featured.author}</span>
                            <span class="dot">•</span>
                            <span class="date">
                                <fmt:formatDate value="${featured.postedDate}" pattern="dd/MM/yyyy"/>
                            </span>
                        </div>
                    </div>
                </a>

                <!-- ===== NEWS GRID (Remaining items) ===== -->
                <c:if test="${homeNews.size() > 1}">
                    <div class="news-grid">
                        <c:forEach var="n" items="${homeNews}" begin="1">
                            <a class="news-item"
                               href="${pageContext.request.contextPath}/news?id=${n.id}">

                                <c:choose>
                                    <c:when test="${not empty n.image}">
                                        <img src="${pageContext.request.contextPath}/images/news/${n.image}"
                                             alt="${n.title}"
                                             onerror="this.src='${pageContext.request.contextPath}/images/no-image.jpg'">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}/images/no-image.jpg"
                                             alt="No image">
                                    </c:otherwise>
                                </c:choose>

                                <div class="news-info">
                                    <h4>${n.title}</h4>

                                    <div class="news-meta">
                                        <span class="author">${n.author}</span>
                                        <span class="dot">•</span>
                                        <span class="date">
                                            <fmt:formatDate value="${n.postedDate}" pattern="dd/MM/yyyy"/>
                                        </span>
                                    </div>
                                </div>
                            </a>
                        </c:forEach>
                    </div>
                </c:if>

            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <p>📭 Chưa có tin tức nào được đăng</p>
                </div>
            </c:otherwise>
        </c:choose>

    </main>

    <!-- ===== SIDEBAR ===== -->
    <aside class="sidebar">

        <!-- ===== HOT NEWS ===== -->
        <div class="box hot">
            <h3 class="box-title">🔥 Xem nhiều nhất</h3>

            <c:choose>
                <c:when test="${not empty hotNews}">
                    <ul class="rank-list">
                        <c:forEach var="n" items="${hotNews}" varStatus="i">
                            <li class="rank-item">
                                <span class="rank">${i.index + 1}</span>
                                <a href="${pageContext.request.contextPath}/news?id=${n.id}">
                                        ${n.title}
                                </a>
                            </li>
                        </c:forEach>
                    </ul>
                </c:when>
                <c:otherwise>
                    <p class="empty-message">Chưa có dữ liệu</p>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- ===== LATEST NEWS ===== -->
        <div class="box latest">
            <h3 class="box-title">🆕 Mới nhất</h3>

            <c:choose>
                <c:when test="${not empty latestNews}">
                    <ul class="simple-list">
                        <c:forEach var="n" items="${latestNews}">
                            <li>
                                <a class="simple-item"
                                   href="${pageContext.request.contextPath}/news?id=${n.id}">
                                        ${n.title}
                                </a>
                            </li>
                        </c:forEach>
                    </ul>
                </c:when>
                <c:otherwise>
                    <p class="empty-message">Chưa có dữ liệu</p>
                </c:otherwise>
            </c:choose>
        </div>

    </aside>
</div>

<!-- ===== FOOTER ===== -->
<jsp:include page="/layout/footer.jsp"/>

</body>
</html>
