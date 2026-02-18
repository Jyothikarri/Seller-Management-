package com.servlet;

import java.io.File;
import java.io.IOException;

import com.dao.AddProductDAO;
import com.model.AddProductModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/AddProductServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,   // 1MB
    maxFileSize = 1024 * 1024 * 5,     // 5MB per image
    maxRequestSize = 1024 * 1024 * 20  // 20MB total
)
public class AddProductServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        AddProductModel product = new AddProductModel();

        product.setVendorName(request.getParameter("vendor_name"));
        product.setProductId(Integer.parseInt(request.getParameter("product_id")));
        product.setProductName(request.getParameter("product_name"));
        product.setBrand(request.getParameter("brand"));
        product.setModel(request.getParameter("model"));
        product.setDescription(request.getParameter("description"));
        product.setColor(request.getParameter("color"));
        product.setQuantity(Integer.parseInt(request.getParameter("quantity")));
        product.setWarranty(Integer.parseInt(request.getParameter("warranty")));
        product.setStatus(request.getParameter("status"));

        /* ===== CATEGORY FIX (IMPORTANT) ===== */
        String category = request.getParameter("category");

        if ("OTHER".equalsIgnoreCase(category)) {
            String otherCategory = request.getParameter("other_category");
            if (otherCategory != null && !otherCategory.trim().isEmpty()) {
                category = otherCategory.trim();
            }
        }

        product.setCategory(category);

        /* ===== PRICE & DISCOUNT ===== */
        double price = Double.parseDouble(request.getParameter("price"));
        int discount = Integer.parseInt(request.getParameter("discount"));

        double finalPrice = price - (price * discount / 100);

        product.setPrice(price);
        product.setDiscount(discount);
        product.setFinalPrice(finalPrice);

        /* ===== MULTIPLE IMAGE UPLOAD ===== */
        String uploadPath = getServletContext().getRealPath("") + "product-images";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        StringBuilder imagePaths = new StringBuilder();

        for (Part part : request.getParts()) {
            if ("image_url".equals(part.getName())
                    && part.getSubmittedFileName() != null
                    && !part.getSubmittedFileName().isEmpty()) {

                String fileName = System.currentTimeMillis() + "_" + part.getSubmittedFileName();
                part.write(uploadPath + File.separator + fileName);

                imagePaths.append("product-images/")
                          .append(fileName)
                          .append(",");
            }
        }

        // SAFETY CHECK
        if (imagePaths.length() > 0) {
            imagePaths.deleteCharAt(imagePaths.length() - 1);
            product.setImageUrl(imagePaths.toString());
        } else {
            product.setImageUrl("");
        }

        /* ===== SAVE TO DATABASE ===== */
        AddProductDAO dao = new AddProductDAO();
        boolean result = dao.addProduct(product);

        if (result) {
            response.sendRedirect("addproduct.jsp?success=true");
        } else {
            response.sendRedirect("addproduct.jsp?error=true");
        }
    }
}