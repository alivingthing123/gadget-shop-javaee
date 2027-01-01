<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${not empty pageTitle ? pageTitle : 'Gadget Shop'}</title>
    
    <link href="css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        body {
            background-color: #f8f9fa;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        main {
            flex: 1; 
        }
        .navbar-brand {
            font-weight: 720;
            letter-spacing: 1px;
        }
        
        .cart-badge {
            font-size: 0.65rem;
            padding: 0.25em 0.45em;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand text-dark" href="home">
                <i class="fas fa-bolt me-2"></i>H TECH
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="home">Home</a>
                    </li>
                </ul>
                
                <div class="d-flex align-items-center">
                    <!-- Shopping Cart Icon -->
                    <a href="carts?mode=VIEW" class="text-dark me-3 position-relative text-decoration-none">
                        <i class="fas fa-shopping-cart fs-5"></i>
                        <c:if test="${not empty sessionScope.cart and sessionScope.cart.count > 0}">
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger cart-badge">
                                ${sessionScope.cart.count}
                            </span>
                        </c:if>
                    </a>

           <c:choose>
			    <c:when test="${not empty sessionScope.loginUser}">
			        <!--  User name  -->
			        <a href="users?mode=CHANGE" class="text-decoration-none text-dark me-3 small">
				    <i class="fas fa-user-circle me-1"></i> ${sessionScope.loginUser.name}
				</a>
			        
			        <!-- Logout Button -->
			        <a href="login?mode=LOGOUT" class="btn btn-outline-danger btn-sm rounded-pill px-3">Logout</a>
			    </c:when>
			    <c:otherwise>
			        <!-- Login Button -->
			        <a href="login?mode=LOGIN" class="btn btn-info btn-sm text-white rounded-pill px-3">Login</a>
			    </c:otherwise>
			</c:choose>
                </div>
            </div>
        </div>
    </nav>

    <main class="container my-5">
        <c:if test="${not empty pageContent}">
            <jsp:include page="${pageContent}" />
        </c:if>
    </main>
    

    <footer class="bg-white border-top py-4 mt-auto">
        <div class="container text-center">
            <p class="text-muted mb-0 small">&copy; 2026 H Tech Gadget Store. All rights reserved.</p>
        </div>
    </footer>

    <script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>