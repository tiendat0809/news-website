package utils;

import entity.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;
import java.io.IOException;

@WebFilter("/admin/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        HttpSession session = request.getSession(false);

        User user = (session != null)
                ? (User) session.getAttribute("user")
                : null;

        // Chưa đăng nhập
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        boolean isAdmin = Boolean.TRUE.equals(user.getRole());

        String uri = request.getRequestURI();

        // Nếu là phóng viên
        if (!isAdmin) {

            // Chỉ cho phép truy cập /admin/news
            if (uri.contains("/admin/news")) {
                chain.doFilter(req, res);
                return;
            }

            // Không có quyền
            request.setAttribute("errorMessage",
                    "Bạn không có quyền truy cập chức năng này");

            request.getRequestDispatcher("/views/403.jsp")
                    .forward(request, response);
            return;
        }

        //  Admin được phép tất cả
        chain.doFilter(req, res);
    }
}