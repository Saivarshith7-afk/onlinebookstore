package model;

import java.util.HashMap;
import java.util.Map;

import dao.BookDAO;

public class Cart {

    private Map<Integer, Integer> items = new HashMap<>();

    public Map<Integer, Integer> getItems() {
        return items;
    }

    public void addBook(Book book, int quantity) {
        items.put(book.getId(), items.getOrDefault(book.getId(), 0) + quantity);
    }

    public void removeBookById(int bookId) {
        items.remove(bookId);
    }

    public void clear() {
        items.clear();
    }

    public double calculateTotalPrice() {
        double total = 0;
        for (Map.Entry<Integer, Integer> entry : items.entrySet()) {
            Book book = new BookDAO().getBookById(entry.getKey());
            total += book.getPrice() * entry.getValue();
        }
        return total;
    }
}
