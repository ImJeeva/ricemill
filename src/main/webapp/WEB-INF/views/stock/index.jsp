<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Stock — Rice Mill</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css"/>
</head>
<body>
<c:set var="page" value="stock"/>
<%@ include file="../sidebar.jsp" %>

<div class="main">
  <div class="topbar">
    <h1>Stock Management</h1>
    <div class="topbar-right">
      <button class="btn btn-primary btn-block" onclick="openModal()">+ Add Stock Entry</button>
    </div>
  </div>

  <div class="content">

    <!-- Stock Summary Cards -->
    <div class="stats-grid" style="grid-template-columns:repeat(7,1fr); margin-bottom:24px;">
      <c:forEach var="entry" items="${stockMap}">
        <div class="stat-card" style="flex-direction:column; align-items:flex-start; gap:10px;">
          <div class="stat-icon brown" style="font-size:24px;">
            <c:choose>
              <c:when test="${entry.key == 'RAW_RICE'}">🌾</c:when>
              <c:when test="${entry.key == 'STEAMED_RICE'}">🍚</c:when>
              <c:when test="${entry.key == 'RAW_WHEAT'}">🌾</c:when>
              <c:when test="${entry.key == 'STEAMED_WHEAT'}">🍞</c:when>
              <c:when test="${entry.key == 'MIRCHI_POWDER'}">🌶️</c:when>
              <c:when test="${entry.key == 'MALLI_POWDER'}">🌿</c:when>
              <c:when test="${entry.key == 'THAVOOTU'}">🪨</c:when>
            </c:choose>
          </div>
          <div>
            <p style="font-size:18px;font-weight:700;">
              <c:choose>
                <c:when test="${entry.value == null or entry.value == 0}">N/A</c:when>
                <c:otherwise><fmt:formatNumber value="${entry.value}" maxFractionDigits="1"/> kg</c:otherwise>
              </c:choose>
            </p>
            <span>
              <c:choose>
                <c:when test="${entry.key == 'RAW_RICE'}">Raw Rice</c:when>
                <c:when test="${entry.key == 'STEAMED_RICE'}">Steamed Rice</c:when>
                <c:when test="${entry.key == 'RAW_WHEAT'}">Raw Wheat</c:when>
                <c:when test="${entry.key == 'STEAMED_WHEAT'}">Steamed Wheat</c:when>
                <c:when test="${entry.key == 'MIRCHI_POWDER'}">Mirchi Powder</c:when>
                <c:when test="${entry.key == 'MALLI_POWDER'}">Malli Powder</c:when>
                <c:when test="${entry.key == 'THAVOOTU'}">Thavootu</c:when>
              </c:choose>
            </span>
          </div>
        </div>
      </c:forEach>
    </div>

    <!-- Stock History Table -->
    <div class="card">
      <div class="card-title">📦 Stock History</div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>#</th><th>Product</th><th>Type</th><th>Quantity</th><th>Note</th><th>Date</th></tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${empty entries}">
                <tr><td colspan="6" style="text-align:center;color:var(--muted);padding:24px;">No stock entries yet</td></tr>
              </c:when>
              <c:otherwise>
                <c:forEach var="e" items="${entries}">
                  <tr>
                    <td>#${e.id}</td>
                    <td>
                      <c:choose>
                        <c:when test="${e.product == 'RAW_RICE'}">🌾 Raw Rice</c:when>
                        <c:when test="${e.product == 'STEAMED_RICE'}">🍚 Steamed Rice</c:when>
                        <c:when test="${e.product == 'RAW_WHEAT'}">🌾 Raw Wheat</c:when>
                        <c:when test="${e.product == 'STEAMED_WHEAT'}">🍞 Steamed Wheat</c:when>
                        <c:when test="${e.product == 'MIRCHI_POWDER'}">🌶️ Mirchi Powder</c:when>
                        <c:when test="${e.product == 'MALLI_POWDER'}">🌿 Malli Powder</c:when>
                        <c:when test="${e.product == 'THAVOOTU'}">🪨 Thavootu</c:when>
                      </c:choose>
                    </td>
                    <td>
                      <c:choose>
                        <c:when test="${e.type == 'INCOMING'}"><span class="badge badge-ready">Incoming</span></c:when>
                        <c:otherwise><span class="badge badge-unpaid">Outgoing</span></c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <c:choose>
                        <c:when test="${e.type == 'INCOMING'}">+<fmt:formatNumber value="${e.quantity}" maxFractionDigits="1"/> kg</c:when>
                        <c:otherwise>−<fmt:formatNumber value="${e.quantity}" maxFractionDigits="1"/> kg</c:otherwise>
                      </c:choose>
                    </td>
                    <td>${not empty e.note ? e.note : '-'}</td>
                    <td>${e.entryDate}</td>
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

<!-- Add Stock Modal (Bottom Sheet for Mobile) -->
<div id="addStockModal" class="modal-overlay">
  <div class="modal-content">
    <div class="modal-header">
      <h3>+ Add Stock Entry</h3>
      <button class="btn btn-outline btn-sm" onclick="closeModal()">✕</button>
    </div>
    <form action="${pageContext.request.contextPath}/stock/save" method="post">
      <div class="form-grid">
        <div class="form-group">
          <label>Product *</label>
          <select name="product" required>
            <option value="">Select product</option>
            <option value="RAW_RICE">🌾 Raw Rice</option>
            <option value="STEAMED_RICE">🍚 Steamed Rice</option>
            <option value="RAW_WHEAT">🌾 Raw Wheat</option>
            <option value="STEAMED_WHEAT">🍞 Steamed Wheat</option>
            <option value="MIRCHI_POWDER">🌶️ Mirchi Powder</option>
            <option value="MALLI_POWDER">🌿 Malli Powder</option>
            <option value="THAVOOTU">🪨 Thavootu</option>
          </select>
        </div>
        <div class="form-group">
          <label>Type *</label>
          <select name="type" required>
            <option value="INCOMING">Incoming (+)</option>
            <option value="OUTGOING">Outgoing (-)</option>
          </select>
        </div>
        <div class="form-group">
          <label>Quantity (kg) *</label>
          <input type="number" name="quantity" placeholder="e.g. 100" min="0.1" step="0.1" required/>
        </div>
        <div class="form-group">
          <label>Date *</label>
          <input type="date" name="date" required/>
        </div>
        <div class="form-group">
          <label>Supplier / Note</label>
          <input type="text" name="note" placeholder="Supplier or reason"/>
        </div>
      </div>
      <div class="flex gap-2 mt-4">
        <button type="submit" class="btn btn-primary btn-block">✅ Save</button>
        <button type="button" class="btn btn-outline btn-block" onclick="closeModal()">Cancel</button>
      </div>
    </form>
  </div>
</div>

<script>
function openModal() {
  document.getElementById('addStockModal').classList.add('show');
  document.body.style.overflow = 'hidden';
}
function closeModal() {
  document.getElementById('addStockModal').classList.remove('show');
  document.body.style.overflow = '';
}
document.querySelector('[onclick*="addStockModal"]').addEventListener('click', openModal);
</script>

</body>
</html>
