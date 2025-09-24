<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalle de Receta - Explorador de Recetas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container">
        <a href="/recetas" class="btn-volver">
            ← Volver a todas las recetas
        </a>
        <c:if test="${existeReceta}">
            <div class="receta-card">
                <div class="card-header bg-success text-white">
                    <h2 class="mb-0">${nombreReceta}</h2>
                </div>
                <div class="card-body">
                    <h4 class="text-muted mb-4">Ingredientes necesarios:</h4>
                    <div class="ingredientes-container">
                        <c:forEach var="ingrediente" items="${ingredientes}">
                            <span class="badge bg-primary ingrediente-badge">${ingrediente}</span>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </c:if>
        <c:if test="${not existeReceta}">
            <div class="receta-card">
                <div class="card-header bg-danger text-white">
                    <h2 class="mb-0">Error</h2>
                </div>
                <div class="card-body text-center">
                    <div class="mb-4">
                        <i class="fas fa-exclamation-triangle fa-3x text-danger"></i>
                    </div>
                    <h4 class="text-danger">La receta no se encuentra en nuestra lista.</h4>
                    <p class="text-muted">Receta buscada: "<strong>${nombreBuscado}</strong>"</p>
                    
                    <div class="mt-4">
                        <h5>Recetas disponibles en nuestro sistema:</h5>
                        <div class="d-flex gap-2 justify-content-center mt-3 flex-wrap">
                            <a href="/recetas/Pizza" class="btn btn-outline-primary btn-sm">🍕 Pizza</a>
                            <a href="/recetas/Espagueti" class="btn btn-outline-primary btn-sm">🍝 Espagueti</a>
                            <a href="/recetas/Lasaña" class="btn btn-outline-primary btn-sm">🍝 Lasaña</a>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>
    </div>
</body>
</html>