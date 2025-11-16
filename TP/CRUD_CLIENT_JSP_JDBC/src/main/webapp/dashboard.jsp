<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard Clients</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body class="bg-light">

<%
    String like = request.getParameter("like");
    if (like == null) like = "";

    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/clientsdb",
        "root",
        ""
    );
   

    PreparedStatement ps = con.prepareStatement("SELECT * FROM clients WHERE name LIKE ?");
    ps.setString(1, "%" + like + "%");
    ResultSet rs = ps.executeQuery();
%>

<div class="container mt-5">

    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white text-center fs-4 fw-bold">
            GESTION DES CLIENTS
        </div>

        <div class="card-body">

            <form method="POST" action="dashboard.jsp" class="row my-3">

                <div class="col-md-8">
                    <input type="text" name="like" 
                           class="form-control form-control-lg" 
                           placeholder="Rechercher un client..." 
                           value="<%= like %>">
                </div>

                <div class="col-md-2">
                    <button class="btn btn-primary btn-lg w-100">Chercher</button>
                </div>

                <div class="col-md-2">
                    <a href="ajouterclient.jsp" class="btn btn-warning btn-lg w-100 text-white">
                        Ajouter
                    </a>
                </div>

            </form>

        
            <table class="table table-hover table-striped text-center">
                <thead class="table-dark">
                    <tr>
                        <th>#</th>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Âge</th>
                        <th colspan="2">Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <%
                        int i = 1;
                        while (rs.next()) {
                    %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("prenom") %></td>
                        <td><%= rs.getInt("age") %></td>

                        <td>
                            <a href="modification.jsp?id=<%= rs.getInt("id") %>"
                               class="btn btn-success btn-sm">
                                Modifier
                            </a>
                        </td>

                        <td>
                            <a onclick="return confirm('Voulez-vous vraiment supprimer ce client ?')"
                               href="deletion.jsp?id=<%= rs.getInt("id") %>"
                               class="btn btn-danger btn-sm">
                               Supprimer
                            </a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>

            </table>

        </div>
    </div>

</div>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

<%
rs.close();
ps.close();
con.close();
%>
