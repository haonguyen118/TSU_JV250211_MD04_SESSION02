package com.example.tsu_jv250211_md04_session02;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

import static com.example.tsu_jv250211_md04_session02.ProductServlet.products;

@WebServlet (name = "ProductDeleteServlet", value = "/product-delete")
public class ProductDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        System.out.println("id:"+id);
        if (id == null) {
            System.out.println("id is null");
        } else {
            products.remove(getIndexById(Integer.parseInt(id)));
            resp.sendRedirect(req.getContextPath() + "/products");

        }
    }
    public int getIndexById(int id){
        for (int i=0; i <products.size(); i++){
            if (products.get(i).getId() == id){
                return i;
            }
        }
        return -1;
    }
}
