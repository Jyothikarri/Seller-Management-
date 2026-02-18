<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Verify OTP</title>

<style>

body{
    font-family:'Segoe UI', Arial;
    background: linear-gradient(135deg,#6B2C91 0%, #9C4DC5 100%);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    margin:0;
}

.box{
    width:400px;
    background:white;
    padding:40px;
    border-radius:28px;
    box-shadow:0 20px 60px rgba(0,0,0,0.3);
    text-align:center;
}

h2{
    color:#6B2C91;
    margin-bottom:20px;
}

input{
    width:100%;
    padding:16px;
    border-radius:14px;
    border:2px solid #E8E3F0;
    margin-top:15px;
}

input:focus{
    outline:none;
    border-color:#9C4DC5;
}

button{
    width:100%;
    padding:16px;
    margin-top:20px;
    border:none;
    border-radius:14px;
    background: linear-gradient(135deg,#6B2C91,#9C4DC5);
    color:white;
    font-weight:700;
    cursor:pointer;
}

.error{color:red;}

</style>
</head>

<body>

<div class="box">

<h2>Verify OTP</h2>

<% if("invalid".equals(request.getParameter("error"))){ %>
<p class="error">Invalid OTP</p>
<% } %>

<form action="VerifyOtpServlet" method="post">
<input type="text" name="otp" placeholder="Enter 6-digit OTP">
<button>Verify OTP</button>
</form>

</div>

</body>
</html>
