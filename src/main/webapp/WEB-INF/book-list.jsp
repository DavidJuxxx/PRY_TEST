<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Books - List</title>
    <style>
        /* Tipografía limpia */
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: #fff;
            margin: 30px;
            color: #333;
        }

        h1 {
            color: #444;
            margin-bottom: 20px;
        }

        /* Botón de "New Book" más atractivo pero sencillo */
        .btn-new {
            display: inline-block;
            background-color: #007bff; /* Azul */
            color: white;
            padding: 10px 15px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px;
            margin-bottom: 20px;
            font-weight: bold;
        }
        .btn-new:hover {
            background-color: #0056b3;
        }

        /* ESTILOS DE LA TABLA */
        table {
            width: 100%;
            border-collapse: collapse; /* Une las líneas para que se vean finas */
            box-shadow: 0 2px 5px rgba(0,0,0,0.1); /* Sombrita sutil */
        }

        th, td {
            padding: 12px 15px; /* Aire dentro de las celdas */
            border: 1px solid #ddd; /* Líneas grises suaves */
            text-align: left;
        }

        /* Cabecera bonita */
        th {
            background-color: #f8f9fa; /* Gris muy clarito */
            color: #333;
            font-weight: 700;
            text-transform: uppercase;
            font-size: 13px;
        }

        /* Filas: Efecto cebra opcional y hover */
        tr:nth-child(even) {
            background-color: #fafafa; /* Filas pares un pelín más oscuras */
        }
        tr:hover {
            background-color: #f1f1f1; /* Efecto al pasar el mouse */
        }

        /* Acciones: Colores para diferenciar */
        .actions a {
            text-decoration: none;
            font-weight: bold;
            margin-right: 10px;
        }
        .edit-link {
            color: #28a745; /* Verde para editar */
        }
        .delete-link {
            color: #dc3545; /* Rojo para borrar */
        }
        .actions a:hover {
            text-decoration: underline;
        }

        /* Mensajes de error */
        .msg { padding: 10px; margin-bottom: 15px; border-radius: 4px; }
        .error { background-color: #ffe6e6; color: #cc0000; border: 1px solid #ffb3b3; }
    </style>
</head>
<body>

<h1>Book Management</h1>

<c:if test="${not empty error}">
    <div class="msg error"><c:out value="${error}"/></div>
</c:if>

<a href="${pageContext.request.contextPath}/books?action=new" class="btn-new">+ Add New Book</a>

<table>
    <thead>
    <tr>
        <th style="width: 50px;">ID</th> <th>Title</th>
        <th>Author</th>
        <th style="width: 100px;">Price</th>
        <th style="width: 150px;">Actions</th>
    </tr>
    </thead>
    <tbody>

    <c:choose>
        <c:when test="${empty books}">
            <tr>
                <td colspan="5" style="text-align: center; padding: 20px; color: #666;">
                    No books found. Click "Add New Book" to start.
                </td>
            </tr>
        </c:when>
        <c:otherwise>
            <c:forEach var="b" items="${books}">
                <tr>
                    <td><c:out value="${b.id}"/></td>
                    <td><c:out value="${b.title}"/></td>
                    <td><c:out value="${b.author}"/></td>
                    <td>$ <c:out value="${b.price}"/></td>
                    <td class="actions">
                        <a href="${pageContext.request.contextPath}/books?action=edit&id=${b.id}" class="edit-link">Edit</a>
                        <span style="color:#ccc;">|</span>
                        <a href="${pageContext.request.contextPath}/books?action=delete&id=${b.id}"
                           class="delete-link"
                           onclick="return confirm('Are you sure?');">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </c:otherwise>
    </c:choose>

    </tbody>
</table>

</body>
</html>