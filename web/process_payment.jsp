<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Processing</title>
</head>
<body>
    <h1>Payment Processing</h1>
    <% 
        String paymentMethod = request.getParameter("paymentMethod");
        if (paymentMethod.equals("upi")) {
            // Code for UPI payment processing
    %>
            <p>Redirecting to UPI payment gateway...</p>
            <%-- Add your UPI payment processing logic and redirect the user --%>
    <% 
        } else if (paymentMethod.equals("creditCard")) {
            // Code for Card payment processing
    %>
            <p>Redirecting to Card payment gateway...</p>
            <%-- Add your card payment processing logic and redirect the user --%>
    <% 
        } else {
    %>
            <p>Invalid payment method selected.</p>
    <% 
        }
    %>
</body>
</html>