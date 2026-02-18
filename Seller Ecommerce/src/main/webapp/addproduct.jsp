<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Product | Dreams Soft Solutions</title>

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
        --success: #28a745;
        --warning: #ffc107;
        --error: #dc3545;
    }
   /* ===== SUCCESS MESSAGE INSIDE PRODUCT BOX ===== */

.success-message{
    background:#d4edda;
    color:#155724;
    padding:22px 30px;
    border-radius:18px;
    font-weight:600;
    font-size:18px;
    display:flex;
    align-items:center;
    gap:18px;
    margin:25px 0 35px 0;
    box-shadow:0 8px 20px rgba(40,167,69,0.15);
    animation:slideFade 0.4s ease;
}

.success-message .icon{
    background:#28a745;
    color:#fff;
    width:42px;
    height:42px;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:20px;
    font-weight:bold;
}

@keyframes slideFade{
    from{
        opacity:0;
        transform:translateY(-15px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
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
    .product-box {
    width: 100%;
    max-width: 900px;
    margin: 0 auto;

    background: #ffffff;            /* keep form white */
    border-radius: 32px;
    padding: 3.5rem;

    /* PURPLE BORDER */
    border: 2px solid #7b2cbf;

    /* SOFT PURPLE GLOW */
    box-shadow:
        0 0 0 1px rgba(123, 44, 191, 0.25),
        0 12px 35px rgba(123, 44, 191, 0.35);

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

    /* ===== TITLE ===== */
    .product-box h2 {
        font-size: 2.25rem;
        font-weight: 900;
        background: var(--primary-gradient);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin-bottom: 0.75rem;
        letter-spacing: -0.5px;
        text-align: center;
        position: relative;
        padding-bottom: 1.5rem;
    }

    .product-box h2::after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 50%;
        transform: translateX(-50%);
        width: 70px;
        height: 5px;
        background: var(--primary-gradient);
        border-radius: 3px;
    }

    /* ===== FORM ===== */
    form {
        animation: fadeIn 0.8s ease-out 0.2s both;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
        }
        to {
            opacity: 1;
        }
    }

    /* ===== TABLE STRUCTURE ===== */
    table {
        width: 100%;
        border-collapse: collapse;
    }

    table tr {
        animation: slideInUp 0.6s ease-out;
    }

    table tr:nth-child(n) {
        animation-delay: calc(0.05s * var(--row-index, 1));
    }

    /* ===== LABEL ROWS ===== */
    table tr td:only-child {
        padding: 1.5rem 0 0.75rem 0;
        border: none;
    }

    table tr td:only-child {
        font-weight: 700;
        color: var(--text-dark);
        font-size: 0.875rem;
        text-transform: uppercase;
        letter-spacing: 0.3px;
    }

    /* ===== INPUT ROWS ===== */
    table tr td {
        padding: 0 0 1.5rem 0;
        vertical-align: top;
    }

    /* ===== INPUT & SELECT STYLING ===== */
    input[type="text"],
    input[type="email"],
    input[type="password"],
    input[type="number"],
    input[type="file"],
    select,
    textarea {
        width: 100%;
        padding: 0.975rem 1.125rem;
        border-radius: 12px;
        border: 2px solid var(--border);
        font-size: 0.95rem;
        transition: var(--transition);
        background: #f8f9fa;
        font-family: inherit;
        color: var(--text-dark);
    }

    input[type="text"]::placeholder,
    input[type="email"]::placeholder,
    input[type="password"]::placeholder,
    input[type="number"]::placeholder,
    select::placeholder,
    textarea::placeholder {
        color: #adb5bd;
    }

    input:focus,
    select:focus,
    textarea:focus {
        outline: none;
        border-color: var(--primary-light);
        background: white;
        box-shadow: 0 0 0 5px rgba(123, 44, 191, 0.12);
        transform: translateY(-2px);
    }

    input:hover,
    select:hover,
    textarea:hover {
        border-color: var(--primary-light);
    }

    textarea {
        resize: vertical;
        min-height: 100px;
    }

    input[type="file"] {
        padding: 0.875rem;
        cursor: pointer;
    }

    input[type="file"]::file-selector-button {
        background: var(--primary-gradient);
        color: white;
        border: none;
        padding: 0.625rem 1.25rem;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 600;
        transition: var(--transition);
        margin-right: 0.75rem;
    }

    input[type="file"]::file-selector-button:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(91, 24, 154, 0.3);
    }

    /* ===== READONLY FIELDS ===== */
    input[readonly] {
        background: #f0f0f0;
        color: var(--text-light);
        cursor: not-allowed;
    }

    /* ===== INPUT HINTS ===== */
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

    /* ===== ERROR MESSAGES ===== */
    .error-message {
        font-size: 0.8rem;
        color: var(--error);
        margin-top: 0.5rem;
        display: flex;
        align-items: center;
        gap: 0.375rem;
        animation: slideInUp 0.4s ease-out;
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

    input.error,
    select.error,
    textarea.error {
        border-color: var(--error);
        background: #fff5f5;
    }

    /* ===== PRICE INFO ===== */
    .price-info {
        font-size: 0.85rem;
        color: var(--text-light);
        margin-top: 0.5rem;
        padding: 0.75rem 1rem;
        background: rgba(123, 44, 191, 0.05);
        border-radius: 8px;
        border-left: 3px solid var(--primary-light);
    }

    /* ===== IMAGE PREVIEW ===== */
    #imageCount {
        display: block;
        font-size: 0.85rem;
        color: var(--primary);
        font-weight: 600;
        margin-top: 0.75rem;
        margin-bottom: 1rem;
    }

    #previewBox {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
        gap: 12px;
        margin-top: 1rem;
        padding: 1.5rem;
        background: #f8f9fa;
        border-radius: 12px;
        border: 2px dashed var(--border);
    }

    #previewBox img {
        width: 100%;
        height: 100px;
        object-fit: cover;
        border-radius: 8px;
        box-shadow: var(--shadow-sm);
        transition: var(--transition);
    }

    #previewBox img:hover {
        transform: scale(1.05);
        box-shadow: var(--shadow-md);
    }

    /* ===== SUBMIT BUTTON ===== */
    input[type="submit"] {
        width: 100%;
        padding: 1.125rem 2rem !important;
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
        margin-top: 1.5rem;
        text-transform: none;
    }

    input[type="submit"]::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: rgba(255, 255, 255, 0.2);
        transition: var(--transition);
    }

    input[type="submit"]:hover {
        transform: translateY(-3px);
        box-shadow: 0 12px 36px rgba(91, 24, 154, 0.4);
    }

    input[type="submit"]:hover::before {
        left: 100%;
    }

    input[type="submit"]:active {
        transform: translateY(-1px);
    }

    /* ===== RESPONSIVE DESIGN ===== */
    @media (max-width: 768px) {
        .product-box {
            padding: 2.5rem;
            border-radius: 24px;
        }

        .product-box h2 {
            font-size: 1.875rem;
        }

        table tr td:only-child {
            padding: 1.25rem 0 0.625rem 0;
        }

        table tr td {
            padding: 0 0 1.25rem 0;
        }

        input,
        select,
        textarea {
            padding: 0.875rem 1rem;
            font-size: 0.9rem;
        }

        input[type="submit"] {
            padding: 1rem 1.5rem !important;
            font-size: 0.95rem;
        }

        #previewBox {
            grid-template-columns: repeat(auto-fill, minmax(80px, 1fr));
            gap: 10px;
            padding: 1rem;
        }

        #previewBox img {
            height: 80px;
        }
    }

    @media (max-width: 640px) {
        body {
            padding: 1rem;
        }

        .product-box {
            padding: 1.5rem;
            border-radius: 20px;
        }

        .product-box h2 {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
        }

        table tr td:only-child {
            font-size: 0.75rem;
            padding: 1rem 0 0.5rem 0;
        }

        input,
        select,
        textarea {
            padding: 0.75rem 0.875rem;
            font-size: 0.875rem;
            border-radius: 8px;
        }

        input[type="submit"] {
            padding: 0.875rem 1.25rem !important;
            font-size: 0.9rem;
        }

        #previewBox {
            grid-template-columns: repeat(auto-fill, minmax(70px, 1fr));
            gap: 8px;
            padding: 0.75rem;
        }

        #previewBox img {
            height: 70px;
        }

        #imageCount {
            font-size: 0.8rem;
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

    /* ===== FOCUS ANIMATION ===== */
    input:focus,
    select:focus,
    textarea:focus {
        animation: focusPulse 0.4s ease-out;
    }

    @keyframes focusPulse {
        0% {
            box-shadow: 0 0 0 0 rgba(123, 44, 191, 0.4);
        }
        70% {
            box-shadow: 0 0 0 10px rgba(123, 44, 191, 0);
        }
        100% {
            box-shadow: 0 0 0 0 rgba(123, 44, 191, 0);
        }
    }

    /* ===== SECTION DIVIDERS ===== */
    .form-section {
        margin-bottom: 2rem;
        padding-bottom: 2rem;
        border-bottom: 1px solid rgba(91, 24, 154, 0.08);
    }

    .form-section:last-child {
        border-bottom: none;
    }
    .drop-zone {
    border: 2px dashed #7b2cbf;
    border-radius: 14px;
    padding: 30px;
    text-align: center;
    cursor: pointer;
    background: #f8f9fa;
    transition: 0.3s ease;
    font-weight: 600;
    color: #5b189a;
	}
	
	.drop-zone span {
	    color: #7b2cbf;
	    text-decoration: underline;
	}
	
	.drop-zone.dragover {
	    background: #f1e9ff;
	    border-color: #5b189a;
	}
	.preview-item {
    position: relative;
	}
	
	.preview-item img {
	    width: 100%;
	    height: 100px;
	    object-fit: cover;
	    border-radius: 8px;
	}
	
	.image-order {
	    position: absolute;
	    top: 6px;
	    left: 6px;
	    background: #5b189a;
	    color: #fff;
	    font-size: 12px;
	    font-weight: 700;
	    width: 22px;
	    height: 22px;
	    border-radius: 50%;
	    display: flex;
	    align-items: center;
	    justify-content: center;
	    box-shadow: 0 2px 6px rgba(0,0,0,0.25);
	}
	
    /* ❌ REMOVE IMAGE BUTTON (TOP-RIGHT) */
	.remove-image {
	    position: absolute;
	    top: 6px;
	    right: 6px;      /* THIS puts it on the right */
	    width: 22px;
	    height: 22px;
	    background: #dc3545;
	    color: #fff;
	    border-radius: 50%;
	    font-size: 14px;
	    font-weight: bold;
	    cursor: pointer;
	    display: flex;
	    align-items: center;
	    justify-content: center;
	    z-index: 3;
	}
	
	.remove-image:hover {
	    background: #b02a37;
	    transform: scale(1.1);
	}
	/* ===== LOGOUT BUTTON ===== */
.logout-container {
    position: fixed;
    top: 20px;
    right: 30px;
    z-index: 1000;
}

.logout-btn {
    background: linear-gradient(135deg, #dc3545, #b02a37);
    color: #fff;
    padding: 10px 18px;
    border-radius: 25px;
    text-decoration: none;
    font-size: 14px;
    font-weight: 600;
    box-shadow: 0 6px 18px rgba(220, 53, 69, 0.35);
    transition: 0.3s ease;
}

.logout-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 26px rgba(220, 53, 69, 0.45);
}
/* ===== SUCCESS MESSAGE (LOGIN STYLE SAME AS SCREENSHOT) ===== */


@keyframes slideFade{
    from{
        opacity:0;
        transform:translateY(-15px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

</style>
</head>

<body>
<%
if (session == null || session.getAttribute("sellerId") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<%
String loginStatus = request.getParameter("login");
if ("success".equals(loginStatus)) {
%>

<script>
setTimeout(function(){
    const msg=document.getElementById("loginSuccessMsg");
    if(msg) msg.style.display="none";
},5000);
</script>

<%
}
%>



<div class="logout-container">
    <a href="logout" class="logout-btn">Logout</a>
</div>

<div class="product-box">
    <h2>Add Products</h2>

<%

String productSuccess = request.getParameter("success");

if ("success".equals(loginStatus)) {
%>

    <div class="success-message">
        <span class="icon">✔</span>
        Login successful. Welcome back!
    </div>

<%
}

if ("true".equals(productSuccess)) {
%>

    <div class="success-message">
        <span class="icon">✔</span>
        Product added successfully. You can add another product.
    </div>

<%
}
%>


    <form action="AddProductServlet" method="post" enctype="multipart/form-data" id="productForm">
        <table>

            <!-- ===== VENDOR NAME ===== -->
            <tr style="--row-index: 1;">
                <td>Vendor Name</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        name="vendor_name" 
                        id="vendor_name"
                        placeholder="Enter your business name"
                        required
                    >
                    <div class="input-hint">Your registered business name</div>
                </td>
            </tr>

            <!-- ===== CATEGORY ===== -->
            <tr style="--row-index: 2;">
                <td>Category</td>
            </tr>
            <tr>
                <td>
                    <select name="category" id="category" required onchange="toggleOtherCategory()">
					    <option value="">-- Select Category --</option>
					    <option value="Action Cameras">Action Cameras</option>
					    <option value="Air Conditioners">Air Conditioners</option>
					    <option value="Cameras">Cameras</option>
					    <option value="Chargers">Chargers</option>
					    <option value="Desktops">Desktops</option>
					    <option value="DSLR Cameras">DSLR Cameras</option>
					    <option value="Headphones">Headphones</option>
					    <option value="Home Theatres">Home Theatres</option>
					    <option value="Keyboards & Mouse">Keyboards & Mouse</option>
					    <option value="Laptops">Laptops</option>
					    <option value="Microwaves">Microwaves</option>
					    <option value="Mobile Phones">Mobile Phones</option>
					    <option value="Monitors">Monitors</option>
					    <option value="Power Banks">Power Banks</option>
					    <option value="Refrigerators">Refrigerators</option>
					    <option value="Routers">Routers</option>
					    <option value="Smart Phones">Smart Phones</option>
					    <option value="Smart Watches">Smart Watches</option>
					    <option value="Speakers">Speakers</option>
					    <option value="Tablets">Tablets</option>
					    <option value="Televisions">Televisions</option>
					    <option value="Washing Machines">Washing Machines</option>
					    <option value="OTHER">Other</option>
					</select>

                    <div class="input-hint">Choose the appropriate product category</div>
                </td>
            </tr>
            <tr id="otherCategoryRow" style="display:none;">
			    <td>
			        <input 
			            type="text" 
			            id="other_category"
			            name="other_category"
			            placeholder="Enter your category"
			        >
			        <div class="input-hint">Specify your custom category</div>
			    </td>
			</tr>
            

            <!-- ===== PRODUCT ID ===== -->
            <tr style="--row-index: 3;">
                <td>Product ID</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        name="product_id" 
                        id="product_id"
                        placeholder="Enter unique product ID"
                        required
                    >
                    <div class="input-hint">Unique identifier for this product</div>
                </td>
            </tr>

            <!-- ===== PRODUCT NAME ===== -->
            <tr style="--row-index: 4;">
                <td>Product Name</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        name="product_name" 
                        id="product_name"
                        placeholder="Enter product name"
                        required
                    >
                    <div class="input-hint">Clear and descriptive product name</div>
                </td>
            </tr>


            <!-- ===== BRAND & MODEL ===== -->
            <tr style="--row-index: 6;">
                <td>Brand</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        name="brand" 
                        id="brand"
                        placeholder="e.g., Apple, Samsung, Sony"
                        required
                    >
                </td>
            </tr>

            <tr style="--row-index: 7;">
                <td>Model</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        name="model" 
                        id="model"
                        placeholder="e.g., iPhone 15 Pro, Galaxy S24"
                        required
                    >
                    <div class="input-hint">Specific model number or name</div>
                </td>
            </tr>

            <!-- ===== COLOR ===== -->
            <tr style="--row-index: 8;">
                <td>Color</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        name="color" 
                        id="color"
                        placeholder="e.g., Black, Silver, Gold"
                        required
                    >
                </td>
            </tr>

            <!-- ===== PRICING ===== -->
            <tr style="--row-index: 9;">
                <td>Price (₹)</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        step="0.01" 
                        id="price" 
                        name="price"
                        placeholder="0.00"
                        onkeyup="calculateFinalPrice()"
                        required
                    >
                    <div class="input-hint">Original selling price in rupees</div>
                </td>
            </tr>

            <tr style="--row-index: 10;">
                <td>Discount (%)</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        id="discount" 
                        name="discount" 
                        value="0"
                        placeholder="0"
                        onkeyup="calculateFinalPrice()"
                    >
                    <div class="price-info">💡 Enter discount percentage (0-100%)</div>
                </td>
            </tr>

            <tr style="--row-index: 11;">
                <td>Final Price (₹)</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        id="final_price" 
                        placeholder="0.00"
                        readonly
                    >
                    <div class="price-info">✓ Automatically calculated</div>
                </td>
            </tr>

            <!-- ===== QUANTITY & WARRANTY ===== -->
            <tr style="--row-index: 12;">
                <td>Quantity in Stock</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        name="quantity" 
                        id="quantity"
                        placeholder="Number of units available"
                        required
                    >
                    <div class="input-hint">Total units available for sale</div>
                </td>
            </tr>

            <tr style="--row-index: 13;">
                <td>Warranty (Months)</td>
            </tr>
            <tr>
                <td>
                    <input 
                        type="text" 
                        name="warranty" 
                        id="warranty"
                        placeholder="e.g., 12, 24"
                        required
                    >
                    <div class="input-hint">Product warranty period in months</div>
                </td>
            </tr>
            
            <!-- ===== DESCRIPTION ===== -->
            <tr style="--row-index: 5;">
                <td>Description</td>
            </tr>
            <tr>
                <td>
                    <textarea 
                        name="description" 
                        id="description"
                        placeholder="Describe your product features and specifications..."
                        required
                    ></textarea>
                    <div class="input-hint">Detailed product description for customers</div>
                </td>
            </tr>

            <!-- ===== PRODUCT IMAGES ===== -->
           <tr style="--row-index: 14;">
    <td>Product Images</td>
</tr>
<tr>
    <td>

        <!-- Drag & Drop Zone -->
        <div id="dropZone" class="drop-zone">
            <p>📂 Drag & drop images here or <span>click to select</span></p>
            <input 
                type="file"
                id="imageInput"
                name="image_url"
                accept="image/*"
                multiple
                hidden
                required
            >
        </div>

        <div id="imageCount"></div>
        <div id="previewBox"></div>

        <div class="input-hint">
            You can drag images from different folders (Downloads, Desktop, etc.)
        </div>

    </td>
</tr>


            <!-- ===== STATUS ===== -->
            <tr style="--row-index: 15;">
                <td>Status</td>
            </tr>
            <tr>
                <td>
                    <select name="status" id="status" required>
                        <option value="ACTIVE">Active</option>
                        <option value="INACTIVE">Inactive</option>
                    </select>
                    <div class="input-hint">Set product availability status</div>
                </td>
            </tr>

            <!-- ===== SUBMIT BUTTON ===== -->
            <tr style="--row-index: 16;">
                <td>
                    <input type="submit" value="Add Product">
                </td>
            </tr>

        </table>
    </form>
</div>

<script>
	const dropZone = document.getElementById("dropZone");
	const imageInput = document.getElementById("imageInput");
	const previewBox = document.getElementById("previewBox");
	const imageCount = document.getElementById("imageCount");
	
	let selectedFiles = [];
	
	window.addEventListener("load", () => {
	    selectedFiles = [];
	    previewBox.innerHTML = "";
	    imageInput.value = "";
	});

	
	/* Click opens file picker */
	dropZone.addEventListener("click", () => imageInput.click());
	
	/* Drag events */
	dropZone.addEventListener("dragover", e => {
	    e.preventDefault();
	    dropZone.classList.add("dragover");
	});
	
	dropZone.addEventListener("dragleave", () => {
	    dropZone.classList.remove("dragover");
	});
	
	dropZone.addEventListener("drop", e => {
	    e.preventDefault();
	    dropZone.classList.remove("dragover");
	    addFiles(e.dataTransfer.files);
	});
	
	/* Normal file selection */
	imageInput.addEventListener("change", () => {
	    addFiles(imageInput.files);
	});
	
	/* Add files */
	function addFiles(files) {
    for (let file of files) {
        selectedFiles.push(file);
        previewImage(file);
    }
    updateImageCount();
}


	
	/* IMPORTANT: Attach files before submit */
	document.getElementById("productForm").addEventListener("submit", function () {
	    const dataTransfer = new DataTransfer();
	    selectedFiles.forEach(file => dataTransfer.items.add(file));
	    imageInput.files = dataTransfer.files;
	});

    // ===== PRICE CALCULATION ===== //
    function calculateFinalPrice() {
        let price = parseFloat(document.getElementById("price").value) || 0;
        let discount = parseFloat(document.getElementById("discount").value) || 0;

        // Validate discount range
        if (discount < 0) discount = 0;
        if (discount > 100) discount = 100;

        let finalPrice = price - (price * discount / 100);
        document.getElementById("final_price").value = finalPrice.toFixed(2);
    }

    // ===== IMAGE PREVIEW WITH ENHANCED STYLING ===== //
    function previewImage(file) {
    const reader = new FileReader();

    reader.onload = e => {
        const wrapper = document.createElement("div");
        wrapper.className = "preview-item";

        const order = document.createElement("div");
        order.className = "image-order";

        const removeBtn = document.createElement("div");
        removeBtn.className = "remove-image";
        removeBtn.innerHTML = "×";

        const img = document.createElement("img");
        img.src = e.target.result;

        removeBtn.addEventListener("click", () => {
            selectedFiles = selectedFiles.filter(f => f !== file);
            wrapper.remove();
            updateOrderNumbers();
            updateImageCount();
        });

        wrapper.appendChild(order);
        wrapper.appendChild(removeBtn);
        wrapper.appendChild(img);
        previewBox.appendChild(wrapper);

        updateOrderNumbers();
    };

    reader.readAsDataURL(file);
}
    function updateOrderNumbers() {
        const items = document.querySelectorAll(".preview-item");
        items.forEach((item, index) => {
            item.querySelector(".image-order").innerText = index + 1;
        });
    }

    function updateImageCount() {
        if (selectedFiles.length > 0) {
            imageCount.innerText = `✓ ${selectedFiles.length} image(s) selected`;
            imageCount.style.color = "green";
        } else {
            imageCount.innerText = "";
        }
    }



    // ===== FORM VALIDATION ===== //
    const form = document.getElementById('productForm');

    form.addEventListener('submit', function(e) {
        const vendorName = document.getElementById('vendor_name').value.trim();
        const category = document.getElementById('category').value;
        const productId = document.getElementById('product_id').value;
        const productName = document.getElementById('product_name').value.trim();
        const description = document.getElementById('description').value.trim();
        const brand = document.getElementById('brand').value.trim();
        const model = document.getElementById('model').value.trim();
        const color = document.getElementById('color').value.trim();
        const price = parseFloat(document.getElementById('price').value);
        const quantity = parseInt(document.getElementById('quantity').value);
        const warranty = parseInt(document.getElementById('warranty').value);

        clearAllErrors();
        let isValid = true;

        // Validate vendor name
        if (vendorName.length < 3) {
            showError('vendor_name', 'Vendor name must be at least 3 characters');
            isValid = false;
        }

        // Validate category
        if (!category) {
            showError('category', 'Please select a category');
            isValid = false;
        }

        // Validate product name
        if (productName.length < 3) {
            showError('product_name', 'Product name must be at least 3 characters');
            isValid = false;
        }

        // Validate description
        if (description.length < 10) {
            showError('description', 'Description must be at least 10 characters');
            isValid = false;
        }

        // Validate price
        if (price <= 0) {
            showError('price', 'Price must be greater than 0');
            isValid = false;
        }

        // Validate quantity
        if (quantity <= 0) {
            showError('quantity', 'Quantity must be greater than 0');
            isValid = false;
        }

        // Validate warranty
        if (warranty < 0) {
            showError('warranty', 'Warranty cannot be negative');
            isValid = false;
        }

        if (!isValid) {
            e.preventDefault();
            return false;
        }
    });

    function showError(elementId, message) {
        const element = document.getElementById(elementId);
        if (element) {
            element.classList.add('error');
            const errorDiv = document.createElement('div');
            errorDiv.className = 'error-message';
            errorDiv.textContent = message;
            element.parentElement.appendChild(errorDiv);
        }
    }

    function clearAllErrors() {
        document.querySelectorAll('input, select, textarea').forEach(el => {
            el.classList.remove('error');
            const errorMsg = el.parentElement.querySelector('.error-message');
            if (errorMsg) errorMsg.remove();
        });
    }

    // ===== FOCUS ANIMATIONS ===== //
    document.querySelectorAll('input, select, textarea').forEach(input => {
        input.addEventListener('focus', function() {
            if (this.type !== 'submit') {
                this.parentElement.style.transform = 'scale(1.01)';
            }
        });
        input.addEventListener('blur', function() {
            this.parentElement.style.transform = 'scale(1)';
        });
    });

    // ===== NUMERIC INPUT FORMATTING ===== //
    document.getElementById('price').addEventListener('input', function(e) {
        if (this.value < 0) this.value = 0;
    });

    document.getElementById('discount').addEventListener('input', function(e) {
        if (this.value < 0) this.value = 0;
        if (this.value > 100) this.value = 100;
    });

    document.getElementById('quantity').addEventListener('input', function(e) {
        if (this.value < 0) this.value = 0;
    });

    document.getElementById('warranty').addEventListener('input', function(e) {
        if (this.value < 0) this.value = 0;
    });

    // ===== INITIAL PRICE CALCULATION ===== //
    window.addEventListener('load', function() {
        calculateFinalPrice();
    });
    
    function toggleOtherCategory() {
        const category = document.getElementById("category").value;
        const otherRow = document.getElementById("otherCategoryRow");
        const otherInput = document.getElementById("other_category");

        if (category === "OTHER") {
            otherRow.style.display = "table-row";
            otherInput.required = true;
        } else {
            otherRow.style.display = "none";
            otherInput.required = false;
            otherInput.value = "";
        }
    }
    setTimeout(function() {
        document.querySelectorAll('.success-message').forEach(function(el) {
            el.style.transition = "opacity 0.5s ease";
            el.style.opacity = "0";
            setTimeout(() => el.remove(), 500);
        });
    }, 5000);

</script>

</body>
</html>