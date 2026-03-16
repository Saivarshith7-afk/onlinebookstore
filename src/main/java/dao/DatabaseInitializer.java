package dao;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.PreparedStatement;

public class DatabaseInitializer implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try (Connection conn = DatabaseConnection.getConnection();
             Statement st = conn.createStatement()) {
            st.executeUpdate("CREATE TABLE IF NOT EXISTS users (" +
                    "user_id INT PRIMARY KEY," +
                    "username VARCHAR(100) UNIQUE," +
                    "email VARCHAR(255)," +
                    "password VARCHAR(255))");
            st.executeUpdate("CREATE TABLE IF NOT EXISTS books (" +
                    "book_id INT AUTO_INCREMENT PRIMARY KEY," +
                    "title VARCHAR(255)," +
                    "author VARCHAR(255)," +
                    "price DOUBLE," +
                    "stock INT)");
            st.executeUpdate("CREATE TABLE IF NOT EXISTS orders (" +
                    "order_id INT AUTO_INCREMENT PRIMARY KEY," +
                    "user_id INT," +
                    "book_id INT," +
                    "quantity INT," +
                    "total_price DOUBLE," +
                    "order_date TIMESTAMP)");
            st.executeUpdate("CREATE TABLE IF NOT EXISTS cartbooks (" +
                    "id INT PRIMARY KEY," +
                    "title VARCHAR(255)," +
                    "author VARCHAR(255)," +
                    "price DOUBLE," +
                    "stock INT)");
            try (ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM books")) {
                if (rs.next() && rs.getInt(1) == 0) {
                    try (PreparedStatement ps = conn.prepareStatement("INSERT INTO books (title, author, price, stock) VALUES (?, ?, ?, ?)")) {
                        ps.setString(1, "Blossom Tales");
                        ps.setString(2, "A. Hart");
                        ps.setDouble(3, 12.99);
                        ps.setInt(4, 25);
                        ps.executeUpdate();
                        ps.setString(1, "Pastel Skies");
                        ps.setString(2, "L. Rose");
                        ps.setDouble(3, 15.49);
                        ps.setInt(4, 18);
                        ps.executeUpdate();
                        ps.setString(1, "Minty Fresh Reads");
                        ps.setString(2, "C. Leaf");
                        ps.setDouble(3, 9.99);
                        ps.setInt(4, 30);
                        ps.executeUpdate();
                    }
                }
            }
        } catch (Exception ignored) {
        }
    }
}

