<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    
    :root {
        --admin-bg: #f8f9fa;
        --card-border: rgba(0,0,0,0.05);
    }
    
    body { background-color: var(--admin-bg); }

    .card {
        border: 1px solid var(--card-border) !important;
        border-radius: 15px !important;
        overflow: hidden;
    }

    .table thead {
        background-color: #ffffff;
    }

    .table thead th {
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 1px;
        font-weight: 700;
        color: #6c757d;
        border-bottom-width: 1px;
        padding: 1.25rem 1rem;
    }

    .table tbody td {
        padding: 1rem;
        color: #495057;
        border-bottom-color: var(--card-border);
    }

    /* Soft Badges */
    .badge {
        padding: 0.5em 1em;
        font-weight: 600;
    }
    .badge.bg-danger { background-color: #fff5f5 !important; color: #e03131 !important; }
    .badge.bg-primary { background-color: #f0f7ff !important; color: #1971c2 !important; }
    .badge.bg-success { background-color: #ebfbee !important; color: #2f9e44 !important; }
    .badge.bg-secondary { background-color: #f8f9fa !important; color: #495057 !important; }

    /* Action Buttons */
    .btn-action {
        width: 32px;
        height: 32px;
        padding: 0;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 8px;
        transition: all 0.2s;
        border: none;
        background: transparent;
    }
    .btn-edit { color: #f08c00; }
    .btn-edit:hover { background: #fff9db; }
    .btn-view { color: #1971c2; }
    .btn-view:hover { background: #e7f5ff; }
    .btn-delete { color: #e03131; }
    .btn-delete:hover { background: #fff5f5; }

    /* Hover effect for row */
    .table-hover tbody tr:hover {
        background-color: #fdfdfe;
    }
</style>

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold text-dark">User Management</h2>
        <span class="text-muted small">Total Users: ${users.size()}</span>
    </div>

    <div class="card shadow-sm">
        <div class="card-body p-0">
            <table id="usersTable" class="table table-hover align-middle mb-0">
                <thead>
                    <tr>
                        <th class="ps-4">ID</th>
                        <th>User Details</th>
                        <th>Email</th>
                        <th class="text-center">Role</th>
                        <th class="text-center">Status</th>
                        <th class="text-end pe-4">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="user" items="${users}">
                        <tr>
                            <td class="ps-4 text-muted small">#${user.id}</td>
                            <td>
                                <div class="fw-bold text-dark">${user.name}</div>
                            </td>
                            <td class="text-muted">${user.email}</td>
                            <td class="text-center">
                                <span class="badge ${user.role == 'ADMIN' ? 'bg-danger' : 'bg-primary'}">
                                    ${user.role}
                                </span>
                            </td>
                            <td class="text-center">
                                <span class="badge ${user.active ? 'bg-success' : 'bg-secondary'}">
                                    ${user.active ? 'Active' : 'Inactive'}
                                </span>
                            </td>
                            <td class="text-end pe-4">
                                <button class="btn-action btn-edit editUserBtn" 
                                    data-id="${user.id}" data-name="${user.name}" data-email="${user.email}" 
                                    data-role="${user.role}" data-active="${user.active}"
                                    data-bs-toggle="modal" data-bs-target="#editUserModal">
                                    <i class="bi bi-gear-fill"></i>
                                </button>
                                <button class="btn-action btn-view viewUserBtn" 
                                    data-id="${user.id}" data-name="${user.name}" data-email="${user.email}" 
                                    data-role="${user.role}" data-active="${user.active}"
                                    data-bs-toggle="modal" data-bs-target="#viewUserModal">
                                    <i class="bi bi-eye-fill"></i>
                                </button>
                                
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- ================= MANAGE MODAL ================= -->

<div class="modal fade" id="editUserModal" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title">Manage User</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <form action="dashboard" method="post">

        <div class="modal-body">

          <input type="hidden" name="mode" value="UPDATE_USER">
          <input type="hidden" name="id" id="editUserId">

          <!-- Readonly Name -->
          <div class="mb-3">
            <label>Name</label>
            <input type="text" class="form-control" id="editUserName" readonly>
          </div>

          <!-- Readonly Email -->
          <div class="mb-3">
            <label>Email</label>
            <input type="text" class="form-control" id="editUserEmail" readonly>
          </div>

          <!-- Editable Role -->
          <div class="mb-3">
            <label>Role</label>
            <select class="form-select" name="role" id="editUserRole">
                <option value="USER">USER</option>
                <option value="ADMIN">ADMIN</option>
            </select>
          </div>

          <!-- Editable Status -->
          <div class="mb-3">
            <label>Status</label>
            <select class="form-select" name="active" id="editUserActive">
                <option value="true">Active</option>
                <option value="false">Inactive</option>
                
                <input type="hidden" name="mode" value="EDIT_USER">
            </select>
          </div>

        </div>

        <div class="modal-footer">
          <button type="submit" class="btn btn-success">Update</button>
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        </div>

      </form>

    </div>
  </div>
</div>

<!-- ================= VIEW MODAL ================= -->

<div class="modal fade" id="viewUserModal" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title">User Detail</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <div class="modal-body">

          <div class="mb-3">
            <label>ID</label>
            <input type="text" class="form-control" id="viewUserId" readonly>
          </div>

          <div class="mb-3">
            <label>Name</label>
            <input type="text" class="form-control" id="viewUserName" readonly>
          </div>

          <div class="mb-3">
            <label>Email</label>
            <input type="text" class="form-control" id="viewUserEmail" readonly>
          </div>

          <div class="mb-3">
            <label>Role</label>
            <input type="text" class="form-control" id="viewUserRole" readonly>
          </div>

          <div class="mb-3">
            <label>Status</label>
            <input type="text" class="form-control" id="viewUserStatus" readonly>
          </div>

      </div>

      <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
      </div>

    </div>
  </div>
</div>

<!-- ================= DELETE MODAL ================= -->

<div class="modal fade" id="deleteUserModal" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">

      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title">Confirm Delete</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>

      <form action="dashboard" method="post">

        <div class="modal-body">

          <input type="hidden" name="mode" value="DELETE_USER">
          <input type="hidden" name="id" id="deleteUserId">

          <p class="text-center">
            Are you sure you want to permanently delete  
            <strong id="deleteUserName"></strong> ?
          </p>

          <p class="text-danger text-center">
            ⚠ This action cannot be undone!
          </p>

        </div>

        <div class="modal-footer">
          <button type="submit" class="btn btn-danger">Yes, Delete</button>
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        </div>

      </form>

    </div>
  </div>
</div>

<!-- ================= SCRIPT ================= -->

<script>
    // Manage
    document.querySelectorAll(".editUserBtn").forEach(button => {
        button.addEventListener("click", function () {
            document.getElementById("editUserId").value = this.dataset.id;
            document.getElementById("editUserName").value = this.dataset.name;
            document.getElementById("editUserEmail").value = this.dataset.email;
            document.getElementById("editUserRole").value = this.dataset.role;
            document.getElementById("editUserActive").value = this.dataset.active;
        });
    });

    // View
    document.querySelectorAll(".viewUserBtn").forEach(button => {
        button.addEventListener("click", function () {
            document.getElementById("viewUserId").value = this.dataset.id;
            document.getElementById("viewUserName").value = this.dataset.name;
            document.getElementById("viewUserEmail").value = this.dataset.email;
            document.getElementById("viewUserRole").value = this.dataset.role;
            document.getElementById("viewUserStatus").value =
                this.dataset.active === "true" ? "Active" : "Inactive";
        });
    });

    // Delete
    document.querySelectorAll(".deleteUserBtn").forEach(button => {
        button.addEventListener("click", function () {
            document.getElementById("deleteUserId").value = this.dataset.id;
            document.getElementById("deleteUserName").innerText = this.dataset.name;
        });
    });
</script>