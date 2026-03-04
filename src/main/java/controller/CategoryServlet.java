package controller;

import dao.CategoryDAO;
import entity.Category;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/category")
public class CategoryServlet extends HttpServlet {

    CategoryDAO dao = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Category> list = dao.findAll();
        request.setAttribute("categories", list);

        request.getRequestDispatcher("/views/admin/category.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Category c = new Category();
        c.setId(request.getParameter("id"));
        c.setName(request.getParameter("name"));

        String action = request.getParameter("action");

        if ("insert".equals(action)) dao.insert(c);
        if ("update".equals(action)) dao.update(c);
        if ("delete".equals(action)) dao.delete(c.getId());

        response.sendRedirect("category");
    }
}
