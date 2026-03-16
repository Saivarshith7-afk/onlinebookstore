<%@ page import="model.Book, dao.CartDAO" %>
<%@ page import="java.util.*" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart</title>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600&family=Roboto:wght@400;500&display=swap" rel="stylesheet">
    <style>
        /* General Styles */
        body {
            font-family: 'Open Sans', sans-serif;
            background-color: #fff0f5;
            margin: 0;
            padding: 0;
        }
        h2 {
            text-align: center;
            margin-top: 30px;
            font-size: 2em;
            color: #333;
            font-weight: 600;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            margin: 40px auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            overflow-x: auto;
        }

        table {
            width: 100%;
            margin-top: 30px;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px 20px;
            text-align: left;
            border-bottom: 2px solid #f1f1f1;
        }

        th {
            background-color: #ff9ac2;
            color: white;
            font-size: 16px;
        }

        td {
            background-color: #fafafa;
            font-size: 14px;
            color: #555;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* Action Buttons */
        .cart-actions a, .cart-actions button {
            background-color: #ff80aa;
            color: white;
            border: none;
            padding: 12px 25px;
            cursor: pointer;
            border-radius: 5px;
            font-size: 16px;
            text-decoration: none;
            transition: background-color 0.3s ease;
        }

        .cart-actions a:hover, .cart-actions button:hover {
            background-color: #d63384;
        }

        .cart-actions .clear {
            background-color: #e74c3c;
        }

        .cart-actions .clear:hover {
            background-color: #c0392b;
        }

        td form input[type="submit"], td form button {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 8px 15px;
            cursor: pointer;
            border-radius: 5px;
            font-size: 14px;
            transition: background-color 0.3s ease;
        }

        td form input[type="submit"]:hover, td form button:hover {
            background-color: #c0392b;
        }

        /* Table Highlights */
        td:hover {
            background-color: #f4f6f7;
            cursor: pointer;
        }

        .total-amount {
            font-weight: bold;
            font-size: 18px;
            background-color: #f9f9f9;
            padding: 12px 20px;
            margin-top: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            text-align: right;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                width: 95%;
                padding: 20px;
            }

            h2 {
                font-size: 1.5em;
            }

            table th, table td {
                padding: 10px;
            }
        }
    </style>
</head>
<body>
<%@ include file="backButton.jsp" %>

<div class="container">
    <h2>Your Shopping Cart</h2>

    <%
        // Retrieve the CartDAO directly
        CartDAO cartDAO = new CartDAO();
        List<Book> booklist = cartDAO.getAllBooks();  // Fetch the books from CartDAO
    %>

    <% if (booklist.isEmpty()) { %>
        <p style="text-align:center; font-size: 18px; color: #555;">Your cart is empty. Start shopping now!</p>
    <% } else { %>

        <form action="CartServlet" method="post">
            <input type="hidden" name="action" value="update">
            <table>
                <tr>
                    <th>Title</th>
                    <th>Author</th>
                    <th>Price</th>
                    <th>Stock</th>
                    <th>Actions</th>
                </tr>

                <% 
                    // Iterate through the list of books and display each book's details
                    for (Book book : booklist) {
                %>
                    <tr>
                        <td><%= book.getTitle() %></td>
                        <td><%= book.getAuthor() %></td>
                        <td><%= book.getPrice() %></td>
                        <td><%= book.getStock() %></td>
                        <td>
                            <form action="CartServlet" method="post" style="display: inline;">
                                <input type="hidden" name="action" value="remove"> <!-- Submit the 'remove' action -->
                                <input type="hidden" name="book_id" value="<%= book.getId() %>">
                                <input type="submit" value="Remove">
                            </form>
                        </td>
                    </tr>
                <% } %>
            </table>
        </form>
    <% } %>

    <div class="cart-actions">
        <a href="home">Go Home</a>
    </div>

</div>

</body>
</html>
