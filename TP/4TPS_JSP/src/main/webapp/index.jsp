<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Informations sur la requête</title>
</head>
<body>
<h2>Informations sur la requête</h2>
    <ul>
        <li>Type mime de la requête : <%= request.getContentType() %></li>
        <li>Protocole de la requête : <%= request.getProtocol() %></li>
        <li>Adresse IP du client : <%= request.getRemoteAddr() %></li>
        <li>Nom du client : <%= request.getRemoteHost() %></li>
        <li>Nom du serveur qui a reçu la requête : <%= request.getServerName() %></li>
        <li>Port du serveur qui a reçu la requête : <%= request.getServerPort() %></li>
        <li>Scheme : <%= request.getScheme() %></li>
    </ul>

<h3>Liste des paramètres :</h3>
<ul>
<%
    java.util.Enumeration<String> params = request.getParameterNames();
    while (params.hasMoreElements()) {
        String name = params.nextElement();
        String value = request.getParameter(name);
        
%>
        <li>nom : <%= name %> - valeur : <%= value %></li>
<%
    }
%>
</ul>
</body>
</html>
