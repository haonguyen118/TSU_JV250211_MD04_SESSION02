<%--
  Created by IntelliJ IDEA.
  User: user
  Date: 2025/08/04
  Time: 23:09
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Product Add</title>
    <style>
        form{
            width: 50%;
            height: 50%;
            box-shadow: rgba(0, 0, 0, 0.16) 0px 1px 4px, rgb(51, 51, 51) 0px 0px 0px 3px;
        }
        input{
            width: 400px;
            height: 50px;
            margin-left: 50px;
        }
        label{
            margin-left: 50px;
        }
        a{
            background-color: blue;
            color: white;
            text-decoration: none;
        }
        button{
            background-color: white;
            color: white;
        }
    </style>
</head>
<body>
<a href="products">Quay lại</a>
<form action="productadd" method="post">
    <label for="id">Mã sản phẩm</label><br>
    <input name="id"  ><br>
    <label for="name">Tên sản phẩm</label><br>
    <input name="name"  ><br>
    <label for="description">Mô tả sản phẩm</label><br>
    <input name="description"  ><br>
    <label for="price">Giá sản phẩm</label><br>
    <input name="price"  ><br>
    <label for="image">Đường dẫn ảnh</label><br>
    <input name="image"  ><br>
    <button type="submit">Thêm sản phẩm</button>
</form>
</body>
</html>
