<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:if test="${error}">
    <script type="text/javascript">
        alert("Fail to update user account");
    </script>
</c:if>

<div class="container mt-5">
    <div class="row">
        <div class="col col-md-4"></div>
        <div class="col col-md-4 border shadow-sm p-4 rounded-3">
            <form action="users" method="post">
                <div>
                    <h2 class="text-center mb-4 pb-3 border-bottom border-info">Edit Profile</h2>
                </div>
                
                <input type="hidden" name="mode" value="UPDATE">
                
                <input type="hidden" name="id" value="${sessionScope.loginUser.id}">

                <div class="form-group mb-3">
                    <label class="form-label">User Name</label>
                    <input name="name" type="text" class="form-control rounded-pill border border-info" 
                           placeholder="Your Username" value="${sessionScope.loginUser.name}">
                </div>

                <div class="form-group mb-3">
                    <label class="form-label">Email address</label>
                    <input name="email" type="email" class="form-control rounded-pill border border-info" 
                           value="${sessionScope.loginUser.email}" readonly placeholder="Your Email">
                    <div class="form-text text-muted small">Can't change Email။</div>
                </div>

                <div class="form-group mb-3">
                    <label class="form-label">Password</label>
                    <input name="password" type="password" class="form-control rounded-pill border border-info" 
                           placeholder="New Password" value="${sessionScope.loginUser.password}">
                </div>

                <div class="form-group mb-3 text-center">  
                    <button type="submit" class="btn btn-info text-white mt-2 shadow-sm rounded-pill w-100">Update Profile</button>
                </div>
            </form>
        </div>
        <div class="col col-md-4"></div>
    </div>
</div>