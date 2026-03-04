package utils;

import java.sql.Connection;
import java.sql.DriverManager;


public class DBConnect {
    public static Connection getConnection() {
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            String url =
                    "jdbc:sqlserver://localhost:1433;" +
                            "databaseName=TechnologyNews;" +
                            "encrypt=true;" +
                            "trustServerCertificate=true;" +
                            "sendStringParametersAsUnicode=true";

            return DriverManager.getConnection(url, "sa", "123456");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}

