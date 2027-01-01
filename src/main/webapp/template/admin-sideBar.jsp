<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<nav class="col-md-3 col-lg-2 d-md-block bg-white border-end min-vh-100 p-3">

    <h5 class="text-center mb-4">Admin Panel</h5>

    <ul class="nav nav-pills flex-column gap-2">

        <li class="nav-item">
            <a class="nav-link ${empty param.mode ? 'active' : ''}" 
               href="dashboard">
               Dashboard
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link ${param.mode == 'ORDERS' ? 'active' : ''}" 
               href="dashboard?mode=ORDERS">
               Orders
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link ${param.mode == 'PRODUCTS' ? 'active' : ''}" 
               href="dashboard?mode=PRODUCTS">
               Products
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link ${param.mode == 'USERS' ? 'active' : ''}" 
               href="dashboard?mode=USERS">
               Users
            </a>
        </li>

        <li class="nav-item mt-4">
            <a class="btn btn-outline-danger w-100" href="logout">
               Logout
            </a>
        </li>

    </ul>
</nav>