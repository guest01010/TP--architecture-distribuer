<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Modifier Client</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card border-primary shadow-lg rounded-4 p-4">
                <h2 class="card-title text-center mb-4 text-primary">Vos informations</h2>
                <form method="POST" action="mod.wamp?id=${cl.id}">
                    <div class="mb-3">
                        <label for="nom" class="form-label">Le nom :</label>
                        <input type="text" name="nom" id="nom" class="form-control" 
                               placeholder="Votre nom" value="${cl.nom}" required>
                    </div>
                    <div class="mb-3">
                        <label for="prenom" class="form-label">Le prénom :</label>
                        <input type="text" name="prenom" id="prenom" class="form-control" 
                               placeholder="Votre prénom" value="${cl.prenom}" required>
                    </div>
                    <div class="mb-4">
                        <label for="age" class="form-label">L'âge :</label>
                        <input type="number" name="age" id="age" class="form-control" 
                               placeholder="Votre âge" value="${cl.age}" required>
                    </div>
                    <div class="d-grid">
                        <button type="submit" class="btn btn-primary btn-lg rounded-3">Envoyer</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
