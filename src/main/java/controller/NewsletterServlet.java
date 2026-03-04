package controller;

import dao.NewsletterDAO;
import entity.Newsletter;
import entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/newsletter")
public class NewsletterServlet extends HttpServlet {

    private final NewsletterDAO dao = new NewsletterDAO();

    // ===================== GET =====================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // CHECK LOGIN
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // LOAD DANH SÁCH NEWSLETTER
        request.setAttribute("newsletters", dao.findAll());

        request.getRequestDispatcher("/views/admin/newsletter.jsp")
                .forward(request, response);
    }

    // ===================== POST =====================
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect("newsletter");
            return;
        }

        String email = request.getParameter("email");
        boolean enabled = request.getParameter("enabled") != null;

        Newsletter n = new Newsletter();
        n.setEmail(email);
        n.setEnabled(enabled);

        switch (action) {
            case "insert":
                dao.insert(n);
                break;

            case "update":
                dao.update(n);
                break;

            case "delete":
                dao.delete(email);
                break;
        }

        response.sendRedirect("newsletter");
    }
}
