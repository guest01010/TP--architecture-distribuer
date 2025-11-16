<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ajouter Client</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg w-50 mx-auto">
        <div class="card-header bg-primary text-white text-center fs-4 fw-bold">
            Ajouter un Client
        </div>

        <div class="card-body p-4">

            <form method="POST" action="ajouterclient.jsp">

                <label class="fw-bold">Nom :</label>
                <input type="text" name="name" class="form-control form-control-lg mb-3" required>

                <label class="fw-bold">Prénom :</label>
                <input type="text" name="prenom" class="form-control form-control-lg mb-3" required>

                <label class="fw-bold">Âge :</label>
                <input type="number" name="age" class="form-control form-control-lg mb-3" required>

                <button type="submit" class="btn btn-primary w-100 btn-lg">
                    Enregistrer
                </button>

            </form>

        </div>
    </div>
</div>

<%
String name = request.getParameter("name");
String prenom = request.getParameter("prenom");
String ages = request.getParameter("age");

if (name != null && prenom != null && ages != null) {

    int age = Integer.parseInt(ages);

    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/clientsdb","root","");

    PreparedStatement ps = con.prepareStatement("INSERT INTO clients(name, prenom, age) VALUES (?, ?, ?)");
    ps.setString(1, name);
    ps.setString(2, prenom);
    ps.setInt(3, age);

    if (ps.executeUpdate() > 0) {
        response.sendRedirect("dashboard.jsp");
    }

    ps.close();
    con.close();
}
%>

</body>
</html>
