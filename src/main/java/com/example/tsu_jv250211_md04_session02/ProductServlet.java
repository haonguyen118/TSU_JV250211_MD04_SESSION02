package com.example.tsu_jv250211_md04_session02;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "products", value = "/products")
public class ProductServlet extends HttpServlet {
    public static List<Product> products = new ArrayList<Product>();
    public void init() throws ServletException {
        products.add(new Product(1,"Gạo lứt","Gạo lứt giúp giảm mỡ máu",
                20000,"https://login.medlatec.vn//ImagePath/images/20211127/20211127_gao-lut-co-tot-khong-2.png"));
        products.add(new Product(2,"Lạc Rang","Lạc rang là món rất phù hợp với các bữa hàn huyên",5000,"https://danviet.ex-cdn.com/files/f1/296231569849192448/2022/8/5/lac-rang-muoi-1659687349531461745645.jpeg"));
        products.add(new Product(4,"Muối vừng","Muối vừng là món ăn dân dã truyền lại từ những năm 1945",50000,"https://cf.shopee.vn/file/85a100e6c30d8fa0535802b12f179cb1"));
    }


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    req.setAttribute("products", products);
    req.getRequestDispatcher("products.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    }
}
