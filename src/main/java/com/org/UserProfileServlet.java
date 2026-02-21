package com.org;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UserProfile")
public class UserProfileServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("Login.jsp");
            return;
        }

        String email = (String) session.getAttribute("user");

        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ProjectDB", "root", "sahil123");

            /* ---------- USER PROFILE ---------- */
            String sqlUser = "SELECT * FROM User1 WHERE email=?";
            PreparedStatement psUser = con.prepareStatement(sqlUser);
            psUser.setString(1, email);
            ResultSet rsUser = psUser.executeQuery();

            if (rsUser.next()) {
                req.setAttribute("first_name", rsUser.getString("first_name"));
                req.setAttribute("last_name", rsUser.getString("last_name"));
                req.setAttribute("email", rsUser.getString("email"));
                req.setAttribute("phone", rsUser.getString("phone"));
            }

            rsUser.close();
            psUser.close();

            /* ---------- USER BOOKINGS ---------- */
            String sqlBooking = "SELECT * FROM Package_booking WHERE email=?";
            PreparedStatement psBooking = con.prepareStatement(sqlBooking);
            psBooking.setString(1, email);
            ResultSet rsBooking = psBooking.executeQuery();

            List<Map<String, Object>> bookingList = new ArrayList<>();

            while (rsBooking.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("booking_id", rsBooking.getInt("booking_id"));
                row.put("package_name", rsBooking.getString("package_name"));
                row.put("departure_date", rsBooking.getDate("departure_date"));
                row.put("travelers", rsBooking.getInt("number_of_travelers"));
                row.put("price", rsBooking.getInt("price"));
                bookingList.add(row);
            }

            req.setAttribute("bookings", bookingList);

            rsBooking.close();
            psBooking.close();
            con.close();

            RequestDispatcher rd = req.getRequestDispatcher("User_Account.jsp");
            rd.forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("index.jsp");
        }
    }
}
