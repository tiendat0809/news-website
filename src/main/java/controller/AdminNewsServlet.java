package controller;

import dao.NewsDAO;
import dao.NewsletterDAO;
import entity.News;
import entity.User;

import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

@WebServlet("/admin/news")
@MultipartConfig(
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 10 * 1024 * 1024
)
public class AdminNewsServlet extends HttpServlet {

    private final NewsDAO newsDAO = new NewsDAO();
    private final NewsletterDAO newsletterDAO = new NewsletterDAO();

    // ===================== GET =====================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // ===== LOAD BÀI VIẾT ĐỂ SỬA =====
        String id = request.getParameter("id");
        if (id != null) {
            News edit = newsDAO.findById(id);
            request.setAttribute("edit", edit);
        }

        // ===== LOAD DANH SÁCH TIN =====
        request.setAttribute("newsList", newsDAO.findAll());

        // ===== LOAD NEWSLETTER (BỔ SUNG) =====
        request.setAttribute("newsletters", newsletterDAO.findAll());

        request.getRequestDispatcher("/views/admin/news.jsp")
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
            response.sendRedirect("news");
            return;
        }

        boolean isAdmin = Boolean.TRUE.equals(user.getRole());

        // ================== DELETE MULTI NEWS ==================
        if ("deleteMulti".equals(action)) {
            if (!isAdmin) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            String[] ids = request.getParameterValues("ids");
            if (ids != null) {
                for (String id : ids) {
                    newsDAO.delete(id);
                }
            }
            response.sendRedirect("news");
            return;
        }

        // ================== INSERT / UPDATE NEWS ==================
        if (!isAdmin && !"insert".equals(action)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        News news = new News();
        news.setId(request.getParameter("id"));
        news.setTitle(request.getParameter("title"));
        news.setContent(request.getParameter("content"));
        news.setCategoryId(request.getParameter("categoryId"));
        news.setHome(request.getParameter("home") != null);
        news.setAuthor(user.getId());

        // ===== IMAGE =====
        Part filePart = request.getPart("image");
        if (filePart != null && filePart.getSize() > 0) {

            String imageName = Paths.get(filePart.getSubmittedFileName())
                    .getFileName().toString();

            String uploadPath = request.getServletContext()
                    .getRealPath("/images/news");
            new File(uploadPath).mkdirs();

            filePart.write(uploadPath + File.separator + imageName);
            news.setImage(imageName);

        } else if ("update".equals(action)) {
            News old = newsDAO.findById(news.getId());
            if (old != null) {
                news.setImage(old.getImage());
            }
        }

        if ("insert".equals(action)) {
            newsDAO.insert(news);
        } else if ("update".equals(action)) {
            newsDAO.update(news);
        }

        response.sendRedirect("news");
    }
}
