<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Forgot Password</title>

<style>

body{
    font-family:'Segoe UI', Arial;
    background: linear-gradient(135deg,#6B2C91 0%, #9C4DC5 100%);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    margin:0;
    padding:15px;
}

.box{
    width:100%;
    max-width:420px;
    background:white;
    padding:40px;
    border-radius:28px;
    box-shadow:0 20px 60px rgba(0,0,0,0.3);
    text-align:center;
}

h2{
    color:#6B2C91;
    margin-bottom:15px;
}

input{
    width:100%;
    padding:16px;
    border-radius:14px;
    border:2px solid #E8E3F0;
    margin-top:15px;
    font-size:15px;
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
    font-weight:600;
    cursor:pointer;
}

/* ERROR STYLE */
.error-message{
    background:#ffe5e5;
    color:#d32f2f;
    padding:12px;
    border-radius:10px;
    margin-bottom:15px;
    font-weight:600;
}

.error{
    color:#d32f2f;
    margin-bottom:10px;
}

/* RESPONSIVE */
@media(max-width:600px){

.box{
    padding:25px;
}

h2{
    font-size:20px;
}

input{
    padding:14px;
    font-size:14px;
}

button{
    padding:14px;
}

}

</style>
</head>

<body>

<div class="box">

<h2>Reset Password</h2>

<!-- EMAIL NOT REGISTERED BELOW HEADING -->
<% if("email".equals(request.getParameter("error"))){ %>
<p class="error-message">Email not registered</p>
<% } %>

<% if("server".equals(request.getParameter("error"))){ %>
<p class="error">Something went wrong. Try again.</p>
<% } %>

<form action="SendOtpServlet" method="post">

<input type="email" name="email" placeholder="Enter registered email" required>

<button type="submit">Send OTP</button>

</form>

</div>

<script>

setTimeout(function(){

document.querySelectorAll('.error-message, .error')
.forEach(function(el){

el.style.transition="opacity 0.5s ease";
el.style.opacity="0";

setTimeout(()=>el.remove(),500);

});

},5000);

</script>

</body>
</html>
