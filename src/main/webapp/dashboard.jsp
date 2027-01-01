<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle}</title>
    <c:import url="template/admin-header.jsp"></c:import>
</head>
<body class="bg-light">
<div class="container-fluid">
    <div class="row">
        <c:import url="template/admin-sideBar.jsp"></c:import>
        <main class="col-md-9 col-lg-10 ms-sm-auto p-4">
            <c:import url="template/admin-topBar.jsp"></c:import>

            
            <c:if test="${pageTitle == 'Dashboard'}">
                <c:import url="template/admin-staticCards.jsp"></c:import>
            </c:if>

            
            <div class="mt-3">
                <jsp:include page="${pageContent}"></jsp:include>
            </div>
        </main>
    </div>
</div>
<c:import url="template/admin-footer.jsp"></c:import>
</body>
</html>