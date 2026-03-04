<%@ page contentType="text/html; charset=UTF-8" %>
<%
    // Hủy session hiện tại
    session.invalidate();

    // Chuyển về trang chủ /home
    response.sendRedirect(request.getContextPath() + "/home");
%>
