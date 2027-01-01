<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="row g-5 mt-2">
    <div class="col-md-6">
        <div class="p-4 border rounded bg-light text-center">
            <img src="${productImage.imagePath == null ? 'admin/uploads/products/default.png' : productImage.imagePath}" 
                 class="img-fluid rounded shadow-sm" style="max-height: 450px;" alt="${product.name}">
        </div>
    </div>

    <div class="col-md-6">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="home" class="text-dark">Home</a></li>
                <li class="breadcrumb-item active text-muted">${product.name}</li>
            </ol>
        </nav>

        <h1 class="display-5 fw-bold mb-3">${product.name}</h1>
        <h3 class="text-primary mb-4">${product.price} MMK</h3>
        <hr>

        <form action="carts" method="post" class="mt-4">
            <input type="hidden" name="productId" value="${product.id}">
            
            <div class="mb-4">
                <label class="form-label fw-bold">Order Quantity</label>
                <div class="input-group" style="width: 150px;">
                    <input id="qty" name="qty" type="number" class="form-control text-center" 
                           value="${product.stock > 0 ? 1 : 0}" 
			                min="${product.stock > 0 ? 1 : 0}" 
			                max="${product.stock}"
			                ${product.stock <= 0 ? 'disabled' : ''}>
                </div>
                <c:if test="${product.stock > 0}">
            		<small class="text-muted">Available stock: ${product.stock} items</small>
        		</c:if>
            </div>

            <div class="d-grid gap-3">
                <c:choose>
            <c:when test="${product.stock > 0}">
                <button type="submit" name="mode" value="ADD" class="btn btn-dark btn-lg rounded-pill">
                    <i class="fas fa-cart-plus me-2"></i>ADD TO CART
                </button>
                <button type="submit" name="mode" value="ORDER" class="btn btn-info text-white btn-lg rounded-pill">
                    <i class="fas fa-bolt me-2"></i>ORDER NOW
                </button>
            </c:when>
            <c:otherwise>
                <button type="button" class="btn btn-danger btn-lg rounded-pill" disabled>
                    <i class="fas fa-exclamation-circle me-2"></i>OUT OF STOCK
                </button>
                <div class="alert alert-warning mt-2 py-2 text-center">
                    <small>Sorry, This product is out of stock now</small>
                </div>
            </c:otherwise>
        </c:choose>
            </div>
        </form>
    </div>
</div>