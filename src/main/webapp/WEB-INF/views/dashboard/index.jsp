<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn"  uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Dashboard — Rice Mill</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css"/>
</head>
<body>
<c:set var="page" value="dashboard"/>
<%@ include file="../sidebar.jsp" %>

<div class="main">
  <div class="topbar">
    <h1>Dashboard</h1>
    <div class="topbar-right">
      <span class="text-muted" id="today-date"></span>
      <a href="${pageContext.request.contextPath}/orders/new" class="btn btn-primary">+ New Order</a>
    </div>
  </div>

  <div class="content">

    <!-- Stat Cards -->
    <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-icon brown">📋</div>
        <div class="stat-info">
          <p>${dailySummary.totalOrders == 0 ? '-' : dailySummary.totalOrders}</p>
          <span>Today's Orders</span>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon gold">💰</div>
        <div class="stat-info">
          <p><c:choose><c:when test="${dailySummary.totalRevenue > 0}">₹<fmt:formatNumber value="${dailySummary.totalRevenue}" maxFractionDigits="0"/></c:when><c:otherwise>-</c:otherwise></c:choose></p>
          <span>Today's Revenue</span>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon green">✅</div>
        <div class="stat-info">
          <p>${dailySummary.completedOrders == 0 ? '-' : dailySummary.completedOrders}</p>
          <span>Completed</span>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon red">⏳</div>
        <div class="stat-info">
          <p>${fn:length(pendingOrders) == 0 ? '-' : fn:length(pendingOrders)}</p>
          <span>Pending Payments</span>
        </div>
      </div>
    </div>

    <div class="grid-2">

      <!-- Recent Orders -->
      <div class="card">
        <div class="flex-between" style="margin-bottom:16px;">
          <div class="card-title" style="margin-bottom:0;">📋 Today's Orders</div>
          <a href="${pageContext.request.contextPath}/orders" class="btn btn-outline btn-sm">View All</a>
        </div>
        <div class="table-wrap">
          <table>
            <thead>
              <tr><th>Customer</th><th>Weight</th><th>Service</th><th>Status</th></tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${empty recentOrders}">
                  <tr><td colspan="4" style="text-align:center;color:var(--muted);padding:20px;">No orders today</td></tr>
                </c:when>
                <c:otherwise>
                  <c:forEach var="o" items="${recentOrders}">
                    <tr>
                      <td><a href="${pageContext.request.contextPath}/orders/${o.id}" style="color:var(--primary);text-decoration:none;font-weight:500;">${o.customerName}</a></td>
                      <td>${o.weight} ${o.unit}</td>
                      <td>
                        <c:choose>
                          <c:when test="${o.serviceType == 'STEAM_MILL'}">Steam + Mill</c:when>
                          <c:when test="${o.serviceType == 'STEAM_ONLY'}">Steaming Only</c:when>
                          <c:when test="${o.serviceType == 'MILL_ONLY'}">Milling Only</c:when>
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

      <!-- Stock Overview -->
      <div class="card">
        <div class="flex-between" style="margin-bottom:16px;">
          <div class="card-title" style="margin-bottom:0;">📦 Stock Overview</div>
          <a href="${pageContext.request.contextPath}/stock" class="btn btn-outline btn-sm">Manage</a>
        </div>
        <div style="display:flex;flex-direction:column;gap:16px;">
          <div>
            <div class="stock-label"><span>🌾 Raw Rice</span><span>${stockSummary.rawRice > 0 ? stockSummary.rawRice : 'N/A'} kg</span></div>
            <div class="stock-bar"><div class="stock-bar-fill" style="width:${stockSummary.rawRice > 0 ? 80 : 0}%"></div></div>
          </div>
          <div>
            <div class="stock-label"><span>🍚 Steamed Rice</span><span>${stockSummary.steamedRice > 0 ? stockSummary.steamedRice : 'N/A'} kg</span></div>
            <div class="stock-bar"><div class="stock-bar-fill" style="width:${stockSummary.steamedRice > 0 ? 60 : 0}%"></div></div>
          </div>
          <div>
            <div class="stock-label"><span>🌾 Raw Wheat</span><span>${stockSummary.rawWheat > 0 ? stockSummary.rawWheat : 'N/A'} kg</span></div>
            <div class="stock-bar"><div class="stock-bar-fill" style="width:${stockSummary.rawWheat > 0 ? 50 : 0}%"></div></div>
          </div>
          <div>
            <div class="stock-label"><span>🍞 Steamed Wheat</span><span>${stockSummary.steamedWheat > 0 ? stockSummary.steamedWheat : 'N/A'} kg</span></div>
            <div class="stock-bar"><div class="stock-bar-fill" style="width:${stockSummary.steamedWheat > 0 ? 45 : 0}%"></div></div>
          </div>
          <div>
            <div class="stock-label"><span>🌶️ Mirchi Powder</span><span>${stockSummary.mirchiPowder > 0 ? stockSummary.mirchiPowder : 'N/A'} kg</span></div>
            <div class="stock-bar"><div class="stock-bar-fill mid" style="width:${stockSummary.mirchiPowder > 0 ? 40 : 0}%"></div></div>
          </div>
          <div>
            <div class="stock-label"><span>🌿 Malli Powder</span><span>${stockSummary.malliPowder > 0 ? stockSummary.malliPowder : 'N/A'} kg</span></div>
            <div class="stock-bar"><div class="stock-bar-fill mid" style="width:${stockSummary.malliPowder > 0 ? 30 : 0}%"></div></div>
          </div>
          <div>
            <div class="stock-label"><span>🪨 Thavootu</span><span>${stockSummary.thavootu > 0 ? stockSummary.thavootu : 'N/A'} kg</span></div>
            <div class="stock-bar"><div class="stock-bar-fill" style="width:${stockSummary.thavootu > 0 ? 65 : 0}%"></div></div>
          </div>
        </div>
      </div>

    </div>

    <!-- Pending Payments -->
    <div class="card mt-6">
      <div class="flex-between" style="margin-bottom:16px;">
        <div class="card-title" style="margin-bottom:0;">💰 Pending Payments</div>
        <a href="${pageContext.request.contextPath}/billing" class="btn btn-outline btn-sm">View All</a>
      </div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>Customer</th><th>Order Date</th><th>Service</th><th>Amount</th><th>Action</th></tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${empty pendingOrders}">
                <tr><td colspan="5" style="text-align:center;color:var(--muted);padding:20px;">No pending payments 🎉</td></tr>
              </c:when>
              <c:otherwise>
                <c:forEach var="o" items="${pendingOrders}">
                  <tr>
                    <td>${o.customerName}</td>
                    <td>${o.orderDate}</td>
                    <td>
                      <c:choose>
                        <c:when test="${o.serviceType == 'STEAM_MILL'}">Steam + Mill</c:when>
                        <c:when test="${o.serviceType == 'STEAM_ONLY'}">Steaming Only</c:when>
                        <c:when test="${o.serviceType == 'MILL_ONLY'}">Milling Only</c:when>
                      </c:choose>
                    </td>
                    <td>₹<fmt:formatNumber value="${o.totalAmount}" maxFractionDigits="2"/></td>
                    <td><a href="${pageContext.request.contextPath}/orders/${o.id}" class="btn btn-outline btn-sm">View</a></td>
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

<script>
  document.getElementById('today-date').textContent =
    new Date().toLocaleDateString('en-IN', { weekday:'long', year:'numeric', month:'long', day:'numeric' });
</script>
</body>
</html>
