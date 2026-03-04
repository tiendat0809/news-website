<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Kết quả tìm kiếm</title>

    <!-- CSS CHUNG -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/news.css">

    <!-- CSS RIÊNG SEARCH -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/search.css">
</head>

<body>

<!-- HEADER -->
<jsp:include page="/layout/header.jsp"/>

<!-- MENU -->
<jsp:include page="/layout/menu.jsp"/>

<div class="page-wrapper">
    <div class="search-container">


    <!-- ===== CONTENT 70% ===== -->
    <main class="search-content">

        <h2 class="section-title">
            🔍 Kết quả tìm kiếm cho:
            <span class="keyword">"${keyword}"</span>
        </h2>

        <!-- KHÔNG CÓ KẾT QUẢ -->
        <c:if test="${empty newsList}">
            <p class="no-result">
                ❌ Không tìm thấy bài viết phù hợp
            </p>
        </c:if>

        <!-- CÓ KẾT QUẢ -->
        <c:if test="${not empty newsList}">
            <div class="search-list">

                <c:forEach var="n" items="${newsList}">
                    <a class="search-item"
                       href="${pageContext.request.contextPath}/news?id=${n.id}">

                        <img src="${pageContext.request.contextPath}/images/news/${n.image}"
                             alt="${n.title}">

                        <div class="search-info">
                            <h4>${n.title}</h4>
                            <div class="search-meta">
                                📅 ${n.postedDate}
                                &nbsp;•&nbsp;
                                👁 ${n.viewCount}
                            </div>
                        </div>

                    </a>
                </c:forEach>

            </div>
        </c:if>

        <a href="${pageContext.request.contextPath}/home" class="btn-back">
            ⬅ Về trang chủ
        </a>

    </main>
    </div>
</div>

<!-- FOOTER -->
<jsp:include page="/layout/footer.jsp"/>

</body>
</html>
