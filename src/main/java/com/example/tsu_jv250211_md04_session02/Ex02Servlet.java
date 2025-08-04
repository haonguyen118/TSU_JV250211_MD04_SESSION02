package com.example.tsu_jv250211_md04_session02;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ex02", value = "/ex02")
public class Ex02Servlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("age",20);
        RequestDispatcher rd = request.getRequestDispatcher("ex02.jsp");
        rd.forward(request, response);
    }
}
