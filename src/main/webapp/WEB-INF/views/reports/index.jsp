<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Reports — Rice Mill</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css"/>
</head>
<body>
<c:set var="page" value="reports"/>
<%@ include file="../sidebar.jsp" %>

<div class="main">
  <div class="topbar"><h1>Reports</h1></div>

  <div class="content">

    <!-- Tabs -->
    <div class="flex gap-2" style="margin-bottom:20px;">
      <a href="${pageContext.request.contextPath}/reports"          class="btn ${activeTab == 'daily'    ? 'btn-primary' : 'btn-outline'}">📅 Daily</a>
      <a href="${pageContext.request.contextPath}/reports/monthly"  class="btn ${activeTab == 'monthly'  ? 'btn-primary' : 'btn-outline'}">📆 Monthly</a>
      <a href="${pageContext.request.contextPath}/reports/customer" class="btn ${activeTab == 'customer' ? 'btn-primary' : 'btn-outline'}">👤 Customer History</a>
    </div>

    <!-- ── DAILY ── -->
    <c:if test="${not empty dailySummary}">
      <div class="stats-grid" style="margin-bottom:20px;">
        <div class="report-box"><h3>${dailySummary.totalOrders}</h3><p>Total Orders</p></div>
        <div class="report-box" style="background:var(--green);">
          <h3>₹<fmt:formatNumber value="${dailySummary.totalRevenue}" maxFractionDigits="0"/></h3><p>Revenue Collected</p>
        </div>
        <div class="report-box" style="background:var(--accent);">
          <h3>${dailySummary.completedOrders}</h3><p>Delivered</p>
        </div>
        <div class="report-box" style="background:var(--red);">
          <h3>₹<fmt:formatNumber value="${dailySummary.totalPendingDues}" maxFractionDigits="0"/></h3><p>Pending Dues</p>
        </div>
      </div>

      <div class="grid-2" style="margin-bottom:20px;">
        <div class="card">
          <div class="card-title">📊 Service Breakdown</div>
          <table style="width:100%;font-size:13px;">
            <thead><tr><th>Service</th><th>Orders</th><th>Weight</th></tr></thead>
            <tbody>
              <tr><td>Steam + Mill</td><td>${dailySummary.steamMillCount}</td><td><fmt:formatNumber value="${dailySummary.steamMillWeight}" maxFractionDigits="1"/> kg</td></tr>
              <tr><td>Steaming Only</td><td>${dailySummary.steamOnlyCount}</td><td><fmt:formatNumber value="${dailySummary.steamOnlyWeight}" maxFractionDigits="1"/> kg</td></tr>
              <tr><td>Milling Only</td><td>${dailySummary.millOnlyCount}</td><td><fmt:formatNumber value="${dailySummary.millOnlyWeight}" maxFractionDigits="1"/> kg</td></tr>
            </tbody>
          </table>
        </div>
        <div class="card">
          <div class="card-title">💳 Payment Breakdown</div>
          <div style="display:flex;flex-direction:column;gap:10px;">
            <div class="flex-between" style="padding:10px 14px;background:#f9f5f0;border-radius:8px;">
              <span style="font-size:13px;">Cash</span>
              <strong>₹<fmt:formatNumber value="${dailySummary.cashCollected}" maxFractionDigits="2"/></strong>
            </div>
            <div class="flex-between" style="padding:10px 14px;background:#f9f5f0;border-radius:8px;">
              <span style="font-size:13px;">UPI</span>
              <strong>₹<fmt:formatNumber value="${dailySummary.upiCollected}" maxFractionDigits="2"/></strong>
            </div>
            <div class="flex-between" style="padding:10px 14px;background:#f9f5f0;border-radius:8px;">
              <span style="font-size:13px;">Bank Transfer</span>
              <strong>₹<fmt:formatNumber value="${dailySummary.bankCollected}" maxFractionDigits="2"/></strong>
            </div>
            <div class="flex-between" style="padding:10px 14px;background:var(--primary);border-radius:8px;">
              <span style="font-size:13px;color:var(--cream);">Total</span>
              <strong style="color:var(--gold);">₹<fmt:formatNumber value="${dailySummary.totalRevenue}" maxFractionDigits="2"/></strong>
            </div>
          </div>
        </div>
      </div>

      <div class="card">
        <div class="card-title">📋 Today's Orders</div>
        <div class="table-wrap">
          <table>
            <thead><tr><th>#</th><th>Customer</th><th>Rice Type</th><th>Weight</th><th>Service</th><th>Amount</th><th>Payment</th><th>Status</th></tr></thead>
            <tbody>
              <c:choose>
                <c:when test="${empty dailySummary.orders}">
                  <tr><td colspan="8" style="text-align:center;color:var(--muted);padding:20px;">No orders today</td></tr>
                </c:when>
                <c:otherwise>
                  <c:forEach var="o" items="${dailySummary.orders}">
                    <tr>
                      <td>#${o.id}</td><td>${o.customerName}</td><td>${o.riceType}</td>
                      <td>${o.weight} ${o.unit}</td>
                      <td>
                        <c:choose>
                          <c:when test="${o.serviceType == 'STEAM_MILL'}">Steam + Mill</c:when>
                          <c:when test="${o.serviceType == 'STEAM_ONLY'}">Steaming Only</c:when>
                          <c:when test="${o.serviceType == 'MILL_ONLY'}">Milling Only</c:when>
                        </c:choose>
                      </td>
                      <td>₹<fmt:formatNumber value="${o.totalAmount}" maxFractionDigits="2"/></td>
                      <td><c:choose><c:when test="${o.paymentStatus == 'PAID'}"><span class="badge badge-paid">Paid</span></c:when><c:otherwise><span class="badge badge-unpaid">Pending</span></c:otherwise></c:choose></td>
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
    </c:if>

    <!-- ── MONTHLY ── -->
    <c:if test="${not empty monthlySummary}">
      <div class="card" style="margin-bottom:20px; padding:14px 20px;">
        <form method="get" action="${pageContext.request.contextPath}/reports/monthly" class="flex gap-3">
          <select name="year" style="width:120px;">
            <option value="2024" ${selectedYear == 2024 ? 'selected' : ''}>2024</option>
            <option value="2025" ${selectedYear == 2025 ? 'selected' : ''}>2025</option>
            <option value="2026" ${selectedYear == 2026 ? 'selected' : ''}>2026</option>
          </select>
          <select name="month" style="width:140px;">
            <option value="1"  ${selectedMonth == 1  ? 'selected' : ''}>January</option>
            <option value="2"  ${selectedMonth == 2  ? 'selected' : ''}>February</option>
            <option value="3"  ${selectedMonth == 3  ? 'selected' : ''}>March</option>
            <option value="4"  ${selectedMonth == 4  ? 'selected' : ''}>April</option>
            <option value="5"  ${selectedMonth == 5  ? 'selected' : ''}>May</option>
            <option value="6"  ${selectedMonth == 6  ? 'selected' : ''}>June</option>
            <option value="7"  ${selectedMonth == 7  ? 'selected' : ''}>July</option>
            <option value="8"  ${selectedMonth == 8  ? 'selected' : ''}>August</option>
            <option value="9"  ${selectedMonth == 9  ? 'selected' : ''}>September</option>
            <option value="10" ${selectedMonth == 10 ? 'selected' : ''}>October</option>
            <option value="11" ${selectedMonth == 11 ? 'selected' : ''}>November</option>
            <option value="12" ${selectedMonth == 12 ? 'selected' : ''}>December</option>
          </select>
          <button type="submit" class="btn btn-primary">🔍 Load</button>
        </form>
      </div>
      <div class="stats-grid" style="margin-bottom:20px;">
        <div class="report-box"><h3>${monthlySummary.totalOrders}</h3><p>Total Orders</p></div>
        <div class="report-box" style="background:var(--green);">
          <h3>₹<fmt:formatNumber value="${monthlySummary.totalRevenue}" maxFractionDigits="0"/></h3><p>Total Revenue</p>
        </div>
        <div class="report-box" style="background:var(--accent);">
          <h3><fmt:formatNumber value="${monthlySummary.totalWeightProcessed}" maxFractionDigits="1"/> kg</h3><p>Total Processed</p>
        </div>
        <div class="report-box" style="background:var(--red);">
          <h3>₹<fmt:formatNumber value="${monthlySummary.pendingDues}" maxFractionDigits="0"/></h3><p>Pending Dues</p>
        </div>
      </div>
      <div class="card">
        <div class="card-title">🏆 Top Customers</div>
        <div class="table-wrap">
          <table>
            <thead><tr><th>Rank</th><th>Customer</th><th>Total Paid</th></tr></thead>
            <tbody>
              <c:choose>
                <c:when test="${empty monthlySummary.topCustomers}">
                  <tr><td colspan="3" style="text-align:center;color:var(--muted);padding:20px;">No data for this month</td></tr>
                </c:when>
                <c:otherwise>
                  <c:set var="rank" value="1"/>
                  <c:forEach var="entry" items="${monthlySummary.topCustomers}">
                    <tr>
                      <td>${rank}</td>
                      <td>${entry.key}</td>
                      <td>₹<fmt:formatNumber value="${entry.value}" maxFractionDigits="2"/></td>
                    </tr>
                    <c:set var="rank" value="${rank + 1}"/>
                  </c:forEach>
                </c:otherwise>
              </c:choose>
            </tbody>
          </table>
        </div>
      </div>
    </c:if>

    <!-- ── CUSTOMER HISTORY ── -->
    <c:if test="${activeTab == 'customer'}">
      <div class="card" style="margin-bottom:20px; padding:14px 20px;">
        <form method="get" action="${pageContext.request.contextPath}/reports/customer" class="flex gap-3">
          <input type="text" name="name" placeholder="Enter customer name..." value="${searchName}" style="flex:1;"/>
          <button type="submit" class="btn btn-primary">🔍 Search</button>
        </form>
      </div>
      <c:if test="${not empty customerOrders}">
        <div class="card">
          <div class="card-title">📋 Orders for: <strong>${searchName}</strong></div>
          <div class="table-wrap">
            <table>
              <thead><tr><th>#</th><th>Date</th><th>Rice Type</th><th>Weight</th><th>Service</th><th>Amount</th><th>Payment</th><th>Status</th></tr></thead>
              <tbody>
                <c:forEach var="o" items="${customerOrders}">
                  <tr>
                    <td>#${o.id}</td><td>${o.orderDate}</td><td>${o.riceType}</td>
                    <td>${o.weight} ${o.unit}</td>
                    <td>
                      <c:choose>
                        <c:when test="${o.serviceType == 'STEAM_MILL'}">Steam + Mill</c:when>
                        <c:when test="${o.serviceType == 'STEAM_ONLY'}">Steaming Only</c:when>
                        <c:when test="${o.serviceType == 'MILL_ONLY'}">Milling Only</c:when>
                      </c:choose>
                    </td>
                    <td>₹<fmt:formatNumber value="${o.totalAmount}" maxFractionDigits="2"/></td>
                    <td><c:choose><c:when test="${o.paymentStatus == 'PAID'}"><span class="badge badge-paid">Paid</span></c:when><c:otherwise><span class="badge badge-unpaid">Pending</span></c:otherwise></c:choose></td>
                    <td>
                      <c:choose>
                        <c:when test="${o.status == 'DELIVERED'}"><span class="badge badge-delivered">Delivered</span></c:when>
                        <c:when test="${o.status == 'READY'}"><span class="badge badge-ready">Ready</span></c:when>
                        <c:when test="${o.status == 'MILLING'}"><span class="badge badge-milling">Milling</span></c:when>
                        <c:when test="${o.status == 'STEAMING'}"><span class="badge badge-steaming">Steaming</span></c:when>
                        <c:otherwise><span class="badge badge-received">Received</span></c:otherwise>
                      </c:choose>
                    </td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </c:if>
    </c:if>

  </div>
</div>
</body>
</html>
