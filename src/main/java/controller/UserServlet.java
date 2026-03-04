package controller;

import dao.UserDAO;
import entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/admin/user")
public class UserServlet extends HttpServlet {

    private UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        request.setAttribute("users", dao.findAll());
        request.getRequestDispatcher("/views/admin/user.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        User u = new User();

        u.setId(request.getParameter("id"));
        u.setFullname(request.getParameter("fullname"));
        u.setEmail(request.getParameter("email"));
        u.setMobile(request.getParameter("mobile"));
        u.setRole(request.getParameter("role") != null);

        /* ===== PASSWORD (Java 8 safe) ===== */
        String pass = request.getParameter("password");
        if (pass == null || pass.trim().isEmpty()) {
            User old = dao.findById(u.getId());
            u.setPassword(old != null ? old.getPassword() : "");
        } else {
            u.setPassword(pass.trim());
        }

        /* ===== BIRTHDAY ===== */
        try {
            String bd = request.getParameter("birthday");
            if (bd == null || bd.trim().isEmpty()) {
                u.setBirthday(null);
            } else {
                u.setBirthday(new SimpleDateFormat("yyyy-MM-dd").parse(bd));
            }
        } catch (Exception e) {
            u.setBirthday(null);
        }

        /* ===== GENDER ===== */
        String g = request.getParameter("gender");
        if (g == null || g.trim().isEmpty()) {
            u.setGender(null);
        } else {
            u.setGender(Boolean.valueOf(g));
        }

        /* ===== ACTION ===== */
        if ("insert".equals(action)) {
            dao.insert(u);
        } else if ("update".equals(action)) {
            dao.update(u);
        } else if ("delete".equals(action)) {
            dao.delete(u.getId());
        }

        response.sendRedirect(request.getContextPath() + "/admin/user");
    }
}
