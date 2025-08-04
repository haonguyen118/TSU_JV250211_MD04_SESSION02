package com.example.tsu_jv250211_md04_session02;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import static com.example.tsu_jv250211_md04_session02.ProductServlet.products;

@WebServlet(name = "productadd", value = "/productadd")
public class ProductAddServlet extends HttpServlet {



    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        int id =Integer.parseInt(req.getParameter("id")) ;
        String name = req.getParameter("name");
        String description = req.getParameter("description");
        Double price =Double.parseDouble(req.getParameter("price"));
        String image = req.getParameter("image");
        Product product = new Product( id, name,description,price,image);
        products.add(product);



        resp.sendRedirect(req.getContextPath()+"/products");
    }
}
