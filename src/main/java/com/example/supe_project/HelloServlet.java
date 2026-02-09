package com.example.supe_project;

import java.io.*;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import com.example.supe_project.Models.Brand;
import com.example.supe_project.Models.Category;
import com.example.supe_project.Models.Gadget;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;


@WebServlet(name = "helloServlet", value = "/hello-servlet")
public class HelloServlet extends HttpServlet {

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/html");
        String url = "jdbc:mysql://localhost:3306/gadget_galaxy";
        String user = "root";
        String pas = "";
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(url, user, pas);
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT g.*, c.name as category_name, c.description as category_desc, " +
                     "b.name as brand_name, b.country, b.founded_year " +
                     "FROM gadgets g " +
                     "LEFT JOIN categories c ON g.category_id = c.id " +
                     "LEFT JOIN brands b ON g.brand_id = b.id " +
                     "ORDER BY g.created_at DESC");
            List<Gadget> gadgets = new ArrayList<>();

            while (rs.next()) {

                Gadget gadget = new Gadget();
                gadget.setId(rs.getInt("id"));
                gadget.setName(rs.getString("name"));
                gadget.setModel(rs.getString("model"));

                // Category
                Category category = new Category();
                category.setId(rs.getInt("category_id"));
                category.setName(rs.getString("category_name"));
                category.setDescription(rs.getString("category_desc"));
                gadget.setCategory(category);

                // Brand
                Brand brand = new Brand();
                brand.setId(rs.getInt("brand_id"));
                brand.setName(rs.getString("brand_name"));
                brand.setCountry(rs.getString("country"));
                brand.setFoundedYear(rs.getInt("founded_year"));
                gadget.setBrand(brand);

                // Other fields
                Date releaseDate = rs.getDate("release_date");
                gadget.setReleaseDate(releaseDate != null ? ((java.sql.Date) releaseDate).toLocalDate() : null);
                gadget.setPrice(rs.getBigDecimal("price"));
                gadget.setCurrency(rs.getString("currency"));
                gadget.setStockQuantity(rs.getInt("stock_quantity"));
                gadget.setIsAvailable(rs.getBoolean("is_available"));
                gadget.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
                gadget.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());

                gadgets.add(gadget);
            }
        request.setAttribute("gadgets", gadgets);


            rs.close();
            stmt.close();
            conn.close();

        } catch (Exception e) {
            System.out.println("Обшибка" + e);
        }
    }

    public void destroy() {
    }

}