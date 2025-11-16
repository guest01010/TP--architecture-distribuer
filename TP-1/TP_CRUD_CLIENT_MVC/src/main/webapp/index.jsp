<%@ page import="com.estn.Controller.ClientController, com.estn.Model.Client, java.util.List" %>
<%
    ClientController controller = new ClientController();

    
    String keyword = request.getParameter("keyword");

   
    List<Client> clients;
    if(keyword != null && !keyword.trim().isEmpty()) {
        clients = controller.searchClients(keyword);
    } else {
        clients = controller.getAllClients();
    }
%>

<html>
<head>
    <title>Gestion Clients</title>
</head>
<body>
<h2>Gestion des Clients</h2>


<a href="addClient.jsp"><button>Ajouter Client</button></a>


<form method="get" action="index.jsp" style="display:inline-block; margin-left:20px;">
    <input type="text" name="keyword" placeholder="Rechercher par nom ou prénom" value="<%= keyword != null ? keyword : "" %>">
    <input type="submit" value="Rechercher">
</form>

<hr>


<table border="1" cellpadding="5">
<tr>
    <th>ID</th>
    <th>Nom</th>
    <th>Prénom</th>
    <th>Âge</th>
    <th>Actions</th>
</tr>
<% for(Client c : clients) { %>
<tr>
    <td><%= c.getId() %></td>
    <td><%= c.getNom() %></td>
    <td><%= c.getPrenom() %></td>
    <td><%= c.getAge() %></td>
    <td>
        <a href="editClient.jsp?id=<%=c.getId()%>"><button>Modifier</button></a>
        <a href="deleteClient.jsp?id=<%=c.getId()%>"><button onclick="return confirm('Voulez-vous vraiment supprimer ce client ?');">Supprimer</button></a>
    </td>
</tr>
<% } %>
</table>
</body>
</html>
