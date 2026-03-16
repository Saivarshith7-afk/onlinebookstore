package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {
	    public static Connection getConnection() {
	        Connection conn = null;
	        try {
	            // Load MySQL database driver
	            Class.forName("com.mysql.cj.jdbc.Driver");

	            // Connect to MySQL database
	            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/bookstore", "root", "085279");
	            System.out.println("connected");

	        } catch (ClassNotFoundException | SQLException e) {
	            e.printStackTrace();
	        }

	        return conn;
	    }
}
