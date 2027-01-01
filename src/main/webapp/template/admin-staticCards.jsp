<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
    :root {
        --glass-bg: rgba(255, 255, 255, 0.7);
        --glass-border: rgba(255, 255, 255, 0.3);
    }
    
    body {
        background-color: #f0f2f5;
    }

    .glass-card {
        background: var(--glass-bg);
        backdrop-filter: blur(10px);
        -webkit-backdrop-filter: blur(10px);
        border: 1px solid var(--glass-border);
        border-radius: 20px;
        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    }

    .glass-card:hover {
        transform: scale(1.02);
        box-shadow: 0 15px 35px rgba(0,0,0,0.05);
    }

    .stat-icon {
        width: 55px;
        height: 55px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 15px;
        font-size: 1.5rem;
    }

    /* Gradient Backgrounds for Icons */
    .bg-gradient-blue { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); color: white; }
    .bg-gradient-green { background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); color: white; }
    .bg-gradient-purple { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
</style>

<!-- Top Statistics Section -->
<div class="row g-4 mb-5 pt-2">
    <!-- Orders -->
    <div class="col-md-4">
        <div class="card glass-card shadow-sm h-100">
            <div class="card-body p-4 d-flex align-items-center">
                <div class="stat-icon bg-gradient-blue me-3">
                    <i class="bi bi-wallet2"></i>
                </div>
                <div>
                    <h6 class="text-muted fw-bold mb-1" style="font-size: 0.8rem; letter-spacing: 1px;">TOTAL ORDERS</h6>
                    <h3 class="fw-bold mb-0">${orderCount}</h3>
                </div>
            </div>
        </div>
    </div>

    <!-- Products -->
    <div class="col-md-4">
        <div class="card glass-card shadow-sm h-100">
            <div class="card-body p-4 d-flex align-items-center">
                <div class="stat-icon bg-gradient-green me-3">
                    <i class="bi bi-box2-heart"></i>
                </div>
                <div>
                    <h6 class="text-muted fw-bold mb-1" style="font-size: 0.8rem; letter-spacing: 1px;">TOTAL PRODUCTS</h6>
                    <h3 class="fw-bold mb-0">${productCount}</h3>
                </div>
            </div>
        </div>
    </div>

    <!-- Users -->
    <div class="col-md-4">
        <div class="card glass-card shadow-sm h-100">
            <div class="card-body p-4 d-flex align-items-center">
                <div class="stat-icon bg-gradient-purple me-3">
                    <i class="bi bi-person-badge"></i>
                </div>
                <div>
                    <h6 class="text-muted fw-bold mb-1" style="font-size: 0.8rem; letter-spacing: 1px;">TOTAL USERS</h6>
                    <h3 class="fw-bold mb-0">${userCount}</h3>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Visualization Section -->
<div class="row g-4 mb-4">
    <div class="col-xl-8">
        <div class="card glass-card border-0 shadow-sm p-3">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h5 class="fw-bold text-dark mb-0">Market Performance</h5>
                    <small class="text-muted">Real-time stats</small>
                </div>
                <div style="height: 380px;">
                    <canvas id="marketChart"></canvas>
                </div>
            </div>
        </div>
    </div>
    <div class="col-xl-4">
        <div class="card glass-card border-0 shadow-sm p-3">
            <div class="card-body">
                <h5 class="fw-bold text-dark mb-4">Order Status</h5>
                <div style="height: 380px;">
                    <canvas id="statusChart"></canvas>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
document.addEventListener("DOMContentLoaded", function() {
    const pNames = [<c:forEach var="n" items="${productNames}" varStatus="s">'${n}'${!s.last ? ',' : ''}</c:forEach>];
    const pCounts = [<c:forEach var="c" items="${orderCounts}" varStatus="s">${c}${!s.last ? ',' : ''}</c:forEach>];
    const sLabels = [<c:forEach var="l" items="${statusLabels}" varStatus="s">'${l}'${!s.last ? ',' : ''}</c:forEach>];
    const sCounts = [<c:forEach var="c" items="${statusCounts}" varStatus="s">${c}${!s.last ? ',' : ''}</c:forEach>];

    // Market Bar Chart
    const ctxBar = document.getElementById('marketChart').getContext('2d');
    const barGradient = ctxBar.createLinearGradient(0, 0, 0, 400);
    barGradient.addColorStop(0, '#4facfe');
    barGradient.addColorStop(1, '#00f2fe');

    new Chart(ctxBar, {
        type: 'bar',
        data: {
            labels: pNames,
            datasets: [{
                label: 'Sales Vol',
                data: pCounts,
                backgroundColor: barGradient,
                borderRadius: 12,
                hoverBackgroundColor: '#667eea'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: {
                y: { grid: { color: 'rgba(0,0,0,0.05)', drawBorder: false } },
                x: { grid: { display: false } }
            }
        }
    });

    // Status Doughnut Chart
    new Chart(document.getElementById('statusChart'), {
        type: 'doughnut',
        data: {
            labels: sLabels,
            datasets: [{
                data: sCounts,
                backgroundColor: ['#43e97b', '#f6c23e', '#ff4b2b', '#4facfe'],
                hoverOffset: 20,
                borderWidth: 8,
                borderColor: 'rgba(255,255,255,0.8)'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            cutout: '80%',
            plugins: {
                legend: { position: 'bottom', labels: { padding: 30, usePointStyle: true } }
            }
        }
    });
});
</script>