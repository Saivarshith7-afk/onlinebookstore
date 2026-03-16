package model;

import dao.BookDAO;

public class Test {
    public static void main(String[] args) {
        BookDAO bookDAO = new BookDAO();
        Book book = bookDAO.getBookById(1); // Replace with an actual book ID from your database
        if (book != null) {
            System.out.println("Book found: " + book.getTitle());
        } else {
            System.out.println("Book not found.");
        }
    }
}
