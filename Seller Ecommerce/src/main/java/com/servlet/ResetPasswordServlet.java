package com.servlet;

import java.io.IOException;

import com.dao.LoginDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Session safety
        if (session == null || session.getAttribute("resetEmail") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("resetEmail");
        String newPassword = request.getParameter("np123");
        String confirmPassword = request.getParameter("cp123");


        if (!newPassword.equals(confirmPassword)) {
            response.sendRedirect("reset-password.jsp?error=nomatch");
            return;
        }

        // Update password
        LoginDAO dao = new LoginDAO();
        dao.updatePasswordByEmail(email, newPassword);

        // Clear session after reset
        session.invalidate();

        response.sendRedirect("login.jsp?success=reset");
    }
}
