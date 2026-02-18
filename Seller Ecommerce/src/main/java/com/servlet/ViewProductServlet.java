package com.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

import com.dao.AddProductDAO;
import com.model.AddProductModel;

@WebServlet("/ViewProductServlet")
public class ViewProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        AddProductDAO dao = new AddProductDAO();
        List<AddProductModel> productList = dao.getAllProducts();

        // Debug 
        System.out.println("Products fetched: " + productList.size());

        // Send data to JSP
        request.setAttribute("products", productList);

        // Forward to JSP
        request.getRequestDispatcher("viewproduct.jsp")
               .forward(request, response);
    }
}
