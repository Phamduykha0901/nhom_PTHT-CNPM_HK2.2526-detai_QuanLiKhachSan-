// js/api.js
const BASE_URL = 'http://localhost:3000/api';

async function apiFetch(endpoint, options = {}) {
    const token = localStorage.getItem('accessToken');
    const config = {
        headers: {
            'Content-Type': 'application/json',
            ...(token ? { 'Authorization': `Bearer ${token}` } : {})
        },
        ...options
    };

    let res;
    try {
        res = await fetch(`${BASE_URL}${endpoint}`, config);
    } catch (e) {
        throw new Error('Không thể kết nối đến server. Vui lòng kiểm tra backend đang chạy.');
    }

    if (res.status === 401 && endpoint !== '/auth/login' && endpoint !== '/auth/refresh') {
        const refreshed = await tryRefreshToken();
        if (refreshed) {
            config.headers['Authorization'] = `Bearer ${localStorage.getItem('accessToken')}`;
            res = await fetch(`${BASE_URL}${endpoint}`, config);
        } else {
            logout();
            return;
        }
    }

    const json = await res.json().catch(() => ({}));
    if (!res.ok) throw new Error(json.message || `Lỗi hệ thống (${res.status})`);
    if (json.status === 'success') return json;
    if (!json.success && json.message) throw new Error(json.message);
    return json;
}

async function tryRefreshToken() {
    const rt = localStorage.getItem('refreshToken');
    if (!rt) return false;
    try {
        const res = await fetch(`${BASE_URL}/auth/refresh`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ refreshToken: rt })
        });
        const json = await res.json();
        if (json.accessToken) { localStorage.setItem('accessToken', json.accessToken); return true; }
    } catch { }
    return false;
}

function logout() {
    localStorage.clear();
    window.location.href = 'login.html';
}

// ── API METHODS ──────────────────────────────────
const API = {
    // Auth
    login: (body) => apiFetch('/auth/login', { method: 'POST', body: JSON.stringify(body) }),
    getMe: () => apiFetch('/auth/me'),
    logout: (body) => apiFetch('/auth/logout', { method: 'POST', body: JSON.stringify(body) }),

    // Branches
    getBranches: () => apiFetch('/branches'),

    // Bookings
    getBookings: (params = {}) => apiFetch(`/bookings?${new URLSearchParams(params)}`),
    createBooking: (body) => apiFetch('/bookings', { method: 'POST', body: JSON.stringify(body) }),
    checkIn: (id) => apiFetch(`/bookings/${id}/checkin`, { method: 'PATCH' }),
    checkOut: (id) => apiFetch(`/bookings/${id}/checkout`, { method: 'PATCH' }),
    payBooking: (id, body) => apiFetch(`/bookings/${id}/pay`, { method: 'POST', body: JSON.stringify(body) }),
    getBookingDetails: (id) => apiFetch(`/bookings/${id}/details`),

    // Rooms
    getRooms: (params = {}) => apiFetch(`/rooms?${new URLSearchParams(params)}`),
    getAvailableRooms: (params = {}) => apiFetch(`/rooms/available?${new URLSearchParams(params)}`),
    getRoomTypes: () => apiFetch('/rooms/types'),
    createRoomType: (body) => apiFetch('/rooms/types', { method: 'POST', body: JSON.stringify(body) }),
    createRoom: (body) => apiFetch('/rooms', { method: 'POST', body: JSON.stringify(body) }),
    updateRoom: (id, body) => apiFetch(`/rooms/${id}`, { method: 'PUT', body: JSON.stringify(body) }),
    updateRoomStatus: (id, body) => apiFetch(`/rooms/${id}/status`, { method: 'PATCH', body: JSON.stringify(body) }),

    // Customers
    getCustomers: (params = {}) => apiFetch(`/customers?${new URLSearchParams(params)}`),
    getCustomer: (id) => apiFetch(`/customers/${id}`),
    createCustomer: (body) => apiFetch('/customers', { method: 'POST', body: JSON.stringify(body) }),
    updateCustomer: (id, body) => apiFetch(`/customers/${id}`, { method: 'PUT', body: JSON.stringify(body) }),

    // Employees
    getEmployees: (params = {}) => apiFetch(`/employees?${new URLSearchParams(params)}`),
    createEmployee: (body) => apiFetch('/employees', { method: 'POST', body: JSON.stringify(body) }),
    updateEmployee: (id, body) => apiFetch(`/employees/${id}`, { method: 'PUT', body: JSON.stringify(body) }),
    deleteEmployee: (id) => apiFetch(`/employees/${id}`, { method: 'DELETE' }),

    // Invoices
    getInvoices: (params = {}) => apiFetch(`/invoices?${new URLSearchParams(params)}`),
    getInvoice: (id) => apiFetch(`/invoices/${id}`),

    // Payments
    createPayment: (body) => apiFetch('/payments', { method: 'POST', body: JSON.stringify(body) }),
    mockOnlinePayment: (body) => apiFetch('/payments/mock-online', { method: 'POST', body: JSON.stringify(body) }),

    // Services
    getServices: (params = {}) => apiFetch(`/services?${new URLSearchParams(params)}`),
    useService: (body) => apiFetch('/services/use', { method: 'POST', body: JSON.stringify(body) }),
    createService: (body) => apiFetch('/services', { method: 'POST', body: JSON.stringify(body) }),
    updateService: (id, body) => apiFetch(`/services/${id}`, { method: 'PUT', body: JSON.stringify(body) }),
    deleteService: (id) => apiFetch(`/services/${id}`, { method: 'DELETE' }),

    // Reports
    getRevenue: (startDate, endDate) => apiFetch(`/reports/revenue?startDate=${startDate}&endDate=${endDate}`),
    getOccupancy: () => apiFetch('/reports/occupancy'),
    getServiceRevenue: (startDate, endDate) => apiFetch(`/reports/service-revenue?startDate=${startDate}&endDate=${endDate}`),

    // Discounts  ← MỚI
    getDiscountRules: () => apiFetch('/discounts'),
    getActiveDiscountRules: (branchId) => apiFetch(`/discounts/active${branchId ? '?branchId=' + branchId : ''}`),
    createDiscountRule: (body) => apiFetch('/discounts', { method: 'POST', body: JSON.stringify(body) }),
    updateDiscountRule: (id, body) => apiFetch(`/discounts/${id}`, { method: 'PUT', body: JSON.stringify(body) }),
    deleteDiscountRule: (id) => apiFetch(`/discounts/${id}`, { method: 'DELETE' }),
};

// ── HELPERS ─────────────────────────────────────
function formatVND(amount) {
    if (!amount && amount !== 0) return '–';
    return new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(amount);
}
function formatDate(dt) {
    if (!dt) return '–';
    // Hiển thị theo giờ Việt Nam (UTC+7), định dạng dd/mm/yyyy
    const d = new Date(dt);
    const vnTime = new Date(d.toLocaleString('en-US', { timeZone: 'Asia/Ho_Chi_Minh' }));
    const day   = String(vnTime.getDate()).padStart(2, '0');
    const month = String(vnTime.getMonth() + 1).padStart(2, '0');
    const year  = vnTime.getFullYear();
    return `${day}/${month}/${year}`;
}
function formatDateTime(dt) {
    if (!dt) return '–';
    // Hiển thị theo giờ Việt Nam (UTC+7), định dạng dd/mm/yyyy HH:MM (24h)
    const d = new Date(dt);
    const vnTime = new Date(d.toLocaleString('en-US', { timeZone: 'Asia/Ho_Chi_Minh' }));
    const day   = String(vnTime.getDate()).padStart(2, '0');
    const month = String(vnTime.getMonth() + 1).padStart(2, '0');
    const year  = vnTime.getFullYear();
    const hour  = String(vnTime.getHours()).padStart(2, '0');
    const min   = String(vnTime.getMinutes()).padStart(2, '0');
    return `${day}/${month}/${year} ${hour}:${min}`;
}
function getUser() {
    try { return JSON.parse(localStorage.getItem('user')) || {}; } catch { return {}; }
}
function getRoleName(role) {
    const map = { 0: 'Admin', 1: 'Quản lý', 2: 'Lễ tân', 3: 'Buồng phòng', 4: 'Kế toán' };
    return map[role] ?? 'Không xác định';
}
function getInitials(name) {
    if (!name) return 'U';
    return name.split(' ').slice(-2).map(w => w[0]).join('').toUpperCase();
}

function showToast(msg, type = 'info') {
    const icons = { success: '✅', error: '❌', info: 'ℹ️', warning: '⚠️' };
    const container = document.getElementById('toast-container');
    if (!container) return;
    const el = document.createElement('div');
    el.className = `toast toast-${type}`;
    el.innerHTML = `<span class="toast-icon">${icons[type]}</span><span class="toast-msg">${msg}</span>`;
    container.appendChild(el);
    setTimeout(() => { el.classList.add('hiding'); setTimeout(() => el.remove(), 300); }, 3500);
}

function showConfirm(msg) {
    return new Promise(resolve => {
        const overlay = document.createElement('div');
        overlay.className = 'modal-overlay';
        overlay.innerHTML = `
      <div class="modal" style="max-width:420px">
        <div class="modal-body" style="text-align:center;padding:28px 24px">
          <div style="font-size:36px;margin-bottom:12px">⚠️</div>
          <p style="font-size:15px;font-weight:600;margin-bottom:8px">Xác nhận thao tác</p>
          <p style="font-size:13px;color:var(--text-secondary)">${msg}</p>
        </div>
        <div class="modal-footer" style="justify-content:center">
          <button class="btn btn-ghost" id="confirm-no">Hủy</button>
          <button class="btn btn-danger" id="confirm-yes">Xác nhận</button>
        </div>
      </div>`;
        document.body.appendChild(overlay);
        overlay.querySelector('#confirm-yes').onclick = () => { overlay.remove(); resolve(true); };
        overlay.querySelector('#confirm-no').onclick = () => { overlay.remove(); resolve(false); };
    });
}

function renderPagination(containerId, infoId, pagination, onPageChange) {
    const { page, total, totalPages, limit } = pagination;
    const info = document.getElementById(infoId);
    const wrap = document.getElementById(containerId);
    if (!wrap) return;
    const from = (page - 1) * limit + 1;
    const to = Math.min(page * limit, total);
    if (info) info.textContent = `Hiển thị ${total > 0 ? from : 0}–${to} / ${total} kết quả`;

    window.__paginationCb = onPageChange;
    const pages = [];
    pages.push(`<button class="page-btn" ${page <= 1 ? 'disabled' : ''} onclick="window.__paginationCb(${page - 1})">‹</button>`);
    for (let i = 1; i <= totalPages; i++) {
        if (i === 1 || i === totalPages || Math.abs(i - page) <= 1)
            pages.push(`<button class="page-btn ${i === page ? 'active' : ''}" onclick="window.__paginationCb(${i})">${i}</button>`);
        else if (Math.abs(i - page) === 2)
            pages.push(`<span style="color:var(--text-muted);padding:0 4px">…</span>`);
    }
    pages.push(`<button class="page-btn" ${page >= totalPages ? 'disabled' : ''} onclick="window.__paginationCb(${page + 1})">›</button>`);
    wrap.innerHTML = pages.join('');
}

function renderSidebar(activePage) {
    const user = getUser();
    const role = user.role ?? -1;
    const nav = [
        {
            section: 'TỔNG QUAN', items: [
                { id: 'dashboard', icon: '📊', label: 'Dashboard', href: 'dashboard.html', roles: [0, 1, 2, 3, 4] }
            ]
        },
        {
            section: 'NGHIỆP VỤ', items: [
                { id: 'bookings', icon: '📋', label: 'Đặt phòng', href: 'bookings.html', roles: [0, 1, 2, 3] },
                { id: 'rooms', icon: '🛏️', label: 'Quản lý phòng', href: 'rooms.html', roles: [0, 1, 2, 3] },
                { id: 'customers', icon: '👤', label: 'Khách hàng', href: 'customers.html', roles: [0, 1, 2] },
                { id: 'invoices', icon: '🧾', label: 'Hóa đơn', href: 'invoices.html', roles: [0, 1, 4] },
                { id: 'services', icon: '🛎️', label: 'Dịch vụ', href: 'services.html', roles: [0, 1, 2] },
            ]
        },
        {
            section: 'QUẢN LÝ', items: [
                { id: 'employees', icon: '👨‍💼', label: 'Nhân viên', href: 'employees.html', roles: [0, 1] },
                { id: 'reports',   icon: '📈', label: 'Báo cáo',    href: 'reports.html',   roles: [0, 1, 4] },
                { id: 'discounts', icon: '🏷️', label: 'Giảm giá',   href: 'discounts.html', roles: [0, 1, 2] },
            ]
        }
    ];

    let html = `
    <a href="dashboard.html" class="sidebar-logo">
      <div class="logo-icon">⭐</div>
      <div class="logo-text-wrap">
        <div class="logo-name">SaoViet</div>
        <div class="logo-sub">Hotel Management</div>
      </div>
    </a>
    <nav class="sidebar-nav">`;

    nav.forEach(section => {
        const visible = section.items.filter(i => i.roles.includes(role));
        if (!visible.length) return;
        html += `<div class="nav-section"><div class="nav-section-label">${section.section}</div>`;
        visible.forEach(item => {
            html += `<a class="nav-item${item.id === activePage ? ' active' : ''}" href="${item.href}">
        <span class="nav-icon">${item.icon}</span>${item.label}</a>`;
        });
        html += `</div>`;
    });

    html += `</nav>
    <div class="sidebar-user">
      <div class="user-avatar">${getInitials(user.full_name)}</div>
      <div class="user-info">
        <div class="user-name">${user.full_name || user.username || 'Người dùng'}</div>
        <div class="user-role">${getRoleName(role)}</div>
      </div>
      <button class="btn-logout" onclick="doLogout()" title="Đăng xuất">⏻</button>
    </div>`;

    const sidebar = document.getElementById('sidebar');
    if (sidebar) sidebar.innerHTML = html;
}

async function doLogout() {
    const rt = localStorage.getItem('refreshToken');
    try { if (rt) await API.logout({ refreshToken: rt }); } catch { }
    localStorage.clear();
    window.location.href = 'login.html';
}

function authGuard() {
    const token = localStorage.getItem('accessToken');
    if (!token) { window.location.href = 'login.html'; return false; }
    return true;
}

function bookingStatusBadge(status) {
    const map = {
        0: ['badge-gray', 'Chờ xác nhận'], 1: ['badge-blue', 'Đã xác nhận'],
        2: ['badge-green', 'Đang ở'], 3: ['badge-purple', 'Đã trả phòng'], 4: ['badge-gold', 'Đã thanh toán']
    };
    const [cls, label] = map[status] ?? ['badge-gray', 'Không xác định'];
    return `<span class="badge ${cls}">${label}</span>`;
}

function roomStatusBadge(status) {
    const map = {
        0: ['badge-green',   'Trống'],
        1: ['badge-red',     'Có khách'],
        2: ['badge-warning', 'Đang dọn'],
        3: ['badge-gray',    'Bảo trì'],
        4: ['badge-purple',  'Vừa trả phòng']
    };
    const [cls, label] = map[status] ?? ['badge-gray', '–'];
    return `<span class="badge ${cls}">${label}</span>`;
}