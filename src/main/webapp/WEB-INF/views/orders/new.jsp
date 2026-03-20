<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>New Order — Rice Mill</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css"/>
</head>
<body>
<c:set var="page" value="orders"/>
<%@ include file="../sidebar.jsp" %>

<div class="main">
  <div class="topbar">
    <h1>New Customer Order</h1>
    <div class="topbar-right">
      <a href="${pageContext.request.contextPath}/orders" class="btn btn-outline">← Back to Orders</a>
    </div>
  </div>

  <div class="content">
    <form action="${pageContext.request.contextPath}/orders/save" method="post">

      <div class="grid-2" style="align-items:start;">

        <!-- Left: Order Details -->
        <div style="display:flex;flex-direction:column;gap:20px;">

          <div class="card">
            <div class="card-title">👤 Customer Details</div>
            <div class="form-grid">
              <div class="form-group full">
                <label>Customer Name *</label>
                <input type="text" name="customerName" placeholder="Enter customer name" required/>
              </div>
              <div class="form-group">
                <label>Phone Number</label>
                <input type="tel" name="phone" placeholder="e.g. 9876543210"/>
              </div>
              <div class="form-group">
                <label>Order Date *</label>
                <input type="date" name="orderDate" required/>
              </div>
            </div>
          </div>

          <div class="card">
            <div class="card-title">🌾 Rice / Wheat Details</div>
            <div class="form-grid">
              <div class="form-group">
                <label>Grain Type / Name *</label>
                <input type="text" name="riceType" placeholder="e.g. Samba, Ponni, Raw Rice, Wheat" required/>
              </div>
              <div class="form-group">
                <label>Weight *</label>
                <input type="number" name="weight" placeholder="Enter weight" step="0.1" min="0" required/>
              </div>
              <div class="form-group">
                <label>Unit</label>
                <select name="unit">
                  <option value="kg">Kg</option>
                  <option value="ton">Ton</option>
                </select>
              </div>
              <div class="form-group">
                <label>Service Type *</label>
                <select name="serviceType" required>
                  <option value="">Select service</option>
                  <option value="STEAM_MILL">Steam + Mill</option>
                  <option value="STEAM_ONLY">Steaming Only</option>
                  <option value="MILL_ONLY">Milling Only</option>
                </select>
              </div>
            </div>
          </div>

          <div class="card">
            <div class="card-title">📝 Notes</div>
            <div class="form-group">
              <label>Additional Notes</label>
              <textarea name="notes" placeholder="Any special instructions or notes..."></textarea>
            </div>
          </div>

        </div>

        <!-- Right: Billing Preview -->
        <div style="display:flex;flex-direction:column;gap:20px;">

          <div class="card">
            <div class="card-title">💰 Billing</div>
            <div class="form-grid">
              <div class="form-group">
                <label>Rate (per kg) ₹</label>
                <input type="number" name="ratePerKg" placeholder="e.g. 5" step="0.5" min="0"/>
              </div>
              <div class="form-group">
                <label>Total Amount ₹</label>
                <input type="number" name="totalAmount" id="totalAmount" placeholder="Auto calculated" readonly style="background:#f9f5f0;"/>
              </div>
              <div class="form-group full">
                <label>Payment Status</label>
                <select name="paymentStatus">
                  <option value="PENDING">Pending</option>
                  <option value="PAID">Paid</option>
                </select>
              </div>
              <div class="form-group full">
                <label>Payment Mode</label>
                <select name="paymentMode">
                  <option value="CASH">Cash</option>
                  <option value="UPI">UPI</option>
                  <option value="BANK">Bank Transfer</option>
                </select>
              </div>
            </div>
          </div>

          <div class="card">
            <div class="card-title">📊 Order Status</div>
            <div class="form-group">
              <label>Initial Status</label>
              <select name="status">
                <option value="RECEIVED">Received</option>
                <option value="STEAMING">Steaming</option>
                <option value="MILLING">Milling</option>
                <option value="READY">Ready</option>
              </select>
            </div>

            <!-- Status Flow Visual -->
            <div style="margin-top:16px; display:flex; align-items:center; gap:4px; font-size:11px; flex-wrap:wrap;">
              <span style="background:#e0e7ff;color:#3730a3;padding:4px 10px;border-radius:20px;font-weight:600;">Received</span>
              <span style="color:#ccc;">→</span>
              <span style="background:#fee2e2;color:#991b1b;padding:4px 10px;border-radius:20px;font-weight:600;">Steaming</span>
              <span style="color:#ccc;">→</span>
              <span style="background:#ffedd5;color:#9a3412;padding:4px 10px;border-radius:20px;font-weight:600;">Milling</span>
              <span style="color:#ccc;">→</span>
              <span style="background:#dcfce7;color:#166534;padding:4px 10px;border-radius:20px;font-weight:600;">Ready</span>
              <span style="color:#ccc;">→</span>
              <span style="background:#f0fdf4;color:#14532d;padding:4px 10px;border-radius:20px;font-weight:600;">Delivered</span>
            </div>
          </div>

          <div style="display:flex;gap:12px;">
            <button type="submit" class="btn btn-primary" style="flex:1;justify-content:center;">✅ Save Order</button>
            <a href="${pageContext.request.contextPath}/orders" class="btn btn-outline" style="flex:1;justify-content:center;">Cancel</a>
          </div>

        </div>
      </div>
    </form>
  </div>
</div>

<script>
  // Auto-calculate total
  const weightInput = document.querySelector('[name="weight"]');
  const rateInput   = document.querySelector('[name="ratePerKg"]');
  const totalField  = document.getElementById('totalAmount');
  function calcTotal() {
    const w = parseFloat(weightInput.value) || 0;
    const r = parseFloat(rateInput.value)   || 0;
    totalField.value = (w * r).toFixed(2);
  }
  weightInput.addEventListener('input', calcTotal);
  rateInput.addEventListener('input', calcTotal);
</script>
</body>
</html>
