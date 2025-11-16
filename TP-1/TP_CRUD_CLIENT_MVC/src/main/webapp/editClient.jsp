<%@ page import="com.estn.Controller.ClientController, com.estn.Model.Client" %>
<%
    ClientController controller = new ClientController();
    String action = request.getParameter("action");
    String idStr = request.getParameter("id");

    if("update".equals(action)) {
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        int age = Integer.parseInt(request.getParameter("age"));
        controller.updateClient(Integer.parseInt(idStr), nom, prenom, age);
        response.sendRedirect("index.jsp");
    }

    Client client = controller.getClient(Integer.parseInt(idStr));
%>

<html>
<head><title>Modifier Client</title></head>
<body>
<h2>Modifier le client</h2>

<form method="get" action="editClient.jsp">
    <input type="hidden" name="id" value="<%= client.getId() %>">
    Nom: <input type="text" name="nom" value="<%= client.getNom() %>" required><br>
    Prénom: <input type="text" name="prenom" value="<%= client.getPrenom() %>" required><br>
    Âge: <input type="number" name="age" value="<%= client.getAge() %>" required><br>
    <input type="submit" name="action" value="update">
</form>

<br>
<a href="index.jsp">Retour à la liste des clients</a>
</body>
</html>
