<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>Your Cart</h2>

<c:choose>
    <c:when test="${sessionScope.cart != null && sessionScope.cart.items.size() > 0}">
        <table class="table table-striped">
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${sessionScope.cart.items}">
                    <tr>
                        <td>${item.product.name}</td>
                        <td>${item.product.price}</td>
                        <td>${item.quantity}</td>
                        <td>${item.product.price * item.quantity}</td>
                        <td>
                            <a href="carts?mode=REMOVE&productId=${item.product.id}" class="btn btn-danger btn-sm">Remove</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        <h4>Total: $${sessionScope.cart.total}</h4>
        <a href="orders?mode=CHECKOUT" class="btn btn-success">Checkout</a>
		
    </c:when>
    <c:otherwise>
        <p>Your cart is empty.</p>
        <a href="home" class="btn btn-primary">Continue Shopping</a>
    </c:otherwise>
</c:choose>