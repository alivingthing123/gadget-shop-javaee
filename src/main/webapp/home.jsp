<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gadget Shop | Slim, Sleek and Simple</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        body { 
            background-color: #ffffff; 
            font-family: 'Inter', sans-serif; 
            color: #333;
        }
        
        /* Navigation Bar */
        .navbar {
            background-color: #ffffff !important;
            border-bottom: 1px solid #f0f0f0;
            padding: 15px 0;
        }
        .navbar-brand {
            font-weight: 800;
            letter-spacing: 1px;
            color: #000 !important;
        }
        .nav-link {
            font-weight: 500;
            color: #555 !important;
            font-size: 0.9rem;
        }
        .nav-link:hover { color: #000 !important; }

        /* Section Title & Subtitle */
        .section-title {
            font-weight: 700;
            letter-spacing: 2px;
            margin-top: 50px;
            text-transform: uppercase;
        }
        .section-subtitle {
            font-style: italic;
            color: #888;
            margin-bottom: 25px;
        }

        /* Category Filter Buttons */
        .category-btn {
            border: 1px solid #ddd;
            background: transparent;
            color: #555;
            transition: all 0.2s;
            font-size: 0.85rem;
        }
        .category-btn:hover, .category-btn.active {
            background-color: #000;
            color: #fff;
            border-color: #000;
        }

        /* Product Grid */
        .product-card {
            border: none;
            border-radius: 0;
            transition: all 0.3s ease;
            background: #fff;
            text-align: center;
        }
        .product-card:hover {
            transform: translateY(-8px);
        }
        
        .img-container {
            height: 250px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            background-color: #f9f9f9;
            margin-bottom: 15px;
        }
        .product-img {
            max-width: 85%;
            max-height: 85%;
            object-fit: contain;
        }

        .product-name {
            font-size: 1rem;
            font-weight: 600;
            margin-bottom: 5px;
            color: #222;
        }
        .product-price {
            font-size: 0.95rem;
            color: #666;
            margin-bottom: 15px;
        }

        /* Buttons */
        .btn-view {
            border: 1px solid #ddd;
            background: transparent;
            color: #777;
            border-radius: 5px;
            font-size: 0.8rem;
            padding: 8px 15px;
            text-transform: uppercase;
        }
        .btn-view:hover {
            background: #f5f5f5;
            color: #333;
        }
        .btn-add {
            background-color: #1a1a1a;
            color: white;
            border-radius: 5px;
            font-size: 0.8rem;
            padding: 8px 15px;
            text-transform: uppercase;
            border: none;
        }
        .btn-add:hover {
            background-color: #333;
        }
    </style>
</head>
<body>



<div class="container text-center">
    <h2 class="section-title">Our Products</h2>
    <p class="section-subtitle">Slim, Sleek and Simple.</p>
</div>

<div class="container text-center">
    <div class="d-flex justify-content-center flex-wrap gap-2 mb-5">
        
        <a href="home" class="btn category-btn rounded-pill px-4 ${param.category == null ? 'active' : ''}">All</a>
        <a href="home?category=Case" class="btn category-btn rounded-pill px-4 ${param.category == 'Case' ? 'active' : ''}">Cases</a>
        <a href="home?category=Protector" class="btn category-btn rounded-pill px-4 ${param.category == 'Protector' ? 'active' : ''}">Protectors</a>
        <a href="home?category=Sticker" class="btn category-btn rounded-pill px-4 ${param.category == 'Sticker' ? 'active' : ''}">Stickers</a>
		<a href="home?category=Power" class="btn category-btn rounded-pill px-4 ${param.category == 'Power' ? 'active' : ''}">Cable & Charger</a>
        <a href="home?category=PowerBank" class="btn category-btn rounded-pill px-4 ${param.category == 'PowerBank' ? 'active' : ''}">Power bank</a>
        <a href="home?category=Accessory" class="btn category-btn rounded-pill px-4 ${param.category == 'Accessory' ? 'active' : ''}">Accessories</a>
        
    </div>
</div>

<div class="container pb-5">
    <div class="row g-4">
        <c:forEach var="product" items="${products}">
            <div class="col-lg-3 col-md-4 col-sm-6">
                <div class="card h-100 product-card shadow-sm p-2">
                    
                    <div class="img-container">
                        <img src="${images[product.id]}" class="card-img-top" alt="${product.name}">
                    </div>
                    
                    <div class="card-body p-2">
                        <div class="product-name">${product.name}</div>
                        <div class="product-price">${product.price} MMK</div>
                        
                        <div class="d-grid gap-2">
                            <a href="products?mode=DETAIL&id=${product.id}" class="btn btn-view">View Detail</a>
                            
                            <form action="carts" method="get">
                                <input type="hidden" name="mode" value="ADD">
                                <input type="hidden" name="productId" value="${product.id}">
                                <input type="hidden" name="qty" value="1">
                                <button type="submit" class="btn btn-add w-100">Add to Cart</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>