<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<link rel="stylesheet" href="css/bootstrap.min.css"></link>
</head>
<body>

	<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow-lg border-0 rounded-4">
                <div class="card-body p-5">
                    <div class="text-center mb-4">
                        <h2 class="fw-bold">Welcome Back</h2>
                        <p class="text-muted small">Please sign in to your account</p>
                    </div>

                    <form action="users" method="post">
                        <input type="hidden" name="mode" value="LOGIN">

                        <div class="mb-3">
                            <label class="form-label text-secondary small fw-bold">Email Address</label>
                            <input type="email" name="email" class="form-control form-control-lg border-2 rounded-3" 
                                   placeholder="name@example.com" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label text-secondary small fw-bold">Password</label>
                            <input type="password" name="password" class="form-control form-control-lg border-2 rounded-3" 
                                   placeholder="••••••••" required>
                        </div>

                        <c:if test="${error}">
                            <div class="alert alert-danger text-center border-0 small py-2 mb-3" role="alert">
                                Wrong Email or Password.
                            </div>
                        </c:if>

                        <c:if test="${save}">
                            <div class="alert alert-success text-center border-0 small py-2 mb-3" role="alert">
                                Successfully Register ! You can now log in !
                            </div>
                        </c:if>

                        <button class="btn btn-primary w-100 py-2 fw-bold rounded-3 shadow-sm" type="submit">
                            Sign In
                        </button>

                        <div class="text-center mt-4">
                            <p class="mb-0 text-muted small">Don't have an account?</p>
                            <a href="users?mode=REGISTER" class="text-primary fw-bold text-decoration-none small">REGISTER HERE</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
	<script type="text/javascript" src="js/bootstrap.bundle.min"></script>
</body>
</html>