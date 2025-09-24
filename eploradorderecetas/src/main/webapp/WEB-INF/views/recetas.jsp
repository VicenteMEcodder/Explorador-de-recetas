<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Recetas e Ingredientes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h1 class="text-center mb-4">Recetas Disponibles</h1>
        
        <div class="row">
            <c:forEach var="entry" items="${recetasMap}">
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <div class="card-header bg-primary text-white">
                            <h5 class="card-title mb-0">${entry.key}</h5>
                        </div>
                        <div class="card-body">
                            <h6>Ingredientes:</h6>
                            <c:forEach var="ingrediente" items="${entry.value}">
                                <span class="badge bg-secondary me-1 mb-1">${ingrediente}</span>
                            </c:forEach>
                        </div>
                        <div class="card-footer">
                            <a href="/recetas/${entry.key}" class="btn btn-primary btn-sm">Ver detalles</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>