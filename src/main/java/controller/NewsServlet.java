package controller;

import dao.NewsDAO;
import dao.CategoryDAO;
import entity.News;
import entity.Category;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/news")
public class NewsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        NewsDAO newsDAO = new NewsDAO();
        CategoryDAO categoryDAO = new CategoryDAO();

        // ================= MENU (BẮT BUỘC) =================
        List<Category> categories = categoryDAO.findAll();
        request.setAttribute("categories", categories);
        // ===================================================

        String categoryId = request.getParameter("cid");
        String newsId = request.getParameter("id");

        // ================= TRANG CHI TIẾT =================
        if (newsId != null) {
            newsDAO.increaseView(newsId);

            News news = newsDAO.findById(newsId);
            List<News> relatedNews =
                    newsDAO.findByCategory(news.getCategoryId());

            request.setAttribute("news", news);
            request.setAttribute("relatedNews", relatedNews);

            request.getRequestDispatcher("/views/reader/detail.jsp")
                    .forward(request, response);
            return;
        }

        // ================= TRANG CATEGORY / LIST =================
        List<News> list;

        if (categoryId != null) {
            list = newsDAO.findByCategory(categoryId);
        } else {
            list = newsDAO.findAll();
        }

        request.setAttribute("newsList", list);

        request.getRequestDispatcher("/views/reader/category.jsp")
                .forward(request, response);
    }
}
