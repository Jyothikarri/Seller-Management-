package com.servlet;

import java.io.IOException;
import java.util.Properties;
import java.util.Random;

import com.dao.LoginDAO;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/SendOtpServlet")
public class SendOtpServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");

        LoginDAO dao = new LoginDAO();
        if (dao.getSellerIdByEmail(email) == -1) {
            response.sendRedirect("forgot-password.jsp?error=email");
            return;
        }

        // Generate OTP
        int otp = 100000 + new Random().nextInt(900000);

        HttpSession session = request.getSession();
        session.setAttribute("otp", otp);
        session.setAttribute("resetEmail", email);
        session.setAttribute("otpExpiry", System.currentTimeMillis() + (5 * 60 * 1000)); // 5 mins

        final String fromEmail = "yandrapujayasree2004@gmail.com";
        final String appPassword = "cipqwoyilgzqrays";

        
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session mailSession = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, appPassword);
            }
        });

        try {
            Message message = new MimeMessage(mailSession);
            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(email));
            message.setSubject("Password Reset OTP");
            message.setText(
                    "Your OTP is: " + otp +
                    "\nThis OTP is valid for 5 minutes.\n\nDreams Soft Solutions"
            );

            Transport.send(message);
            response.sendRedirect("otp-verify.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("forgot-password.jsp?error=server");
        }
    }
}
