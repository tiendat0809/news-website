package utils;

import dao.CategoryDAO;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class AppInitListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        CategoryDAO dao = new CategoryDAO();
        sce.getServletContext().setAttribute(
                "categories", dao.findAll()
        );
    }
}
