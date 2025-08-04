<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Exercise03</title>
    <style>
        form{
            width: 400px;
            height: 450px;
            box-shadow: rgba(0, 0, 0, 0.16) 0px 1px 4px, rgb(51, 51, 51) 0px 0px 0px 3px;
        }
        input{
            width: 300px;
            height: 50px;
            margin-left: 50px;
            margin-bottom: 10px;
        }
        label{
            margin-bottom: 10px;
            margin-left: 50px;
        }
        button{
            width: 300px;
            height: 50px;
            background-color: blue;
            color: white;
            margin-left: 50px;
        }
        h1{
          text-align: center;
            margin-bottom: 20px;
        }
        select{
            width: 300px;
            height: 50px;
            margin-left: 50px;
        }
        p{
            margin-left: 50px;
        }
    </style>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.0/css/all.min.css"
          integrity="sha512-DxV+EoADOkOygM4IR9yXP8Sb2qwgidEmeqAEmDKIOfPRQZOWbXCzLC6vjbZyy0vPisbH2SyW27+ddLVCN+OMzQ=="
          crossorigin="anonymous" referrerpolicy="no-referrer" />">
</head>
<body>

<form action="ex03" method="post">
    <h1>Máy tính đơn giản</h1>
    <label>Số thứ nhất</label>
    <br>
    <input name="firstNumber" type="text" placeholder="Nhập vào một số bất kỳ:">
    <br>
    <label>Số thứ hai</label>
    <br>
    <input name="secondNumber" type="text" placeholder="Nhập vào một số bất kỳ:">
    <br>
    <label>Phép tính</label>
    <br>
    <select name="operator" id="operator">
        <option value="+">Cộng</option>
        <option value="-">Trừ</option>
        <option value="*">Nhân</option>
        <option value="/">Chia</option>
    </select>
    <br>

    <br>
    <button type="submit">Tính toán</button>
    <br>

</form>
<p> Kết Quả: <c:out value="${result}"/></p>

    </body>
    </html>
