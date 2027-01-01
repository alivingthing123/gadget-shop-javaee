<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container mt-4">

    <h2>Order History</h2>

    <c:if test="${not empty orders}">
        <c:forEach var="order" items="${orders}">
            <div class="card mb-3">
                <div class="card-header">
                    <strong>Order ID:</strong> ${order.id} 
                    <span class="float-end"><strong>Status:</strong> ${order.status}</span>
                </div>
                <div class="card-body">
                    <p><strong>Order Date:</strong> ${order.orderDate}</p>
                    <p><strong>Total:</strong> $${order.total}</p>

                    <h5>Items</h5>
                    <c:if test="${not empty order.items}">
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
                                <c:forEach var="item" items="${order.items}">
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
                    <c:if test="${empty order.items}">
                        <p>No items in this order.</p>
                    </c:if>
                </div>
            </div>
        </c:forEach>
    </c:if>

    <c:if test="${empty orders}">
        <p>You have no orders yet.</p>
    </c:if>

    <a href="home" class="btn btn-primary">Back to Products</a>
</div>