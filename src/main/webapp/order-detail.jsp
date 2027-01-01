<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container mt-4">

<h2>Order Detail</h2>

<p><strong>Order ID:</strong> ${order.id}</p>
<p><strong>User:</strong> ${sessionScope.loginUser.name} (${sessionScope.loginUser.email})</p>
<p><strong>Total:</strong> $${order.total}</p>
<p><strong>Status:</strong> ${order.status}</p>
<p><strong>Order Date:</strong> ${order.orderDate}</p>

<h3>Items</h3>
<c:if test="${not empty items}">
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Product</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Subtotal</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="item" items="${items}">
                <tr>
                    <td>${item.product.name}</td>
                    <td>$${item.price}</td>
                    <td>${item.quantity}</td>
                    <td>$${item.price * item.quantity}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</c:if>
<c:if test="${empty items}">
    <p>No items in this order.</p>
</c:if>

<a href="products" class="btn btn-primary">Back to Products</a>

</div>
