<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>

    .card {
        border: none;
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.05);
        background: #ffffff;
    }

</style>


    <!-- Table Section -->
    <div class="card border-0 shadow-sm overflow-hidden">
        <div class="card-header bg-white border-0 p-4 d-flex justify-content-between align-items-center">
            <h5 class="fw-bold m-0">Recent Transactions</h5>
            <a href="#" class="btn btn-outline-primary btn-sm rounded-pill px-3">View All</a>
        </div>
        <div class="table-responsive px-4 pb-4">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light">
                    <tr class="small text-uppercase text-secondary">
                        <th class="border-0">Order ID</th>
                        <th class="border-0">Customer</th>
                        <th class="border-0">Total</th>
                        <th class="border-0 text-end">Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="order" items="${recentOrders}">
                        <tr>
                            <td class="fw-bold">#${order.id}</td>
                            <td>${order.user.name}</td>
                            <td>${order.total} MMK</td>
                            <td class="text-end">
                                <span class="badge rounded-pill ${order.status == 'Delivered' ? 'bg-success-subtle text-success' : 'bg-warning-subtle text-warning'} ">
                                    ${order.status}
                                </span>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    // ... (Chart JavaScript code stays the same)
</script>