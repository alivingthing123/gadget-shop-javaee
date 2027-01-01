<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    :root { --primary-dark: #1e293b; --bg-light: #f8fafc; }
    body { background-color: var(--bg-light); font-family: 'Inter', sans-serif; }
    .card { border: none; border-radius: 12px; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1); background: white; }
    .table thead { background-color: var(--primary-dark); color: #ffffff; }
    .status-pill { padding: 0.35rem 0.8rem; border-radius: 50px; font-size: 0.75rem; font-weight: 600; display: inline-block; }
    .bg-pending { background-color: #fef3c7; color: #92400e; }
    .bg-confirm { background-color: #dcfce7; color: #166534; }
    .bg-shipping { background-color: #e0f2fe; color: #075985; }
    .bg-delivered { background-color: #f1f5f9; color: #475569; border: 1px solid #cbd5e1; }
    .action-btn { border-radius: 8px; transition: 0.2s; }
    .action-btn:hover { transform: translateY(-2px); }
</style>

<div class="container-fluid px-4 py-5">
    <div class="mb-4">
        <h2 class="fw-bold text-dark">Orders Management</h2>
	</div>
    <div class="card p-3">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th class="text-center">ID</th>
                        <th>Customer</th>
                        <th>Total</th>
                        <th>Date</th>
                        <th class="text-center">Status</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="order" items="${orders}">
                        <tr>
                            <td class="text-center fw-bold text-muted">#${order.id}</td>
                            <td>
                                <div class="fw-semibold">${order.user.name}</div>
                            </td>
                            <td class="fw-bold">$ ${order.total}</td>
                            <td><small class="text-muted">${order.orderDate}</small></td>
                            <td class="text-center">
                                <span class="status-pill bg-${order.status}">${order.status}</span>
                            </td>
                            <td class="text-center">
                                
                                <button 
                                    class="btn btn-outline-warning btn-sm action-btn editBtn"
                                    data-id="${order.id}"
                                    data-status="${order.status}"
                                    data-bs-toggle="modal"
                                    data-bs-target="#editStatusModal">
                                    <i class="bi bi-pencil-square"></i> Edit
                                </button>
                                <a href="dashboard?id=${order.id}&mode=ITEMS" class="btn btn-primary btn-sm action-btn ms-1">View</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- ================= EDIT STATUS MODAL ================= -->
<div class="modal fade" id="editStatusModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-0 shadow">
      <div class="modal-header bg-dark text-white">
        <h5 class="modal-title">Update Order Status</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <form action="dashboard" method="post">
        <div class="modal-body p-4">
          <!-- Hidden Inputs -->
          <input type="hidden" name="id" id="orderId">
          <input type="hidden" name="mode" value="EDITO">

          <div class="mb-4 text-center">
             <p class="text-muted">Updating Status for Order <span id="displayOrderId" class="fw-bold text-primary"></span></p>
          </div>

          <div class="mb-3">
            <label class="form-label fw-bold small text-uppercase">Choose New Status</label>
            <select class="form-select form-select-lg" name="status" id="orderStatus" required>
              <option value="pending">🟡 Pending</option>
              <option value="confirm">🟢 Confirm</option>
              <option value="shipping">🔵 Shipping</option>
              <option value="delivered">⚪ Delivered</option>
            </select>
          </div>
        </div>
        <div class="modal-footer bg-light">
          <button type="button" class="btn btn-secondary rounded-pill" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-success rounded-pill px-4">Update Status</button>
        </div>
      </form>
    </div>
  </div>
</div>

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
   
    document.addEventListener("DOMContentLoaded", function() {
        const editButtons = document.querySelectorAll(".editBtn");
        editButtons.forEach(button => {
            button.addEventListener("click", function () {
                const id = this.getAttribute("data-id");
                const status = this.getAttribute("data-status");

                document.getElementById("orderId").value = id;
                document.getElementById("orderStatus").value = status;
                document.getElementById("displayOrderId").innerText = "#" + id;
            });
        });
    });
</script>