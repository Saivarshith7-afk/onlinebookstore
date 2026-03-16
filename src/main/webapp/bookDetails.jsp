<%@ page import="dao.BookDAO" %>
<%@ page import="model.Book" %>
<%! BookDAO bookDAO = new BookDAO(); %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Details - Online Bookstore</title>
    
    <!-- Link to your CSS (can be embedded or external file) -->
    <style>
        /* Global Styles */
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f7fb;
        }

        header {
            background-color: #007bff;
            color: white;
            text-align: center;
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        h1 {
            margin: 0;
            font-size: 2.5em;
        }

        /* Book Details Section */
        .book-details-container {
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 30px auto;
            max-width: 1200px;
            padding: 0 20px;
        }

        .book-details {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 800px;
        }

        .book-details img {
            max-width: 100%;
            border-radius: 8px;
            object-fit: cover;
        }

        .book-details h2 {
            font-size: 2em;
            color: #333;
            margin-bottom: 15px;
        }

        .book-details p {
            font-size: 1.1em;
            line-height: 1.6;
            color: #555;
        }

        .book-details .price {
            font-size: 1.5em;
            color: #007bff;
            font-weight: bold;
            margin: 15px 0;
        }

        .book-details .stock {
            font-size: 1.2em;
            color: #28a745;
            margin-bottom: 20px;
        }

        /* Buttons */
        .add-to-cart-btn {
            background-color: #007bff;
            color: white;
            padding: 15px 30px;
            border-radius: 5px;
            border: none;
            font-size: 1.2em;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
            text-decoration: none;
            display: inline-block;
        }

        .add-to-cart-btn:hover {
            background-color: #0056b3;
            transform: translateY(-2px);
        }

        /* Footer */
        footer {
            background-color: #333;
            color: white;
            text-align: center;
            padding: 15px;
            position: fixed;
            width: 100%;
            bottom: 0;
        }

        footer p {
            margin: 0;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .book-details-container {
                flex-direction: column;
                padding: 0 10px;
            }

            .book-details {
                width: 100%;
            }

            .book-details img {
                max-height: 400px;
            }
        }
    </style>
</head>

<%
    // Retrieve book ID from the request parameter
    String bookIdParam = request.getParameter("id");
    Book book = null;

    if (bookIdParam != null && !bookIdParam.isEmpty()) {
        try {
            // Parse the book ID from the URL parameter
            int bookId = Integer.parseInt(bookIdParam);
            // Fetch the book details using the DAO
            book = bookDAO.getBookById(bookId);

            if (book == null) {
                // Book not found
                out.println("<p>No book found with the provided ID.</p>");
            }
        } catch (NumberFormatException e) {
            // Invalid book ID format
            out.println("<p>Invalid book ID.</p>");
        }
    } else {
        // Book ID is not provided
        out.println("<p>Book ID not provided.</p>");
    }
%>

<body>
<%@ include file="backButton.jsp" %>

    <header>
        <h1>Book Details</h1>
    </header>

    <div class="book-details-container">
        <% if (book != null) { %>
            <div class="book-details">
                <!-- Book Information -->
                <h2><%= book.getTitle() %></h2>
                <p><strong>Author:</strong> <%= book.getAuthor() %></p>

                <p class="price">$<%= book.getPrice() %></p>
                <p class="stock"><%= book.getStock() %> available in stock</p>

                <!-- Add to Cart Button -->
                <a href="AddToCartServlet?bookId=<%= book.getId() %>" class="add-to-cart-btn">Add to Cart</a>
            </div>
        <% } else { %>
            <p>No book found with the provided ID.</p>
        <% } %>
    </div>

    <footer>
        <p>&copy; 2024 Online Bookstore</p>
    </footer>

</body>
</html>
