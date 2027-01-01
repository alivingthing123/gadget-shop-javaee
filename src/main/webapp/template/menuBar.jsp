<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<nav class="navbar navbar-expand-lg navbar-light bg-light">
  <div class="container-fluid">
    <a class="navbar-brand" href="home">Online Shopping</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNavDropdown" aria-controls="navbarNavDropdown" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNavDropdown">
      <ul class="navbar-nav w-100">
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="home">Home</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="#">Features</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="#">Pricing</a>
        </li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="navbarDropdownMenuLink" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Dropdown link
          </a>
          <ul class="dropdown-menu" aria-labelledby="navbarDropdownMenuLink">
            <li><a class="dropdown-item" href="#">Action</a></li>
            <li><a class="dropdown-item" href="#">Another action</a></li>
            <li><a class="dropdown-item" href="#">Something else here</a></li>
          </ul>
        </li>
        <c:choose>
            <c:when test="${sessionScope.loginUser != null}">
              <li class="nav-item">
                <a class="nav-link text-end" href="login?mode=LOGOUT">Logout</a>
            </li>
            </c:when>
            <c:otherwise>
              <li class="nav-item">
                <a class="nav-link text-end" href="login">Login</a>
            </li>
            </c:otherwise>
        </c:choose>
        <c:if test="${sessionScope.loginUser != null}">
        	<li>
             	<a class="nav-link" href="users?mode=CHANGE">Profile Setting</a>
            </li>
            <li class="nav-item ms-auto d-flex">
               <a class="btn rounded-pill">${sessionScope.loginUser.name}</a>
             </li>
             
        </c:if>
      </ul>
    </div>
  </div>
</nav>
<script src="js/bootstrap.bundle.min.js"></script>