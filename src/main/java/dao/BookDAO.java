package dao;

import model.Book;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookDAO {

 

	public static List<Book> getAllBooks() {
	    List<Book> books = new ArrayList<>();
	    String sql = "SELECT * FROM books";
	    try (Connection connection = DatabaseConnection.getConnection();
	         PreparedStatement stmt = connection.prepareStatement(sql);
	         ResultSet rs = stmt.executeQuery()) {

	        while (rs.next()) {
	            Book book = new Book(
	                rs.getInt("book_id"),
	                rs.getString("title"),
	                rs.getString("author"),
	                rs.getDouble("price"),
	                rs.getInt("stock")
	            );
	            books.add(book);
	            System.out.println("Book retrieved: " + book.getTitle()); // Check if this prints to console
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return books;
	}
	



    // Add a new book
    public static boolean addBook(Book book) {
        String sql = "INSERT INTO books (title, author, price, stock) VALUES (?, ?, ?, ?)";
        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setString(1, book.getTitle());
            stmt.setString(2, book.getAuthor());
            stmt.setDouble(3, book.getPrice());
            stmt.setInt(4, book.getStock());

            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Update an existing book
    public static boolean updateBook(Book book) {
        String sql = "UPDATE books SET title = ?, author = ?, price = ?, stock = ? WHERE book_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, book.getTitle());
            pstmt.setString(2, book.getAuthor());
            pstmt.setDouble(3, book.getPrice());
            pstmt.setInt(4, book.getStock());
            pstmt.setInt(5, book.getId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get a book by ID
    public Book getBookById(int bookId) {
        Book book = null;
        String sql = "SELECT * FROM books WHERE book_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, bookId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                book = new Book(
                    rs.getInt("book_id"),
                    rs.getString("title"),
                    rs.getString("author"),
                    rs.getDouble("price"),
                    rs.getInt("stock")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return book;
    }

    // Delete a book by ID
    public boolean deleteBook(int bookId) {
        String sql = "DELETE FROM books WHERE book_id = ?";
        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {

            stmt.setInt(1, bookId);
            int rowsAffected = stmt.executeUpdate();
            if (rowsAffected > 0) {
                return true;  // Book deleted successfully
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;  // If no rows were affected, book was not deleted
    }

    // Search books by title, author, or price
    public static List<Book> searchBooks(String title, String author, Double price) {
        List<Book> books = new ArrayList<>();
        String sql = "SELECT * FROM books WHERE (title ILIKE ? OR ? IS NULL) AND (author ILIKE ? OR ? IS NULL) AND (price = ? OR ? IS NULL)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            // Set title parameter with a wildcard if it's not null, otherwise set it to null for SQL to handle
            pstmt.setString(1, title != null ? "%" + title + "%" : null);
            pstmt.setString(2, title);

            // Set author parameter with a wildcard if it's not null, otherwise set it to null for SQL to handle
            pstmt.setString(3, author != null ? "%" + author + "%" : null);
            pstmt.setString(4, author);

            // Set price parameter if it's not null; otherwise, set it to null
            pstmt.setObject(5, price);
            pstmt.setObject(6, price);

            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Book book = new Book(
                    rs.getInt("book_id"),
                    rs.getString("title"),
                    rs.getString("author"),
                    rs.getDouble("price"),
                    rs.getInt("stock")
                );
                books.add(book);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return books;
    }
}