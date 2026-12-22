
<%@ page import="com.carrental.model.Rental" %>
<%@ page import="com.carrental.dao.RentalDAO" %>

<%
    request.setCharacterEncoding("UTF-8");

    try {

        String carModel = request.getParameter("carModel");
        int days = Integer.parseInt(request.getParameter("days"));
        double ratePerDay = Double.parseDouble(
            request.getParameter("ratePerDay")
        );
        String driver = request.getParameter("driver");

        if (carModel == null || carModel.trim().isEmpty()
            || days <= 0 || ratePerDay <= 0
            || (!"Yes".equals(driver) && !"No".equals(driver))) {
            throw new IllegalArgumentException("Invalid rental details");
        }

        Rental r = new Rental(
            carModel, days, ratePerDay, driver
        );

        RentalDAO dao = new RentalDAO();

        dao.addRental(r);

        response.sendRedirect("list.jsp");

    } catch (Exception e) {
%>

<html>
<head>
    <title>Rental Error</title>
</head>
<body>
    <h2>Rental Registration Failed!</h2>
    <p><%= e.getMessage() %></p>
    <a href="add.html">Go Back</a>
</body>
</html>

<%
    }
%>
