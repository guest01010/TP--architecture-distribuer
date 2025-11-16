<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des Clients</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <!-- Search & Add -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <form method="POST" action="acceuil.wamp" class="d-flex gap-2 flex-grow-1 me-2">
            <input type="text" name="like" class="form-control" placeholder="Entrer un nom">
            <button type="submit" class="btn btn-primary">Chercher</button>
        </form>
        <a href="pageajoute.wamp" class="btn btn-warning">Ajouter</a>
    </div>

    <!-- Clients Table -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover text-center align-middle">
            <thead class="table-primary">
                <tr>
                    <th>Nom</th>
                    <th>Prénom</th>
                    <th>Âge</th>
                    <th colspan="2">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${Clients}" var="cl">
                    <tr>
                        <td>${cl.nom}</td>
                        <td>${cl.prenom}</td>
                        <td>${cl.age}</td>
                        <td>
                            <a href="del.wamp?id=${cl.id}" class="btn btn-danger w-100"
                               onclick="return supprimer();">Supprimer</a>
                        </td>
                        <td>
                            <a href="modifier.wamp?id=${cl.id}" class="btn btn-success w-100">Modifier</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script>
function supprimer() {
    return confirm('Voulez-vous vraiment supprimer ce client ?');
}
</script>

<!-- Bootstrap JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
