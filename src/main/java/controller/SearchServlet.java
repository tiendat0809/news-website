package controller;

import dao.NewsDAO;
import entity.News;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String keyword = request.getParameter("q");

            if (keyword == null || keyword.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/home");
                return;
            }

            NewsDAO newsDAO = new NewsDAO();
            List<News> newsList = newsDAO.searchByKeyword(keyword);

            request.setAttribute("keyword", keyword);
            request.setAttribute("newsList", newsList);

            request.getRequestDispatcher("/views/reader/search.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().print("SEARCH ERROR: " + e.getMessage());
        }
    }
}
