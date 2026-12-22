
<%@ page import="java.util.List" %>
<%@ page import="com.carrental.model.Rental" %>
<%@ page import="com.carrental.dao.RentalDAO" %>

<!DOCTYPE html>
<html>
<head>

    <title>Car Rental List</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
            padding: 30px;
        }

        .container {
            background: white;
            padding: 25px;
            width: 90%;
            margin: auto;
            border-radius: 8px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            border: 1px solid gray;
            padding: 10px;
            text-align: left;
        }

        th {
            background: #dce6f1;
        }
    </style>

</head>

<body>

<div class="container">

    <h2>Car Rental List (from Oracle)</h2>

    <table>

        <tr>
            <th>ID</th>
            <th>Car Model</th>
            <th>Days</th>
            <th>Rate Per Day</th>
            <th>Driver</th>
            <th>Total Amount</th>
        </tr>

        <%
            try {

                RentalDAO dao = new RentalDAO();

                List<Rental> rentals = dao.getAllRentals();

                for (Rental r : rentals) {
        %>

        <tr>
            <td><%= r.getRentalId() %></td>
            <td><%= r.getCarModel() %></td>
            <td><%= r.getDays() %></td>
            <td><%= r.getRatePerDay() %></td>
            <td><%= r.getDriver() %></td>
            <td><%= r.getTotalAmount() %></td>
        </tr>

        <%
                }

            } catch (Exception e) {
        %>

        <tr>
            <td colspan="6">
                Error: <%= e.getMessage() %>
            </td>
        </tr>

        <%
            }
        %>

    </table>

    <br>

    <a href="add.html">Add Another Rental</a>

</div>

</body>
</html>
