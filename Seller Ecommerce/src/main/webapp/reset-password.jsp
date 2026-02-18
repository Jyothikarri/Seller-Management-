<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>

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

.input-group{
    position:relative;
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
    box-shadow:0 0 0 3px rgba(156,77,197,0.1);
}

.eye{
    position:absolute;
    right:15px;
    top:50%;
    transform:translateY(-50%);
    cursor:pointer;
    font-size:14px;
    color:#6B2C91;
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
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    transform: translateY(-2px);
    box-shadow:0 10px 20px rgba(107,44,145,0.3);
}

.error{
    font-size:13px;
    text-align:left;
    margin-top:5px;
    color:red;
}

.success{
    color:green;
}

</style>
</head>

<body>

<div class="box">

<h2>Reset Password</h2>

<% if("nomatch".equals(request.getParameter("error"))){ %>
<p class="error">Passwords do not match</p>
<% } %>

<form action="ResetPasswordServlet" method="post" autocomplete="off" onsubmit="return validateForm()">

<input type="text" name="fakeuser" autocomplete="username" style="display:none">

<div class="input-group">
<input type="password" id="newPass" name="np123" placeholder="New Password" required>
<span class="eye" onclick="togglePassword('newPass')">👁</span>
</div>
<p id="passMsg" class="error"></p>

<div class="input-group">
<input type="password" id="confirmPass" name="cp123" placeholder="Confirm Password" required>
<span class="eye" onclick="togglePassword('confirmPass')">👁</span>
</div>
<p id="confirmMsg" class="error"></p>

<button type="submit">Reset Password</button>

</form>

</div>

<script>

const newPass = document.getElementById("newPass");
const confirmPass = document.getElementById("confirmPass");
const passMsg = document.getElementById("passMsg");
const confirmMsg = document.getElementById("confirmMsg");

// Strong password validation
newPass.addEventListener("input", function(){

    const value = newPass.value;

    const strongRegex =
    /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$/;

    if(value.length === 0){
        passMsg.textContent="";
        return;
    }

    if(!strongRegex.test(value)){
        passMsg.textContent="Password must contain 8+ chars, uppercase, lowercase, number & special character.";
        passMsg.classList.remove("success");
    }else{
        passMsg.textContent="Strong password ✓";
        passMsg.classList.add("success");
    }
});

// Confirm password check
confirmPass.addEventListener("input", function(){

    if(confirmPass.value !== newPass.value){
        confirmMsg.textContent="Passwords do not match";
        confirmMsg.classList.remove("success");
    }else{
        confirmMsg.textContent="Passwords match ✓";
        confirmMsg.classList.add("success");
    }
});

// Toggle password visibility
function togglePassword(id){
    const field=document.getElementById(id);
    field.type = field.type === "password" ? "text" : "password";
}

// Prevent invalid submit
function validateForm(){

    if(newPass.value !== confirmPass.value){
        confirmMsg.textContent="Passwords do not match";
        return false;
    }

    return true;
}

</script>

</body>
</html>
