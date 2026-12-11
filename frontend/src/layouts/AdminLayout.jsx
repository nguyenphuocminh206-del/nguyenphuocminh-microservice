import { Outlet, Link, NavLink } from "react-router-dom";

export default function AdminLayout() {
  return (
    <div className="admin-container">
      <aside className="admin-sidebar">
        <div className="admin-brand">
          <span className="admin-brand-icon" aria-hidden="true">🧋</span>
          <h2>Hai ly</h2>
          <p className="admin-brand-sub">Quản trị Microservices</p>
        </div>
        <nav className="admin-menu">
          <NavLink
            to="/admin"
            end
            className={({ isActive }) => `admin-nav-item ${isActive ? "active" : ""}`}
          >
            📊 Tổng quan (Dashboard)
          </NavLink>
          <NavLink
            to="/admin/categories"
            className={({ isActive }) => `admin-nav-item ${isActive ? "active" : ""}`}
          >
            📂 Quản lý loại món
          </NavLink>
          <NavLink
            to="/admin/products"
            className={({ isActive }) => `admin-nav-item ${isActive ? "active" : ""}`}
          >
            ☕ Quản lý thực đơn
          </NavLink>
          <NavLink
            to="/admin/orders"
            className={({ isActive }) => `admin-nav-item ${isActive ? "active" : ""}`}
          >
            🧾 Quản lý đơn hàng
          </NavLink>
          <NavLink
            to="/admin/customers"
            className={({ isActive }) => `admin-nav-item ${isActive ? "active" : ""}`}
          >
            👥 Quản lý khách hàng
          </NavLink>
          <NavLink
            to="/admin/inventory"
            className={({ isActive }) => `admin-nav-item ${isActive ? "active" : ""}`}
          >
            📦 Quản lý kho
          </NavLink>
          <div className="admin-menu-divider" />
          <Link to="/products" className="admin-nav-item">
            🛒 Xem trang Client
          </Link>
        </nav>
      </aside>
      <div className="admin-main">
        <header className="admin-header">
          <h3>Hệ thống Quản trị Quán Nước</h3>
          <Link to="/" className="btn-back-home">
            Về trang chủ
          </Link>
        </header>
        <div className="admin-content">
          <Outlet />
        </div>
      </div>
    </div>
  );
}
