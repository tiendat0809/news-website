package controller;

import dao.CategoryDAO;
import dao.NewsDAO;
import entity.Category;
import entity.News;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    private CategoryDAO categoryDAO;
    private NewsDAO newsDAO;

    @Override
    public void init() {
        categoryDAO = new CategoryDAO();
        newsDAO = new NewsDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<Category> categories = categoryDAO.findAll();
            List<News> homeNews = newsDAO.findHomeNews();
            List<News> latestNews = newsDAO.findLatestNews(5);
            List<News> hotNews = newsDAO.findHotNews(5);

            request.setAttribute("categories", categories);
            request.setAttribute("homeNews", homeNews);
            request.setAttribute("latestNews", latestNews);
            request.setAttribute("hotNews", hotNews);

            request.getRequestDispatcher("/views/reader/home.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
