<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- DataTables JS -->
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>

<script>
    $(document).ready(function () {
        $('#recentOrdersTable').DataTable();
    });
    
    $(document).ready(function () {
        $('#OrdersTable').DataTable();
    });
    
    $(document).ready(function () {
        $('#ProductsTable').DataTable();
    });
    
    $(document).ready(function () {
        $('#UsersTable').DataTable();
    });
    
    // --- BAR CHART ---
    new Chart(document.getElementById('barChart'), {
        type: 'bar',
        data: {
            labels: [
                <c:forEach var="name" items="${productNames}" varStatus="loop">
                    "${name}"<c:if test="${!loop.last}">,</c:if>
                </c:forEach>
            ],
            datasets: [{
                label: 'Orders',
                data: [
                    <c:forEach var="count" items="${orderCounts}" varStatus="loop">
                        ${count}<c:if test="${!loop.last}">,</c:if>
                    </c:forEach>
                ]
            }]
        }
    });

    // --- PIE CHART ---
    new Chart(document.getElementById('pieChart'), {
        type: 'pie',
        data: {
            labels: [
                <c:forEach var="label" items="${statusLabels}" varStatus="loop">
                    "${label}"<c:if test="${!loop.last}">,</c:if>
                </c:forEach>
            ],
            datasets: [{
                data: [
                    <c:forEach var="count" items="${statusCounts}" varStatus="loop">
                        ${count}<c:if test="${!loop.last}">,</c:if>
                    </c:forEach>
                ]
            }]
        }
    });

    
</script>