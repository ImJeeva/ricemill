<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Order Details — Rice Mill</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css"/>
</head>
<body>
<c:set var="page" value="orders"/>
<%@ include file="../sidebar.jsp" %>

<div class="main">
  <div class="topbar">
    <h1>Order Details</h1>
    <div class="topbar-right">
      <a href="${pageContext.request.contextPath}/orders" class="btn btn-outline">← Back to Orders</a>
    </div>
  </div>

  <div class="content">
    <div class="grid-2" style="align-items:start;">

      <!-- Order Info -->
      <div style="display:flex;flex-direction:column;gap:20px;">

        <div class="card">
          <div class="card-title">👤 Customer Details</div>
          <table style="width:100%;font-size:13.5px;">
            <tr><td style="padding:8px 0;color:var(--muted);width:40%;">Customer Name</td><td style="font-weight:600;">${order.customerName}</td></tr>
            <tr><td style="padding:8px 0;color:var(--muted);">Phone</td><td>${order.phone != null ? order.phone : '-'}</td></tr>
            <tr><td style="padding:8px 0;color:var(--muted);">Order Date</td><td>${order.orderDate}</td></tr>
            <tr><td style="padding:8px 0;color:var(--muted);">Order #</td><td>#${order.id}</td></tr>
          </table>
        </div>

          <div class="card">
          <div class="card-title">🌾 Rice / Wheat Details</div>
          <table style="width:100%;font-size:13.5px;">
            <tr><td style="padding:8px 0;color:var(--muted);width:40%;">Rice Type</td><td style="font-weight:600;">${order.riceType}</td></tr>
            <tr><td style="padding:8px 0;color:var(--muted);">Weight</td><td>${order.weight} ${order.unit}</td></tr>
            <tr><td style="padding:8px 0;color:var(--muted);">Service</td><td>${order.serviceType}</td></tr>
            <tr><td style="padding:8px 0;color:var(--muted);">Notes</td><td>${order.notes != null ? order.notes : '-'}</td></tr>
          </table>
        </div>

        <div class="card">
          <div class="card-title">💰 Billing Details</div>
          <table style="width:100%;font-size:13.5px;">
            <tr><td style="padding:8px 0;color:var(--muted);width:40%;">Rate</td><td>₹${order.ratePerKg} / kg</td></tr>
            <tr><td style="padding:8px 0;color:var(--muted);">Total Amount</td><td style="font-weight:700;font-size:16px;color:var(--primary);">₹${order.totalAmount}</td></tr>
            <tr><td style="padding:8px 0;color:var(--muted);">Payment</td>
              <td>
                <c:choose>
                  <c:when test="${order.paymentStatus == 'PAID'}"><span class="badge badge-paid">Paid</span></c:when>
                  <c:otherwise><span class="badge badge-unpaid">Pending</span></c:otherwise>
                </c:choose>
              </td>
            </tr>
            <tr><td style="padding:8px 0;color:var(--muted);">Mode</td><td>${order.paymentMode != null ? order.paymentMode : '-'}</td></tr>
          </table>
        </div>

      </div>

      <!-- Status & Actions -->
      <div style="display:flex;flex-direction:column;gap:20px;">

        <div class="card">
          <div class="card-title">📊 Order Status</div>

          <!-- Status Flow -->
          <div style="display:flex;flex-direction:column;gap:12px;margin-bottom:20px;">
            <c:forEach var="st" items="${['RECEIVED','STEAMING','MILLING','READY','DELIVERED']}">
              <%-- handled below with simple if/else --%>
            </c:forEach>

            <div style="display:flex;align-items:center;gap:10px;">
              <div style="width:32px;height:32px;border-radius:50%;background:${order.status == 'RECEIVED' || order.status == 'STEAMING' || order.status == 'MILLING' || order.status == 'READY' || order.status == 'DELIVERED' ? 'var(--green)' : 'var(--border)'};display:flex;align-items:center;justify-content:center;color:white;font-size:13px;font-weight:700;flex-shrink:0;">✓</div>
              <span style="font-size:13px;font-weight:600;">Received</span>
            </div>
            <div style="width:2px;height:16px;background:var(--border);margin-left:15px;"></div>
            <div style="display:flex;align-items:center;gap:10px;">
              <div style="width:32px;height:32px;border-radius:50%;background:${order.status == 'STEAMING' || order.status == 'MILLING' || order.status == 'READY' || order.status == 'DELIVERED' ? 'var(--green)' : 'var(--border)'};display:flex;align-items:center;justify-content:center;color:white;font-size:13px;font-weight:700;flex-shrink:0;">${order.status == 'STEAMING' || order.status == 'MILLING' || order.status == 'READY' || order.status == 'DELIVERED' ? '✓' : '2'}</div>
              <span style="font-size:13px;font-weight:600;">Steaming</span>
            </div>
            <div style="width:2px;height:16px;background:var(--border);margin-left:15px;"></div>
            <div style="display:flex;align-items:center;gap:10px;">
              <div style="width:32px;height:32px;border-radius:50%;background:${order.status == 'MILLING' || order.status == 'READY' || order.status == 'DELIVERED' ? 'var(--green)' : 'var(--border)'};display:flex;align-items:center;justify-content:center;color:white;font-size:13px;font-weight:700;flex-shrink:0;">${order.status == 'MILLING' || order.status == 'READY' || order.status == 'DELIVERED' ? '✓' : '3'}</div>
              <span style="font-size:13px;font-weight:600;">Milling</span>
            </div>
            <div style="width:2px;height:16px;background:var(--border);margin-left:15px;"></div>
            <div style="display:flex;align-items:center;gap:10px;">
              <div style="width:32px;height:32px;border-radius:50%;background:${order.status == 'READY' || order.status == 'DELIVERED' ? 'var(--green)' : 'var(--border)'};display:flex;align-items:center;justify-content:center;color:white;font-size:13px;font-weight:700;flex-shrink:0;">${order.status == 'READY' || order.status == 'DELIVERED' ? '✓' : '4'}</div>
              <span style="font-size:13px;font-weight:600;">Ready for Pickup</span>
            </div>
            <div style="width:2px;height:16px;background:var(--border);margin-left:15px;"></div>
            <div style="display:flex;align-items:center;gap:10px;">
              <div style="width:32px;height:32px;border-radius:50%;background:${order.status == 'DELIVERED' ? 'var(--green)' : 'var(--border)'};display:flex;align-items:center;justify-content:center;color:white;font-size:13px;font-weight:700;flex-shrink:0;">${order.status == 'DELIVERED' ? '✓' : '5'}</div>
              <span style="font-size:13px;font-weight:600;">Delivered</span>
            </div>
          </div>

          <!-- Update Status Form -->
          <c:if test="${order.status != 'DELIVERED'}">
            <div class="divider"></div>
            <p style="font-size:12px;color:var(--muted);margin-bottom:10px;">Update to next status:</p>
            <form action="${pageContext.request.contextPath}/orders/updateStatus" method="post">
              <input type="hidden" name="orderId" value="${order.id}"/>
              <div class="flex gap-2">
                <select name="status" style="flex:1;">
                  <option value="RECEIVED">Received</option>
                  <option value="STEAMING">Steaming</option>
                  <option value="MILLING">Milling</option>
                  <option value="READY">Ready</option>
                  <option value="DELIVERED">Delivered</option>
                </select>
                <button type="submit" class="btn btn-primary">Update</button>
              </div>
            </form>
          </c:if>
        </div>

        <!-- Mark Paid -->
        <c:if test="${order.paymentStatus == 'PENDING'}">
          <div class="card">
            <div class="card-title">💳 Collect Payment</div>
            <p style="font-size:13px;color:var(--muted);margin-bottom:14px;">Amount due: <strong style="color:var(--primary);font-size:16px;">₹${order.totalAmount}</strong></p>
            <form action="${pageContext.request.contextPath}/billing/markPaid" method="post">
              <input type="hidden" name="orderId" value="${order.id}"/>
              <div class="form-group" style="margin-bottom:12px;">
                <label>Payment Mode</label>
                <select name="paymentMode">
                  <option value="CASH">Cash</option>
                  <option value="UPI">UPI</option>
                  <option value="BANK">Bank Transfer</option>
                </select>
              </div>
              <button type="submit" class="btn btn-gold" style="width:100%;justify-content:center;">✅ Mark as Paid</button>
            </form>
          </div>
        </c:if>

      </div>
    </div>
  </div>
</div>
</body>
</html>
