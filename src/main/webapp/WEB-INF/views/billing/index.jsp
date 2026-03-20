<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Billing — Rice Mill</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css"/>
</head>
<body>
<c:set var="page" value="billing"/>
<%@ include file="../sidebar.jsp" %>

<div class="main">
  <div class="topbar">
    <h1>Billing &amp; Payments</h1>
  </div>

  <div class="content">

    <!-- Pending Payments -->
    <div class="card" style="margin-bottom:24px;">
      <div class="card-title">⏳ Pending Payments</div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>Customer</th><th>Rice Type</th><th>Weight</th><th>Service</th><th>Date</th><th>Amount</th><th>Action</th></tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${empty pendingBills}">
                <tr><td colspan="7" style="text-align:center;color:var(--muted);padding:20px;">No pending payments 🎉</td></tr>
              </c:when>
              <c:otherwise>
                <c:forEach var="o" items="${pendingBills}">
                  <tr>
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
                    <td><strong>₹<fmt:formatNumber value="${o.totalAmount}" maxFractionDigits="2"/></strong></td>
                    <td>
                      <form action="${pageContext.request.contextPath}/billing/markPaid" method="post" style="display:inline-flex; gap:6px; align-items:center;">
                        <input type="hidden" name="orderId" value="${o.id}"/>
                        <select name="paymentMode" style="width:100px; padding:4px 8px; font-size:12px;">
                          <option value="CASH">Cash</option>
                          <option value="UPI">UPI</option>
                          <option value="BANK">Bank</option>
                        </select>
                        <button type="submit" class="btn btn-success btn-sm">✅ Paid</button>
                      </form>
                    </td>
                  </tr>
                </c:forEach>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
      </div>
    </div>

    <!-- Today's All Bills -->
    <div class="card">
      <div class="card-title">📋 Today's Bills</div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>#</th><th>Customer</th><th>Service</th><th>Weight</th><th>Rate/kg</th><th>Amount</th><th>Mode</th><th>Payment</th><th>Status</th></tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${empty allOrders}">
                <tr><td colspan="9" style="text-align:center;color:var(--muted);padding:20px;">No bills today</td></tr>
              </c:when>
              <c:otherwise>
                <c:forEach var="o" items="${allOrders}">
                  <tr>
                    <td>#${o.id}</td>
                    <td>${o.customerName}</td>
                    <td>
                      <c:choose>
                        <c:when test="${o.serviceType == 'STEAM_MILL'}">Steam + Mill</c:when>
                        <c:when test="${o.serviceType == 'STEAM_ONLY'}">Steaming Only</c:when>
                        <c:when test="${o.serviceType == 'MILL_ONLY'}">Milling Only</c:when>
                      </c:choose>
                    </td>
                    <td>${o.weight} ${o.unit}</td>
                    <td>₹${o.ratePerKg}</td>
                    <td>₹<fmt:formatNumber value="${o.totalAmount}" maxFractionDigits="2"/></td>
                    <td>${not empty o.paymentMode ? o.paymentMode : '-'}</td>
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
