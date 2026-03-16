package model;

import java.sql.Timestamp;

public class Order {
    private int orderId;
    private int UserId;
    private int bookId;
    private int quantity;
    private double totalPrice;
    private Timestamp orderDate;
    public int getUserId() {
  		return UserId;
  	}

  	public void setUserId(int userId) {
  		UserId = userId;
  	}

    public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public int getBookId() {
		return bookId;
	}

	public void setBookId(int bookId) {
		this.bookId = bookId;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getTotalPrice() {
		return totalPrice;
	}

	public void setTotalPrice(double totalPrice) {
		this.totalPrice = totalPrice;
	}

	public Timestamp getOrderDate() {
		return orderDate;
	}

	public void setOrderDate(Timestamp orderDate) {
		this.orderDate = orderDate;
	}

	public Order(int orderId, int userId, int bookId, int quantity, double totalPrice, Timestamp orderDate) {
		this.orderId = orderId;
		this.UserId = userId;
		this.bookId = bookId;
		this.quantity = quantity;
		this.totalPrice = totalPrice;
		this.orderDate = orderDate;
	}


}
