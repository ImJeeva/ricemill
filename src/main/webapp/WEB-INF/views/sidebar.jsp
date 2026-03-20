<%-- sidebar.jsp — included in every view --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- Mobile Header -->
<div class="mobile-header mobile-only">
  <div class="mobile-header-content">
    <div>
      <h1>Rice Mill</h1>
    </div>
    <button class="menu-btn" onclick="toggleSidebar()">☰</button>
  </div>
</div>

<!-- Sidebar Overlay -->
<div class="sidebar-overlay mobile-only" id="sidebarOverlay" onclick="toggleSidebar()"></div>

<!-- Sidebar -->
<div class="sidebar mobile-only" id="mobileSidebar">
  <div class="sidebar-logo">
    <div>
      <h2>Rice Mill</h2>
      <span>Management System</span>
    </div>
    <button class="close-btn" onclick="toggleSidebar()">✕</button>
  </div>

  <nav>
    <div class="nav-section">Main</div>
    <a href="${pageContext.request.contextPath}/dashboard" class="nav-item ${page == 'dashboard' ? 'active' : ''}" onclick="closeSidebarOnNav()">
      <span class="icon">🏠</span> Dashboard
    </a>

    <div class="nav-section">Operations</div>
    <a href="${pageContext.request.contextPath}/orders" class="nav-item ${page == 'orders' ? 'active' : ''}" onclick="closeSidebarOnNav()">
      <span class="icon">📋</span> Customer Orders
    </a>
    <a href="${pageContext.request.contextPath}/stock" class="nav-item ${page == 'stock' ? 'active' : ''}" onclick="closeSidebarOnNav()">
      <span class="icon">📦</span> Stock Management
    </a>
    <a href="${pageContext.request.contextPath}/billing" class="nav-item ${page == 'billing' ? 'active' : ''}" onclick="closeSidebarOnNav()">
      <span class="icon">💰</span> Billing & Payments
    </a>

    <div class="nav-section">Insights</div>
    <a href="${pageContext.request.contextPath}/reports" class="nav-item ${page == 'reports' ? 'active' : ''}" onclick="closeSidebarOnNav()">
      <span class="icon">📈</span> Reports
    </a>

    <div class="nav-section">Admin</div>
    <a href="${pageContext.request.contextPath}/settings" class="nav-item ${page == 'settings' ? 'active' : ''}" onclick="closeSidebarOnNav()">
      <span class="icon">⚙️</span> Settings
    </a>
  </nav>

  <div class="sidebar-footer">
    <div class="user">
      <c:set var="user" value="${sessionScope.loggedInUser}"/>
      <c:set var="initials" value="${user.username.substring(0, 2).toUpperCase()}"/>
      <div class="avatar">${initials}</div>
      <div class="user-info">
        <p>${user.username}</p>
        <span>${user.role}</span>
      </div>
    </div>
    <a href="${pageContext.request.contextPath}/logout" class="logout-link">🚪 Logout</a>
  </div>
</div>

<!-- Desktop Sidebar -->
<div class="sidebar desktop-only">
  <div class="sidebar-logo">
    <h2>Rice Mill</h2>
    <span>Management System</span>
  </div>

  <nav>
    <div class="nav-section">Main</div>
    <a href="${pageContext.request.contextPath}/dashboard" class="nav-item ${page == 'dashboard' ? 'active' : ''}">
      <span class="icon">🏠</span> Dashboard
    </a>

    <div class="nav-section">Operations</div>
    <a href="${pageContext.request.contextPath}/orders" class="nav-item ${page == 'orders' ? 'active' : ''}">
      <span class="icon">📋</span> Customer Orders
    </a>
    <a href="${pageContext.request.contextPath}/stock" class="nav-item ${page == 'stock' ? 'active' : ''}">
      <span class="icon">📦</span> Stock Management
    </a>
    <a href="${pageContext.request.contextPath}/billing" class="nav-item ${page == 'billing' ? 'active' : ''}">
      <span class="icon">💰</span> Billing & Payments
    </a>

    <div class="nav-section">Insights</div>
    <a href="${pageContext.request.contextPath}/reports" class="nav-item ${page == 'reports' ? 'active' : ''}">
      <span class="icon">📈</span> Reports
    </a>

    <div class="nav-section">Admin</div>
    <a href="${pageContext.request.contextPath}/settings" class="nav-item ${page == 'settings' ? 'active' : ''}">
      <span class="icon">⚙️</span> Settings
    </a>
  </nav>

  <div class="sidebar-footer">
    <div class="user">
      <c:set var="user" value="${sessionScope.loggedInUser}"/>
      <c:set var="initials" value="${user.username.substring(0, 2).toUpperCase()}"/>
      <div class="avatar">${initials}</div>
      <div class="user-info">
        <p>${user.username}</p>
        <span>${user.role}</span>
      </div>
    </div>
    <a href="${pageContext.request.contextPath}/logout" class="logout-link">🚪 Logout</a>
  </div>
</div>

<!-- Mobile Bottom Navigation -->
<nav class="mobile-bottom-nav mobile-only">
  <div class="mobile-nav-items">
    <a href="${pageContext.request.contextPath}/dashboard" class="mobile-nav-item ${page == 'dashboard' ? 'active' : ''}">
      <span class="nav-icon">🏠</span>
      <span>Home</span>
    </a>
    <a href="${pageContext.request.contextPath}/orders" class="mobile-nav-item ${page == 'orders' ? 'active' : ''}">
      <span class="nav-icon">📋</span>
      <span>Orders</span>
    </a>
    <a href="${pageContext.request.contextPath}/billing" class="mobile-nav-item ${page == 'billing' ? 'active' : ''}">
      <span class="nav-icon">💰</span>
      <span>Payments</span>
    </a>
    <a href="${pageContext.request.contextPath}/stock" class="mobile-nav-item ${page == 'stock' ? 'active' : ''}">
      <span class="nav-icon">📦</span>
      <span>Stock</span>
    </a>
  </div>
</nav>

<script>
function toggleSidebar() {
  var sidebar = document.getElementById('mobileSidebar');
  var overlay = document.getElementById('sidebarOverlay');
  sidebar.classList.toggle('open');
  overlay.classList.toggle('show');
  document.body.style.overflow = sidebar.classList.contains('open') ? 'hidden' : '';
}

function closeSidebarOnNav() {
  var sidebar = document.getElementById('mobileSidebar');
  var overlay = document.getElementById('sidebarOverlay');
  sidebar.classList.remove('open');
  overlay.classList.remove('show');
  document.body.style.overflow = '';
}
</script>
