<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: user
  Date: 2025/08/04
  Time: 21:10
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Product List</title>
    <style>
        table{
            width: 70%;
            height: 500px;
            box-shadow: rgba(0, 0, 0, 0.16) 0px 1px 4px, rgb(51, 51, 51) 0px 0px 0px 3px;
            border: 2px solid black;
            text-align: center;
        }
        thead,th{
            border: 1px solid black;
            background-color: blue;
            color: white;
        }
        td{
            border: 1px solid black;
            text-align: center;
        }
        button{
            background-color: blue;
            color: white;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.0/css/all.min.css" integrity="sha512-DxV+EoADOkOygM4IR9yXP8Sb2qwgidEmeqAEmDKIOfPRQZOWbXCzLC6vjbZyy0vPisbH2SyW27+ddLVCN+OMzQ==" crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>
<body>
<a href="productadd.jsp">Thêm mới sản phẩm</a>
<h1>Danh sách sản phẩm</h1>
<table>
    <thead>
    <th>STT</th>
    <th>NAME</th>
    <th>MÔ TẢ</th>
    <th>GIÁ</th>
    <th>HÌNH ẢNH</th>
    <th>TRẠNG THÁI</th>
    </thead>
    <c:forEach var="product" items="${products}" varStatus="status">
        <tr>
            <td>${status.index+1}</td>
            <td>${product.name}</td>
            <td>${product.description}</td>
            <td>${product.price}</td>
            <td><img width="150" height="150" src="${product.image}"></td>
            <td><i class="fa-solid fa-trash-can"></i></td>

        </tr>
    </c:forEach>

</table>
</body>
</html>
