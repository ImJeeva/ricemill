<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Settings — Rice Mill</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css"/>
</head>
<body>
<c:set var="page" value="settings"/>
<%@ include file="../sidebar.jsp" %>

<div class="main">
  <div class="topbar">
    <h1>Settings</h1>
  </div>

  <div class="content">
    <div class="grid-2" style="align-items:start;">

      <!-- Billing Rates -->
      <div class="card">
        <div class="card-title">💰 Billing Rates (₹ per kg)</div>
        <form action="${pageContext.request.contextPath}/settings/saveRates" method="post">
          <div class="form-grid">
            <div class="form-group">
              <label>Steam + Mill Rate</label>
              <input type="number" name="steamMillRate" value="${settings.steamMillRate}" step="0.5" min="0"/>
            </div>
            <div class="form-group">
              <label>Steaming Only</label>
              <input type="number" name="steamRate" value="${settings.steamOnlyRate}" step="0.5" min="0"/>
            </div>
            <div class="form-group">
              <label>Milling Only</label>
              <input type="number" name="millRate" value="${settings.millOnlyRate}" step="0.5" min="0"/>
            </div>
            <div class="form-group">
              <label>Mirchi Powder</label>
              <input type="number" name="mirchiRate" value="${settings.mirchiRate}" step="1" min="0"/>
            </div>
            <div class="form-group">
              <label>Malli Powder</label>
              <input type="number" name="malliRate" value="${settings.malliRate}" step="1" min="0"/>
            </div>
            <div class="form-group">
              <label>Thavootu</label>
              <input type="number" name="thavootuRate" value="${settings.thavootuRate}" step="0.5" min="0"/>
            </div>
          </div>
          <button type="submit" class="btn btn-primary mt-4">💾 Save Rates</button>
        </form>
      </div>

      <div style="display:flex;flex-direction:column;gap:20px;">

        <!-- Admin Users -->
        <div class="card">
          <div class="card-title">👥 Admin Users</div>

          <!-- User 1 -->
          <div style="padding:14px; background:#fdf8f2; border-radius:8px; margin-bottom:12px;">
            <div class="flex gap-2" style="margin-bottom:12px;">
              <div class="avatar">A1</div>
              <div><p style="font-size:13px;font-weight:600;">Admin 1</p><span class="text-muted">Owner</span></div>
            </div>
            <form action="${pageContext.request.contextPath}/settings/changePassword" method="post">
              <input type="hidden" name="userId" value="1"/>
              <div class="form-grid">
                <div class="form-group">
                  <label>New Username</label>
                  <input type="text" name="username" placeholder="Enter new username"/>
                </div>
                <div class="form-group">
                  <label>New Password</label>
                  <input type="password" name="password" placeholder="Enter new password"/>
                </div>
              </div>
              <button type="submit" class="btn btn-outline btn-sm mt-4">🔑 Update</button>
            </form>
          </div>

          <!-- User 2 -->
          <div style="padding:14px; background:#fdf8f2; border-radius:8px;">
            <div class="flex gap-2" style="margin-bottom:12px;">
              <div class="avatar">A2</div>
              <div><p style="font-size:13px;font-weight:600;">Admin 2</p><span class="text-muted">Staff</span></div>
            </div>
            <form action="${pageContext.request.contextPath}/settings/changePassword" method="post">
              <input type="hidden" name="userId" value="2"/>
              <div class="form-grid">
                <div class="form-group">
                  <label>New Username</label>
                  <input type="text" name="username" placeholder="Enter new username"/>
                </div>
                <div class="form-group">
                  <label>New Password</label>
                  <input type="password" name="password" placeholder="Enter new password"/>
                </div>
              </div>
              <button type="submit" class="btn btn-outline btn-sm mt-4">🔑 Update</button>
            </form>
          </div>
        </div>

        <!-- Mill Info -->
        <div class="card">
          <div class="card-title">🏭 Mill Information</div>
          <form action="${pageContext.request.contextPath}/settings/saveMill" method="post">
            <div class="form-grid">
              <div class="form-group full">
                <label>Mill Name</label>
                <input type="text" name="millName" value="${settings.millName}"/>
              </div>
              <div class="form-group full">
                <label>Address</label>
                <textarea name="address">${settings.address}</textarea>
              </div>
              <div class="form-group">
                <label>Phone</label>
                <input type="tel" name="phone" value="${settings.phone}"/>
              </div>
            </div>
            <button type="submit" class="btn btn-primary mt-4">💾 Save Info</button>
          </form>
        </div>

      </div>
    </div>
  </div>
</div>
</body>
</html>
