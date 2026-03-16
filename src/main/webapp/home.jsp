<%@ include file="header.jsp" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="model.User" %>
<%@ page import="model.Book" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Home - Online Bookstore</title>
    <style>
        /* General styles */
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f4f4f4;
            color: #333;
            margin: 0;
            padding: 0;
        }

        h2 {
            text-align: center;
            margin-top: 50px;
            font-size: 2.5em;
            color: #333333;
        }

        h3 {
            text-align: center;
            font-size: 2em;
            margin: 40px 0 20px 0;
            color: #4CAF50;
        }

        .book-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            padding: 0 20px;
            margin-bottom: 40px;
        }

        .book-card {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
        }

        .book-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
        }

        .book-card h4 {
            font-size: 1.5em;
            margin-bottom: 10px;
            color: #333;
        }

        .book-card p {
            font-size: 1.1em;
            color: #555;
        }

        .book-card img {
            max-width: 100%;
            height: auto;
            border-radius: 8px;
            margin-bottom: 15px;
            object-fit: cover;
            height: 200px;
        }

        .button-container {
            display: flex;
            justify-content: space-between;
            width: 100%;
            margin-top: 15px;
        }

        .book-card a,
        .add-to-cart-btn {
            padding: 8px 15px;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            font-weight: bold;
            border-radius: 5px;
            transition: background-color 0.3s ease, transform 0.2s ease;
            font-size: 0.9em;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .book-card a:hover,
        .add-to-cart-btn:hover {
            background-color: #45a049;
            transform: translateY(-2px);
        }

        .add-to-cart-btn {
            background-color: #ff9800;
        }

        .add-to-cart-btn:hover {
            background-color: #fb8c00;
        }
    </style>
    <!-- Adding JavaScript for Add to Cart functionality -->
  <script>
  function addToCart(bookId, title, price) {
	    const xhr = new XMLHttpRequest();
	    xhr.open("POST", "/OnlineBookstore/CartServlet", true);
	    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

	    // Construct the data to send in the request body using string concatenation
	    const data = "action=add&book_id=" + bookId + "&title=" + encodeURIComponent(title) + "&price=" + price;

	    xhr.onload = function () {
	        if (xhr.status === 200) {
	            try {
	                const response = JSON.parse(xhr.responseText);
	                alert(response.message); // Display success message
	            } catch (e) {
	                console.error("Failed to parse JSON:", e);
	                alert("Unexpected error occurred.");
	            }
	        } else {
	            alert("Failed to add book to cart. Please try again.");
	        }
	    };

	    xhr.onerror = function () {
	        alert("Network error. Please try again later.");
	    };

	    // Send data as URL-encoded parameters
	    xhr.send(data);
	}


</script>





</head>
<body>
    <div class="header">
        <% 
            // Check if the "username" session attribute is set
            String username = (String) session.getAttribute("username");
        %>
        <h2>
            <% if (username != null) { %>
                Welcome, <%= username %>
            <% } else { %>
                Welcome to Online Bookstore
            <% } %>
        </h2>
    </div>

    <p style="text-align: center;">Discover our latest collections and find your next favorite book.</p>

    <h3>Featured Books</h3>

    <div class="book-container">
        <% 
            List<Book> bookList = (List<Book>) request.getAttribute("bookList");
            if (bookList != null && !bookList.isEmpty()) {
                for (Book book : bookList) {
        %>
            <div class="book-card">
                <h4><%= book.getTitle() %></h4>
                <p>by <%= book.getAuthor() %></p>
                <p>Price: $<%= book.getPrice() %></p>
                <div class="button-container">
                    <a href="bookDetails.jsp?id=<%= book.getId() %>">View Details</a>
                    <button class="add-to-cart-btn" onclick="addToCart(<%= book.getId() %>, '<%= book.getTitle() %>', <%= book.getPrice() %>)">Add to Cart</button>
                </div>
            </div>
        <% 
                }
            } else { 
        %>
            <p>No books available at the moment.</p>
        <% } %>
    </div>

    <%-- Include footer --%>
    <%@ include file="footer.jsp" %>
</body>
</html>