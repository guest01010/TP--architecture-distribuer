<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Modifier Client</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%
String method = request.getMethod();
int id = 0;
String name = "";
String prenom = "";
int age = 0;

try {
    id = Integer.parseInt(request.getParameter("id"));

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/clientsdb","root","");

    if(method.equalsIgnoreCase("POST")) {
        // Get submitted form values
        name = request.getParameter("name");
        prenom = request.getParameter("prenom");
        String ageStr = request.getParameter("age");

        if(name != null && prenom != null && ageStr != null &&
           !name.trim().equals("") && !prenom.trim().equals("") && !ageStr.trim().equals("")) {

            age = Integer.parseInt(ageStr);

            PreparedStatement update = con.prepareStatement(
                "UPDATE clients SET name=?, prenom=?, age=? WHERE id=?"
            );
            update.setString(1, name);
            update.setString(2, prenom);
            update.setInt(3, age);
            update.setInt(4, id);

            int result = update.executeUpdate();
            if(result > 0) {
                // Redirect after successful update
                response.sendRedirect("dashboard.jsp");
            } else {
                out.print("<div class='alert alert-danger text-center'>Erreur : client non trouvé.</div>");
            }

            update.close();
        } else {
            out.print("<div class='alert alert-warning text-center'>Veuillez remplir tous les champs.</div>");
        }
    }

    // Load client info for form (GET or after failed POST)
    PreparedStatement ps = con.prepareStatement("SELECT * FROM clients WHERE id = ?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();
    if(rs.next()) {
        name = rs.getString("name");
        prenom = rs.getString("prenom");
        age = rs.getInt("age");
    } else {
        out.print("<div class='alert alert-danger text-center'>Client non trouvé.</div>");
    }

    rs.close();
    ps.close();
    con.close();

} catch(Exception e) {
    out.print("<div class='alert alert-danger text-center'>Erreur : " + e.getMessage() + "</div>");
}
%>

<div class="container mt-5">
    <div class="card shadow-lg w-50 mx-auto">
        <div class="card-header bg-warning text-white text-center fs-4 fw-bold">
            Modifier le Client
        </div>

        <div class="card-body p-4">

            <form method="POST" action="modification.jsp?id=<%= id %>">

                <label class="fw-bold">Nom :</label>
                <input type="text" name="name" class="form-control form-control-lg mb-3"
                       value="<%= name %>" required>

                <label class="fw-bold">Prénom :</label>
                <input type="text" name="prenom" class="form-control form-control-lg mb-3"
                       value="<%= prenom %>" required>

                <label class="fw-bold">Âge :</label>
                <input type="number" name="age" class="form-control form-control-lg mb-3"
                       value="<%= age %>" required>

                <button type="submit" class="btn btn-warning text-white w-100 btn-lg">
                    Modifier
                </button>

            </form>

        </div>
    </div>
</div>

</body>
</html>
