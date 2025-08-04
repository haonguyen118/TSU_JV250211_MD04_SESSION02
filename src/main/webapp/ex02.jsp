<%--
  Created by IntelliJ IDEA.
  User: user
  Date: 2025/08/04
  Time: 1:43
  To change this template use File | Settings | File Templates.
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Exercise02</title>
</head>
<body>
<c:choose>
  <c:when test="${age >= 20}">
    <p>Tuổi của bạn là <c:out value ="${age}" default =""/></p>
    <p>Bạn đã trưởng thành rồi, "tém tém lại nhé!!!"</p>
  </c:when>
  <c:when test="${age >= 15 && age < 20}">
    <p>Tuổi của bạn là <c:out value ="${age}" default =""/></p>
    <p>Bạn đã thành thiếu niên rồi!!!</p>
  </c:when>
  <c:otherwise>
    <p>Tuổi của bạn là <c:out value ="${age}" default =""/></p>
    <p>Bạn vẫn còn là trẻ em!!!</p>
  </c:otherwise>
</c:choose>


</body>
</html>
