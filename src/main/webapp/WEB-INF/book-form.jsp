<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Book - Form</title>
    <style>
        .field { margin: 10px 0; }
        label { display: inline-block; width: 90px; }
        input { padding: 6px; width: 320px; }
        .actions { margin-top: 14px; }
        .msg { padding: 10px; margin: 10px 0; background: #f5f5f5; border: 1px solid #ddd; }
        .error { background: #ffe8e8; border-color: #ffb3b3; }
    </style>
</head>
<body>

<c:set var="isUpdate" value="${action == 'update'}"/>

<h1>
    <c:choose>
        <c:when test="${isUpdate}">Edit Book</c:when>
        <c:otherwise>New Book</c:otherwise>
    </c:choose>
</h1>

<c:if test="${not empty error}">
    <div class="msg error"><c:out value="${error}"/></div>
</c:if>

<form method="post" action="${pageContext.request.contextPath}/books">
    <input type="hidden" name="action" value="${action}"/>

    <c:if test="${isUpdate}">
        <input type="hidden" name="id" value="${book.id}"/>
        <div class="field">
            <label>ID:</label>
            <span><c:out value="${book.id}"/></span>
        </div>
    </c:if>

    <div class="field">
        <label>Title:</label>
        <input type="text" name="title" value="${book.title}" maxlength="120" required/>
    </div>

    <div class="field">
        <label>Author:</label>
        <input type="text" name="author" value="${book.author}" maxlength="120" required/>
    </div>

    <div class="field">
        <label>Price:</label>
        <input type="number" name="price" value="${book.price}" step="0.01" min="0" required/>
    </div>

    <div class="actions">
        <button type="submit">Save</button>
        <a href="${pageContext.request.contextPath}/books">Cancel</a>
    </div>
</form>

</body>
</html>