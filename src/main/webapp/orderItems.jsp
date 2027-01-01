<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    body { background-color: #f1f5f9; color: #334155; }
    .detail-card { border: none; border-radius: 15px; background: #ffffff; box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1); }
    .status-pill { padding: 6px 16px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; text-transform: capitalize; }
    .bg-pending { background-color: #fef3c7; color: #92400e; }
    .bg-confirm { background-color: #dcfce7; color: #166534; }
    .bg-shipping { background-color: #e0f2fe; color: #075985; }
    .bg-delivered { background-color: #f0fdf4; color: #15803d; border: 1px solid #bbf7d0; }
    .table thead { background-color: #1e293b; color: #ffffff; }
    .info-label { color: #64748b; font-size: 0.75rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.05em; }
    .info-value { font-weight: 600; color: #1e293b; margin-top: 4px; }
</style>

<div class="container py-5">
    <!-- Header Section -->
    <div class="row mb-4 align-items-center">
        <div class="col">
            <h2 class="fw-bold mb-0">Order Detail</h2>
            <span class="text-muted small">Reference ID: #${order.id}</span>
        </div>
        <div class="col-auto">
            
            <span class="status-pill 
                <c:choose>
                    <c:when test="${order.status == 'pending'}">bg-pending</c:when>
                    <c:when test="${order.status == 'delivered'}">bg-delivered</c:when>
                    <c:when test="${order.status == 'shipping'}">bg-shipping</c:when>
                    <c:otherwise>bg-confirm</c:otherwise>
                </c:choose>">
                ${order.status}
            </span>
        </div>
    </div>

    <!-- Summary Info Cards -->
    <div class="row g-3 mb-5">
        <div class="col-md-4">
            <div class="p-4 bg-white rounded-4 shadow-sm border">
                <div class="info-label"><i class="bi bi-person me-2"></i>Customer</div>
                
                <div class="info-value">${not empty order.user.name ? order.user.name : "Guest User"}</div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="p-4 bg-white rounded-4 shadow-sm border">
                <div class="info-label"><i class="bi bi-calendar-event me-2"></i>Order Date</div>
                <div class="info-value">${order.orderDate}</div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="p-4 bg-white rounded-4 shadow-sm border text-md-end">
                <div class="info-label">Total Amount Due</div>
                <div class="info-value text-primary fs-4">$ ${order.total}</div>
            </div>
        </div>
    </div>

    <!-- Purchased Items Table -->
    <div class="card detail-card overflow-hidden">
        <div class="card-body p-0">
            <div class="p-4 border-bottom bg-light">
                <h5 class="fw-bold m-0"><i class="bi bi-box-seam me-2"></i>Purchased Items</h5>
            </div>
            <div class="table-responsive">
                <table class="table table-hover mb-0 align-middle">
                    <thead class="table-light">
                        <tr class="small text-uppercase">
                            <th class="ps-4">No.</th>
                            <th>Product Details</th>
                            <th class="text-center">Quantity</th>
                            <th class="text-end">Unit Price</th>
                            <th class="text-end pe-4">Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Calculation logic starts here -->
                        <c:set var="tempTotal" value="0" />
                        <c:forEach var="item" items="${orderItems}" varStatus="s">
                            <tr>
                                <td class="ps-4 text-muted">${s.count}</td>
                                <td>
                                    <div class="fw-bold text-dark">${item.product.name}</div>
                                    <small class="text-muted">ID: ${item.product.id}</small>
                                </td>
                                <td class="text-center">
                                    <span class="badge bg-secondary-subtle text-secondary rounded-pill px-3">${item.quantity}</span>
                                </td>
                                <td class="text-end text-muted">$ ${item.price}</td>
                                <td class="text-end pe-4 fw-bold text-dark">$ ${item.quantity * item.price}</td>
                            </tr>
                            <c:set var="tempTotal" value="${tempTotal + (item.quantity * item.price)}" />
                        </c:forEach>
                    </tbody>
                    <tfoot class="bg-light-subtle">
                        <tr class="fw-bold border-top">
                            <td colspan="4" class="text-end py-4">Final Amount:</td>
                            <td class="text-end pe-4 py-4 text-primary fs-5">$ ${tempTotal}</td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>
    </div>

    <!-- Footer Action -->
    <div class="mt-5 d-flex justify-content-between align-items-center">
		<a href="dashboard?mode=ORDERS" class="btn btn-outline-dark rounded-pill px-4 shadow-sm">
		    <i class="bi bi-arrow-left me-2"></i>Back to Order List
		</a>    
    </div>
</div>


<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">