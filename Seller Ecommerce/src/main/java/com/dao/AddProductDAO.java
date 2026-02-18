package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.AddProductModel;

public class AddProductDAO {

    // ADD PRODUCT
    public boolean addProduct(AddProductModel p) {

        String sql = "INSERT INTO products " +
        "(vendor_name, product_id, product_name, brand, model, category, price, discount, Final_Price, quantity, color, warranty, image_url, status, description) " +
        "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, p.getVendorName());
            ps.setInt(2, p.getProductId());
            ps.setString(3, p.getProductName());
            ps.setString(4, p.getBrand());
            ps.setString(5, p.getModel());
            ps.setString(6, p.getCategory());
            ps.setDouble(7, p.getPrice());
            ps.setInt(8, p.getDiscount());
            ps.setDouble(9, p.getFinalPrice());
            ps.setInt(10, p.getQuantity());
            ps.setString(11, p.getColor());
            ps.setInt(12, p.getWarranty());
            ps.setString(13, p.getImageUrl());
            ps.setString(14, p.getStatus());
            ps.setString(15, p.getDescription());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // VIEW ALL PRODUCTS
    public List<AddProductModel> getAllProducts() {

        List<AddProductModel> list = new ArrayList<>();

        String sql = "SELECT * FROM products ORDER BY created_at DESC";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                AddProductModel p = new AddProductModel();

                p.setVendorName(rs.getString("vendor_name"));
                p.setProductId(rs.getInt("product_id"));
                p.setProductName(rs.getString("product_name"));
                p.setBrand(rs.getString("brand"));
                p.setModel(rs.getString("model"));
                p.setCategory(rs.getString("category"));
                p.setPrice(rs.getDouble("price"));
                p.setDiscount(rs.getInt("discount"));
                p.setFinalPrice(rs.getDouble("Final_Price"));
                p.setQuantity(rs.getInt("quantity"));
                p.setColor(rs.getString("color"));
                p.setWarranty(rs.getInt("warranty"));
                p.setImageUrl(rs.getString("image_url"));
                p.setStatus(rs.getString("status"));
                p.setDescription(rs.getString("description"));

                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
