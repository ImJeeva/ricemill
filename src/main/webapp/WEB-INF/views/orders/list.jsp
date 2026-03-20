<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Customer Orders — Rice Mill</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css"/>
</head>
<body>
<c:set var="page" value="orders"/>
<%@ include file="../sidebar.jsp" %>

<div class="main">
  <div class="topbar">
    <h1>Customer Orders</h1>
    <div class="topbar-right">
      <a href="${pageContext.request.contextPath}/orders/new" class="btn btn-primary">+ New Order</a>
    </div>
  </div>

  <div class="content">

    <!-- Filter Bar -->
    <div class="card" style="margin-bottom:20px; padding:14px 20px;">
      <form method="get" action="${pageContext.request.contextPath}/orders">
        <div class="flex gap-3" style="flex-wrap:wrap;">
          <input type="text" name="search" placeholder="Search customer name..." value="${param.search}" style="width:220px;"/>
          <button type="submit" class="btn btn-outline">🔍 Search</button>
          <a href="${pageContext.request.contextPath}/orders" class="btn btn-outline">Clear</a>
        </div>
      </form>
    </div>

    <!-- Orders Table -->
    <div class="card">
      <div class="card-title">All Orders</div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>#</th><th>Customer</th><th>Rice Type</th><th>Weight</th>
              <th>Service</th><th>Date</th><th>Amount</th><th>Payment</th><th>Status</th><th>Action</th>
            </tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${empty orders}">
                <tr><td colspan="10" style="text-align:center;color:var(--muted);padding:24px;">No orders found</td></tr>
              </c:when>
              <c:otherwise>
                <c:forEach var="o" items="${orders}">
                  <tr>
                    <td>#${o.id}</td>
                    <td>${o.customerName}</td>
                    <td>${o.riceType}</td>
                    <td>${o.weight} ${o.unit}</td>
                    <td>
                      <c:choose>
                        <c:when test="${o.serviceType == 'STEAM_MILL'}">Steam + Mill</c:when>
                        <c:when test="${o.serviceType == 'STEAM_ONLY'}">Steaming Only</c:when>
                        <c:when test="${o.serviceType == 'MILL_ONLY'}">Milling Only</c:when>
                      </c:choose>
                    </td>
                    <td>${o.orderDate}</td>
                    <td>₹<fmt:formatNumber value="${o.totalAmount}" maxFractionDigits="2"/></td>
                    <td>
                      <c:choose>
                        <c:when test="${o.paymentStatus == 'PAID'}"><span class="badge badge-paid">Paid</span></c:when>
                        <c:otherwise><span class="badge badge-unpaid">Pending</span></c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <c:choose>
                        <c:when test="${o.status == 'RECEIVED'}"><span class="badge badge-received">Received</span></c:when>
                        <c:when test="${o.status == 'STEAMING'}"><span class="badge badge-steaming">Steaming</span></c:when>
                        <c:when test="${o.status == 'MILLING'}"><span class="badge badge-milling">Milling</span></c:when>
                        <c:when test="${o.status == 'READY'}"><span class="badge badge-ready">Ready</span></c:when>
                        <c:when test="${o.status == 'DELIVERED'}"><span class="badge badge-delivered">Delivered</span></c:when>
                      </c:choose>
                    </td>
                    <td>
                      <a href="${pageContext.request.contextPath}/orders/${o.id}" class="btn btn-outline btn-sm">View</a>
                    </td>
                  </tr>
                </c:forEach>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>
</body>
</html>
