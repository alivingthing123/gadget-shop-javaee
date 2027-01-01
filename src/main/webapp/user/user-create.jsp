<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:if test="${error}">
    <script type="text/javascript">
        alert("Fail to create user account ! ! !");
    </script>
</c:if>

<div class="container mt-5">
    <div class="row">
        <div class="col col-md-3"></div>
        <div class="col col-md-6 card shadow-sm"> <form class="p-5" action="users" method="post">
                <input type="hidden" name="mode" value="SAVE">
                
                <h3 class="mb-4 text-center">Register Account</h3>

                <div class="form-group mb-3">
                    <label class="form-label">Email address</label>
                    <input type="email" name="email" class="form-control" required>
                    <small class="form-text text-muted">We'll never share your email with anyone else.</small>
                </div>

                <div class="form-group mb-3">
                    <label class="form-label">User Name</label>
                    <input type="text" name="name" class="form-control" id="name" required>
                </div>

                <div class="form-group mb-3">
                    <label class="form-label">Password</label>
                    <input name="password" type="password" class="form-control" required>
                </div>

                <div class="form-group mb-3 text-center">
                    <button type="submit" class="btn btn-primary w-100">Register</button>
                </div>
                
                <div class="text-center mt-3">
                    <a href="login.jsp" class="small">Already have an account? Login</a>
                </div>
            </form>
        </div>
        <div class="col col-md-3"></div>
    </div>
</div>