<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Login — Rice Mill</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css"/>
</head>
<body class="login-page">

  <div class="login-card">
    <div class="login-logo">
      <div class="mill-icon">🏭</div>
      <h2>Rice Mill</h2>
      <p>Management System</p>
    </div>

    <form action="${pageContext.request.contextPath}/login" method="post">
      <div class="form-group">
        <label>Username</label>
        <input type="text" name="username" placeholder="Enter username" required/>
      </div>
      <div class="form-group">
        <label>Password</label>
        <input type="password" name="password" placeholder="Enter password" required/>
      </div>
      <c:if test="${not empty error}">
        <p style="color:#B03A2E; font-size:12px; margin-top:4px;">${error}</p>
      </c:if>
      <button type="submit" class="btn btn-primary">🔐 Sign In</button>
    </form>

    <p class="text-muted" style="text-align:center; margin-top:20px; font-size:11px;">
      Rice Mill Management v1.0
    </p>
  </div>

</body>
</html>
