package dao;

import model.Book;
import model.Cart;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class CartDAO {

    private Cart cart;

    public CartDAO() {
        cart = new Cart();  // Initialize a new cart object
    }
    public static boolean addCartBook(Book book) {
        String sql = "INSERT INTO cartbooks (id,title, author, price, stock) VALUES (?,?, ?, ?, ?)";
        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(sql)) {
        	stmt.setInt(1,book.getId());

            stmt.setString(2, book.getTitle());
            stmt.setString(3, book.getAuthor());
            stmt.setDouble(4, book.getPrice());
            stmt.setInt(5, book.getStock());

            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
   
    public static List<Book> getAllBooks() {
	    List<Book> books = new ArrayList<>();
	    String sql = "SELECT * FROM cartbooks";
	    try (Connection connection = DatabaseConnection.getConnection();
	         PreparedStatement stmt = connection.prepareStatement(sql);
	         ResultSet rs = stmt.executeQuery()) {

	        while (rs.next()) {
	            Book book = new Book(
	                rs.getInt("id"),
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
    public Book getBookById(int bookId) {
        Book book = null;
        String sql = "SELECT * FROM cartbooks WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, bookId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                book = new Book(
                    rs.getInt("id"),
                    rs.getString("title"),
                    rs.getString("author"),
                    rs.getDouble("price"),
                    rs.getInt("stock")
                );
                System.out.println("Found Book: " + book);  // Debugging line
            } else {
                System.out.println("No book found for ID: " + bookId);  // Debugging line
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return book;
    }
    public static boolean deleteBook(int bookId) {
        String sql = "DELETE FROM cartbooks WHERE id = ?";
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



    public Cart getCart() {
        return cart;
    }

    public void addBook(Book book, int quantity) {
        cart.addBook(book, quantity);  // Adds a book to the cart
    }

    public void removeBookById(int bookId) {
        cart.removeBookById(bookId);  // Removes a book from the cart
    }

    public void clearCart() {
        cart.clear();  // Clears the cart
    }

    public double getTotalPrice() {
        return cart.calculateTotalPrice();  // Calculates total price of the cart
    }
}
