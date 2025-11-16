<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Suppression Client</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%
int id = Integer.parseInt(request.getParameter("id"));

Class.forName("com.mysql.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/clientsdb","root","");

PreparedStatement ps = con.prepareStatement("DELETE FROM clients WHERE id = ?");
ps.setInt(1, id);
ps.executeUpdate();

ps.close();
con.close();
%>

<div class="container mt-5">
    <div class="alert alert-danger text-center fs-4 fw-bold shadow-lg">
        Le client a été supprimé avec succès.
    </div>

</div>

</body>
</html>
