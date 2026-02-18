package com.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/VerifyOtpServlet")
public class VerifyOtpServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Session safety check
        if (session == null || session.getAttribute("otp") == null) {
            response.sendRedirect("forgot-password.jsp");
            return;
        }

        int userOtp = Integer.parseInt(request.getParameter("otp"));
        int sessionOtp = (int) session.getAttribute("otp");
        long expiryTime = (long) session.getAttribute("otpExpiry");

        // OTP expiry check
        if (System.currentTimeMillis() > expiryTime) {
            session.invalidate();
            response.sendRedirect("otp-verify.jsp?error=expired");
            return;
        }

        // OTP match check
        if (userOtp != sessionOtp) {
            response.sendRedirect("otp-verify.jsp?error=invalid");
            return;
        }

        // OTP verified successfully
        response.sendRedirect("reset-password.jsp");
    }
}
