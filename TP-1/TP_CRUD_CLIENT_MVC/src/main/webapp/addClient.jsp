<%@ page import="com.estn.Controller.ClientController" %>
<%
    ClientController controller = new ClientController();
    String action = request.getParameter("action");

    if("add".equals(action)) {
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        int age = Integer.parseInt(request.getParameter("age"));
        controller.addClient(nom, prenom, age);
        response.sendRedirect("index.jsp");
    }
%>

<html>
<head><title>Ajouter Client</title></head>
<body>
<h2>Ajouter un nouveau client</h2>

<form method="get" action="addClient.jsp">
    Nom: <input type="text" name="nom" required><br>
    Prénom: <input type="text" name="prenom" required><br>
    Âge: <input type="number" name="age" required><br>
    <input type="submit" name="action" value="add">
</form>

<br>
<a href="index.jsp">Retour à la liste des clients</a>
</body>
</html>
