<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dreams Soft Solutions | Seller Registration</title>
    
    <style>
        /* ===== ROOT VARIABLES ===== */
        :root {
            --primary: #5b189a;
            --primary-light: #7b2cbf;
            --primary-gradient: linear-gradient(135deg, #5b189a 0%, #7b2cbf 100%);
            --text-dark: #1a1a1a;
            --text-light: #6c757d;
            --bg-light: #f5f7fa;
            --bg-lighter: #e9ecef;
            --border: #e1e4e8;
            --shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.06);
            --shadow-md: 0 8px 24px rgba(91, 24, 154, 0.12);
            --shadow-lg: 0 20px 60px rgba(91, 24, 154, 0.15);
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        /* ===== RESET & BASE ===== */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            background: linear-gradient(135deg, var(--bg-light) 0%, var(--bg-lighter) 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 2rem 1rem;
            line-height: 1.6;
            color: var(--text-dark);
        }

        /* ===== ANIMATED BACKGROUND ===== */
        body::before {
            content: '';
            position: fixed;
            top: -30%;
            right: -10%;
            width: 600px;
            height: 600px;
            background: radial-gradient(circle, rgba(123, 44, 191, 0.1) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 20s ease-in-out infinite;
            z-index: -1;
        }

        body::after {
            content: '';
            position: fixed;
            bottom: -20%;
            left: -5%;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(91, 24, 154, 0.08) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 25s ease-in-out infinite reverse;
            z-index: -1;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(30px); }
        }

        /* ===== CONTAINER ===== */
        .container {
            width: 100%;
            max-width: 1200px;
            display: grid;
            grid-template-columns: 380px 1fr;
            gap: 3rem;
            align-items: start;
            animation: slideInUp 0.8s ease-out;
        }

        @keyframes slideInUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* ===== LEFT SIDEBAR ===== */
        .sidebar {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
            position: sticky;
            top: 2rem;
        }

        /* Logo Card */
        .logo-card {
            background: white;
            border-radius: 24px;
            padding: 2.5rem 2rem;
            text-align: center;
            box-shadow: var(--shadow-md);
            transition: var(--transition);
            border: 2px solid transparent;
        }

        .logo-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-lg);
            border-color: var(--primary-light);
        }

        .logo-card img {
            width: 140px;
            height: auto;
            margin-bottom: 1.5rem;
            border-radius: 12px;
            object-fit: cover;
            transition: var(--transition);
        }

        .logo-card:hover img {
            transform: scale(1.05);
        }

        .logo-card h2 {
            font-size: 1.25rem;
            font-weight: 900;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        /* Info Card */
        .info-card {
            background: var(--primary-gradient);
            color: white;
            border-radius: 24px;
            padding: 2.5rem;
            box-shadow: 0 15px 40px rgba(91, 24, 154, 0.25);
            transition: var(--transition);
            position: relative;
            overflow: hidden;
        }

        .info-card::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -20%;
            width: 300px;
            height: 300px;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 15s ease-in-out infinite;
        }

        .info-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 50px rgba(91, 24, 154, 0.3);
        }

        .info-card h3 {
            font-size: 1.375rem;
            margin-bottom: 1.5rem;
            font-weight: 800;
            position: relative;
            z-index: 1;
        }

        .info-card ul {
            list-style: none;
            margin-bottom: 2rem;
            position: relative;
            z-index: 1;
        }

        .info-card li {
            padding: 0.875rem 0;
            font-size: 0.975rem;
            display: flex;
            align-items: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.15);
            transition: var(--transition);
        }

        .info-card li:hover {
            padding-left: 8px;
        }

        .info-card li:last-child {
            border-bottom: none;
        }

        .info-card li::before {
            content: "✓";
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 28px;
            height: 28px;
            background: rgba(255, 255, 255, 0.25);
            border-radius: 50%;
            margin-right: 0.875rem;
            font-weight: 800;
            font-size: 0.875rem;
            flex-shrink: 0;
            transition: var(--transition);
        }

        .info-card li:hover::before {
            background: rgba(255, 255, 255, 0.4);
            transform: scale(1.2) rotate(360deg);
        }

        .info-card .cta {
            background: rgba(255, 255, 255, 0.18);
            padding: 1.25rem;
            border-radius: 14px;
            text-align: center;
            font-weight: 700;
            font-size: 0.975rem;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.25);
            position: relative;
            z-index: 1;
            cursor: pointer;
            transition: var(--transition);
        }

        .info-card .cta:hover {
            background: rgba(255, 255, 255, 0.25);
            transform: translateY(-2px);
        }

        /* ===== FORM CARD ===== */
      .form-card {
		    background: #ffffff;                 /* keep form white */
		    border-radius: 32px;
		    padding: 3.5rem;
		
		    /* PURPLE BORDER */
		    border: 2px solid #7b2cbf;
		
		    /* SOFT PURPLE GLOW */
		    box-shadow:
		        0 0 0 1px rgba(123, 44, 191, 0.25),
		        0 12px 35px rgba(123, 44, 191, 0.35);
		
		    animation: slideInRight 0.8s ease-out;
		}

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(40px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .form-header {
            margin-bottom: 2.5rem;
            position: relative;
        }

        .form-title {
            font-size: 2.25rem;
            font-weight: 900;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 0.75rem;
            letter-spacing: -0.5px;
        }

        .form-subtitle {
            color: var(--text-light);
            font-size: 0.975rem;
            font-weight: 500;
        }

        .divider {
            height: 5px;
            width: 70px;
            background: var(--primary-gradient);
            border-radius: 3px;
            margin: 1.25rem 0 0 0;
        }

        /* Messages */
        .message {
            padding: 1.125rem 1.375rem;
            border-radius: 14px;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            font-size: 0.95rem;
            font-weight: 600;
            animation: slideInUp 0.4s ease-out;
        }

        .message::before {
            margin-right: 0.875rem;
            font-size: 1.375rem;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        .success {
            background: #d4edda;
            color: #155724;
            border: 2px solid #c3e6cb;
        }

        .success::before {
            content: "✓";
            background: #28a745;
            color: white;
        }

        /* Form Grid */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1.75rem;
            margin-bottom: 1.5rem;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        label {
            font-size: 0.875rem;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 0.625rem;
            display: flex;
            align-items: center;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }

        label .required {
            color: #dc3545;
            margin-left: 0.375rem;
            font-size: 1rem;
        }

        input,
        select {
            padding: 0.975rem 1.125rem;
            border-radius: 12px;
            border: 2px solid var(--border);
            font-size: 0.95rem;
            transition: var(--transition);
            background: #f8f9fa;
            font-family: inherit;
        }

        input:focus,
        select:focus {
            outline: none;
            border-color: var(--primary-light);
            background: white;
            box-shadow: 0 0 0 5px rgba(123, 44, 191, 0.12);
            transform: translateY(-2px);
        }

        input::placeholder {
            color: #adb5bd;
        }

        .input-hint {
            font-size: 0.8rem;
            color: var(--text-light);
            margin-top: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.375rem;
        }

        .input-hint::before {
            content: "ℹ";
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 16px;
            height: 16px;
            background: rgba(123, 44, 191, 0.1);
            border-radius: 50%;
            font-size: 0.75rem;
            color: var(--primary);
        }

        .error-message {
            font-size: 0.8rem;
            color: #dc3545;
            margin-top: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.375rem;
            animation: shake 0.3s ease-in-out;
        }

        .error-message::before {
            content: "⚠";
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 16px;
            height: 16px;
            background: rgba(220, 53, 69, 0.15);
            border-radius: 50%;
            font-size: 0.75rem;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-4px); }
            75% { transform: translateX(4px); }
        }

        input.error {
            border-color: #dc3545;
            background: #fff5f5;
        }

        /* Submit Button */
        .submit-btn {
            width: 100%;
            padding: 1.125rem 2rem;
            border: none;
            border-radius: 14px;
            background: var(--primary-gradient);
            color: white;
            font-size: 1.025rem;
            font-weight: 700;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: 0 8px 24px rgba(91, 24, 154, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.625rem;
            position: relative;
            overflow: hidden;
            margin-top: 1rem;
        }

        .submit-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: rgba(255, 255, 255, 0.2);
            transition: var(--transition);
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 36px rgba(91, 24, 154, 0.4);
        }

        .submit-btn:hover::before {
            left: 100%;
        }

        .submit-btn:active {
            transform: translateY(-1px);
        }

        /* Footer Links */
        .form-footer {
            margin-top: 2.5rem;
            padding-top: 1.75rem;
            border-top: 2px solid #f0f0f0;
            text-align: center;
        }

        .form-footer p {
            color: var(--text-light);
            font-size: 0.95rem;
            font-weight: 500;
        }

        .form-footer a {
            color: var(--primary-light);
            text-decoration: none;
            font-weight: 700;
            transition: var(--transition);
            position: relative;
        }

        .form-footer a::after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--primary-light);
            transition: var(--transition);
        }

        .form-footer a:hover {
            color: var(--primary);
        }

        .form-footer a:hover::after {
            width: 100%;
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 992px) {
            .container {
                grid-template-columns: 1fr;
                gap: 2rem;
            }

            .sidebar {
                position: static;
            }

            .form-card {
                padding: 2.5rem;
            }

            .form-title {
                font-size: 1.875rem;
            }
        }

        @media (max-width: 768px) {
            body {
                padding: 1.5rem 1rem;
            }

            .form-grid {
                grid-template-columns: 1fr;
                gap: 1.25rem;
            }

            .form-card {
                padding: 2rem;
                border-radius: 24px;
            }

            .form-title {
                font-size: 1.625rem;
            }

            .logo-card {
                padding: 2rem;
            }

            .logo-card img {
                width: 120px;
            }

            .sidebar {
                gap: 1.25rem;
            }

            .info-card {
                padding: 1.75rem;
            }

            .info-card h3 {
                font-size: 1.125rem;
            }

            .info-card li {
                padding: 0.75rem 0;
                font-size: 0.9rem;
            }
        }

        @media (max-width: 640px) {
            body {
                padding: 1rem;
            }

            .container {
                gap: 1.5rem;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-card {
                padding: 1.5rem;
                border-radius: 20px;
            }

            .form-title {
                font-size: 1.5rem;
            }

            .form-subtitle {
                font-size: 0.9rem;
            }

            label {
                font-size: 0.8rem;
            }

            input, select {
                padding: 0.875rem 1rem;
                font-size: 0.9rem;
            }

            .submit-btn {
                padding: 1rem 1.5rem;
                font-size: 0.95rem;
            }

            .logo-card {
                padding: 1.5rem;
            }

            .logo-card img {
                width: 100px;
                margin-bottom: 1rem;
            }

            .logo-card h2 {
                font-size: 1.1rem;
            }

            .info-card {
                padding: 1.5rem;
            }

            .info-card h3 {
                font-size: 1rem;
                margin-bottom: 1rem;
            }

            .info-card li {
                padding: 0.625rem 0;
                font-size: 0.85rem;
            }

            .info-card li::before {
                width: 24px;
                height: 24px;
            }

            .info-card .cta {
                padding: 1rem;
                font-size: 0.9rem;
            }

            .form-footer p {
                font-size: 0.9rem;
            }

            .form-footer a {
                font-size: 0.95rem;
            }
        }

        /* ===== ANIMATIONS ===== */
        @keyframes slideInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

    </style>
</head>

<body>
    <%
        String error = request.getParameter("error");
        String success = request.getParameter("success");
    %>

    <div class="container">
        
        <!-- ===== LEFT SIDEBAR ===== -->
        <aside class="sidebar">
            
            <!-- Logo -->
            <div class="logo-card">
                <img src="images/dreams-soft-logo.jpeg" alt="Dreams Soft Solutions Logo">
                <h2>Dreams Soft Solutions</h2>
            </div>
            
            <!-- Info -->
            <div class="info-card">
                <h3>Why Join Us?</h3>
                <ul>
                    <li>Secure Seller Registration</li>
                    <li>GST Verified Sellers</li>
                    <li>Fast Onboarding Process</li>
                    <li>Trusted Business Platform</li>
                </ul>
                <div class="cta">Create Your Seller Account Now</div>
            </div>
            
        </aside>
        
        <!-- ===== REGISTRATION FORM ===== -->
        <main class="form-card">
            
            <div class="form-header">
                <h1 class="form-title">Seller Registration</h1>
                <div class="divider"></div>
                <p class="form-subtitle">Join our trusted marketplace and start selling today</p>
            </div>
            
            <!-- Success Message -->
            <% if ("registered".equals(success)) { %>
                <div class="message success">
                    Registration successful! Please proceed to login.
                </div>
            <% } %>
            
            <form action="RegisterServlet" method="post">
                
                <div class="form-grid">
                    
                    <!-- Username -->
                    <div class="form-group">
                        <label>
                            Username
                            <span class="required">*</span>
                        </label>
                        <input 
                            type="text" 
                            name="username" 
                            placeholder="Enter username"
                            value="<%= request.getParameter("username")!=null ? request.getParameter("username") : "" %>"
                            required
                            autocomplete="username"
                        >
                    </div>
                    
                    <!-- GST Number -->
                    <div class="form-group">
                        <label>
                            GST Number
                            <span class="required">*</span>
                        </label>
                        <input 
                            type="text" 
                            name="gstnumber" 
                            placeholder="22AAAAA0000A1Z5"
                            style="text-transform: uppercase"
                            maxlength="15"
                            value="<%= request.getParameter("gstnumber")!=null ? request.getParameter("gstnumber") : "" %>"                          
                            required
                            class="<%= "gst".equals(error) ? "error" : "" %>"
                        >
                       <% if ("gst".equals(error)) { %>

    <div class="error-message">
        GST number must be exactly 15 characters
    </div>

<% } else if ("gst_exists".equals(error)) { %>

    <div class="error-message">
        GST number already registered
    </div>

<% } else { %>

    <div class="input-hint">
        15-digit GST identification number
    </div>

<% } %>

                    </div>
                    
                    <!-- Email -->
                    <div class="form-group">
                        <label>
                            Email Address
                            <span class="required">*</span>
                        </label>
                        <input 
                            type="email" 
                            name="email" 
                            placeholder="you@example.com"
                            value="<%= request.getParameter("email")!=null ? request.getParameter("email") : "" %>"
                            required
                            autocomplete="email"
                        >
                    </div>
                    
                   <!-- Phone Number -->
<div class="form-group">
    <label>
        Phone Number
        <span class="required">*</span>
    </label>

    <input 
        type="tel"
        name="phoneno"
        placeholder="9876543210"
        maxlength="10"
        value="<%= request.getParameter("phoneno")!=null ? request.getParameter("phoneno") : "" %>"

        required
        autocomplete="tel"
        oninput="this.value = this.value.replace(/[^0-9]/g,'')"
        class="<%= "phone".equals(error) ? "error" : "" %>"
    >

   <% if ("phone".equals(error)) { %>

<div class="error-message">
Enter a valid 10-digit Indian mobile number
</div>

<% } else if ("phone_exists".equals(error)) { %>

<div class="error-message">
Phone number already registered
</div>

<% } %>

</div>

                    
                    <!-- Password -->
                    <div class="form-group full-width">
                        <label>
                            Create Password
                            <span class="required">*</span>
                        </label>
                        <input 
                            type="password" 
                            name="password" 
                            placeholder="Enter a strong password"
                            required
                            autocomplete="new-password"
                            class="<%= "weak_pass".equals(error) ? "error" : "" %>"
                        >
                        <% if ("weak_pass".equals(error)) { %>
                            <div class="error-message">
                                Password must contain uppercase, lowercase, number & special character
                            </div>
                        <% } else { %>
                            <div class="input-hint">
                                Use 8+ characters with a mix of letters, numbers & symbols
                            </div>
                        <% } %>
                    </div>
                    
                    <!-- Confirm Password -->
                    <div class="form-group full-width">
                        <label>
                            Confirm Password
                            <span class="required">*</span>
                        </label>
                        <input 
                            type="password" 
                            name="confirm_password" 
                            placeholder="Re-enter your password"
                            required
                            autocomplete="new-password"
                            class="<%= "pass_mismatch".equals(error) ? "error" : "" %>"
                        >
                        <% if ("pass_mismatch".equals(error)) { %>
                            <div class="error-message">Passwords do not match</div>
                        <% } %>
                    </div>
                    
                </div>
                
                <button type="submit" class="submit-btn">
                    Register & Continue
                    <span>→</span>
                </button>
                
            </form>
            
            <div class="form-footer">
                <p>
                    Already have an account? 
                    <a href="login.jsp">Login here</a>
                </p>
            </div>
            
        </main>
        
    </div>

   <script>

// ===== PROFESSIONAL PASSWORD UI =====

// ===== PROFESSIONAL PASSWORD UI =====

const passwordField = document.querySelector('input[name="password"]');
const confirmField = document.querySelector('input[name="confirm_password"]');

// checklist create
const checklist = document.createElement("div");
checklist.className = "password-checklist";

checklist.innerHTML = `
<div id="check-length">✖ Minimum 8 characters</div>
<div id="check-upper">✖ Uppercase letter</div>
<div id="check-lower">✖ Lowercase letter</div>
<div id="check-number">✖ Number</div>
<div id="check-special">✖ Special character</div>
`;

passwordField.parentElement.appendChild(checklist);

// confirm message
const matchMsg = document.createElement("div");
matchMsg.className = "match-msg";
confirmField.parentElement.appendChild(matchMsg);

passwordField.addEventListener("input", checkPassword);
confirmField.addEventListener("input", checkPassword);

function checkPassword(){

const pass = passwordField.value;
const confirm = confirmField.value;

const length = pass.length >= 8;
const upper = /[A-Z]/.test(pass);
const lower = /[a-z]/.test(pass);
const number = /\d/.test(pass);
const special = /[@$!%*?&]/.test(pass);

// checklist update
updateCheck("check-length", length);
updateCheck("check-upper", upper);
updateCheck("check-lower", lower);
updateCheck("check-number", number);
updateCheck("check-special", special);

// strong password hint
const hintText = passwordField.parentElement.querySelector(".input-hint");

if(hintText){

if(length && upper && lower && number && special){

hintText.style.color = "#28a745";
hintText.innerHTML = "✔ Strong password";
hintText.classList.add("strong");

}else{

hintText.style.color = "#6c757d";
hintText.innerHTML = "Use 8+ characters with a mix of letters, numbers & symbols";
hintText.classList.remove("strong");

}

}

// confirm password match
if(confirm.length>0){

if(pass === confirm){

confirmField.style.borderColor="#28a745";
matchMsg.style.color="#28a745";
matchMsg.innerHTML="✔ Passwords match";

}else{

confirmField.style.borderColor="#dc3545";
matchMsg.style.color="#dc3545";
matchMsg.innerHTML="✖ Passwords do not match";

}

}else{

matchMsg.innerHTML="";

}

}
function updateCheck(id, condition){

	const el = document.getElementById(id);
	if(!el) return;

	const text = el.innerText.replace(/^✔|✖/,'').trim();

	if(condition){

	el.classList.add("valid");
	el.innerHTML = "✔ " + text;

	}else{

	el.classList.remove("valid");
	el.innerHTML = "✖ " + text;

	}

	}


</script>
<script>

// ===== COMMON ERROR FUNCTIONS =====

function addLiveError(input,msg){

removeLiveError(input);

const err=document.createElement("div");
err.className="error-message live-error";
err.innerText=msg;

input.parentElement.appendChild(err);

}

function removeLiveError(input){

let old=input.parentElement.querySelector(".live-error");
if(old) old.remove();

}





// ===== PHONE LIVE VALIDATION =====

const phoneInput=document.querySelector('input[name="phoneno"]');

phoneInput.addEventListener("blur",function(){

removeLiveError(this);

if(this.value.length!==10){

addLiveError(this,"Enter 10 digit phone number");
return;

}

// SERVER duplicate check
fetch("RegisterServlet?check=phone&phone="+this.value) 

.then(res=>res.text())
.then(data=>{

if(data==="exists"){

addLiveError(phoneInput,"Phone number already registered");

}

});

});



// ===== GST LIVE VALIDATION =====

const gstInput=document.querySelector('input[name="gstnumber"]');

gstInput.addEventListener("blur",function(){

removeLiveError(this);

if(this.value.length!==15){

addLiveError(this,"GST must be 15 characters");
return;

}

// SERVER duplicate check
fetch("RegisterServlet?check=gst&gst="+this.value)

.then(res=>res.text())
.then(data=>{

if(data==="exists"){

addLiveError(gstInput,"GST number already registered");

}

});

});

//===== EMAIL LIVE CHECK =====

const emailInput=document.querySelector('input[name="email"]');

emailInput.addEventListener("blur",function(){

if(this.value.trim()==="") return;

fetch("RegisterServlet?check=email&email="+this.value)

.then(res=>res.text())
.then(data=>{

removeLiveError(this);

if(data==="exists"){

addLiveError(this,"Email already registered");

}

});

});

</script>


</body>
</html>