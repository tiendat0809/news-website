<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý tin tức</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-news.css">

    <script>
        function selectNews(
            id, title, content, categoryId,
            author, postedDate, viewCount, home
        ) {
            document.getElementById("id").value = id;
            document.getElementById("title").value = title;
            document.getElementById("content").value = content;
            document.getElementById("categoryId").value = categoryId;
            document.getElementById("author").value = author;
            document.getElementById("postedDate").value = postedDate;
            document.getElementById("viewCount").value = viewCount;
            document.getElementById("home").checked = (home === 'true');
        }

        function resetForm() {
            document.getElementById("id").value = "";
            document.getElementById("title").value = "";
            document.getElementById("content").value = "";
            document.getElementById("categoryId").value = "";
            document.getElementById("author").value = "";
            document.getElementById("postedDate").value = "";
            document.getElementById("viewCount").value = 0;
            document.getElementById("home").checked = false;

            const fileInput = document.querySelector("input[type='file']");
            if (fileInput) fileInput.value = "";
        }

        function toggleAll(source) {
            document.querySelectorAll("input[name='ids']").forEach(cb => {
                cb.checked = source.checked;
            });
            updateDeleteState();
        }

        function updateDeleteState() {
            const checked = document.querySelectorAll("input[name='ids']:checked").length;
            document.getElementById("selectedCount").innerText = checked;
            document.getElementById("btnDelete").disabled = checked === 0;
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

<h2 class="page-title">📰 Quản lý tin tức</h2>

<!-- ===== LAYOUT ===== -->
<div class="admin-layout">

    <!-- ===== FORM ===== -->
    <div class="card form-card">
        <h3>📝 Thông tin bài viết</h3>

        <form method="post"
              enctype="multipart/form-data"
              action="${pageContext.request.contextPath}/admin/news">

            <input type="hidden" name="id" id="id">

            <div class="form-grid">

                <div class="form-group full">
                    <label>Tiêu đề</label>
                    <input type="text" name="title" id="title" required>
                </div>

                <div class="form-group">
                    <label>Loại tin</label>
                    <input type="text" name="categoryId" id="categoryId">
                </div>

                <div class="form-group">
                    <label>Tác giả</label>
                    <input type="text" name="author" id="author">
                </div>

                <div class="form-group">
                    <label>Ngày đăng</label>
                    <input type="date" name="postedDate" id="postedDate">
                </div>

                <div class="form-group">
                    <label>Lượt xem</label>
                    <input type="number"
                           name="viewCount"
                           id="viewCount"
                           readonly
                           value="0">
                </div>

                <div class="form-group">
                    <label>Hình ảnh</label>
                    <input type="file" name="image">
                </div>

                <div class="form-group full">
                    <label>Nội dung</label>
                    <textarea name="content" id="content" rows="6"></textarea>
                </div>

                <div class="form-group full checkbox-group">
                    <label>
                        <input type="checkbox" name="home" id="home">
                        Hiển thị trang chủ
                    </label>
                </div>
            </div>

            <div class="form-actions">
                <button class="btn btn-add" name="action" value="insert">➕ Thêm</button>
                <button class="btn btn-edit" name="action" value="update">✏️ Sửa</button>

                <!-- ✅ RESET -->
                <button type="button"
                        class="btn btn-reset"
                        onclick="resetForm()">
                    🔄 Làm mới
                </button>
            </div>

        </form>
    </div>

    <!-- ===== TABLE ===== -->
    <div class="card table-card">
        <h3>📋 Danh sách tin</h3>

        <div class="delete-info">
            Đã chọn <b id="selectedCount">0</b> tin
        </div>

        <form method="post" action="${pageContext.request.contextPath}/admin/news">
            <input type="hidden" name="action" value="deleteMulti">

            <button id="btnDelete"
                    class="btn btn-delete"
                    disabled>
                🗑 Xóa đã chọn
            </button>

            <div class="table-scroll">
                <table>
                    <thead>
                    <tr>
                        <th><input type="checkbox" onclick="toggleAll(this)"></th>
                        <th>Tiêu đề</th>
                        <th>Loại</th>
                        <th>Ngày đăng</th>
                        <th>Tác giả</th>
                        <th>Lượt xem</th>
                        <th>Home</th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:forEach var="n" items="${newsList}">
                        <tr onclick="selectNews(
                                '${n.id}',
                                '${fn:escapeXml(n.title)}',
                                `${fn:escapeXml(n.content)}`,
                                '${n.categoryId}',
                                '${n.author}',
                                '<fmt:formatDate value="${n.postedDate}" pattern="yyyy-MM-dd"/>',
                                '${n.viewCount}',
                                '${n.home}'
                                )">

                            <td>
                                <input type="checkbox"
                                       name="ids"
                                       value="${n.id}"
                                       onclick="event.stopPropagation();updateDeleteState()">
                            </td>

                            <td class="text-left">${n.title}</td>
                            <td>${n.categoryId}</td>
                            <td>
                                <fmt:formatDate value="${n.postedDate}" pattern="dd/MM/yyyy"/>
                            </td>
                            <td>${n.author}</td>
                            <td>${n.viewCount}</td>
                            <td>${n.home ? '✔' : ''}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </form>
    </div>

</div>

</body>
</html>
