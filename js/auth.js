/* ============================================
   ADMIN AUTHENTICATION & SECURITY SYSTEM
   Enhanced with better debugging & reliability
   ============================================ */

// Robust Admin Authentication & Session Management
const AUTH_CONFIG = {
    SESSION_TIMEOUT: 2 * 60 * 60 * 1000, // 2 hours
    STORAGE_KEY: 'cpanhsAdminSession',
    DEBUG: true
};

const CREDENTIALS = {
    username: 'admin',
    password: 'admin123'
};

function authDebug(...args) {
    if (AUTH_CONFIG.DEBUG) {
        console.log('[AUTH DEBUG]', ...args);
    }
}

class AdminSession {
    static setSession(username) {
        const session = {
            username,
            loginTime: Date.now(),
            token: AdminSession.generateToken()
        };
        localStorage.setItem(AUTH_CONFIG.STORAGE_KEY, JSON.stringify(session));
        authDebug('Session set:', session);
        return true;
    }
    static getSession() {
        const session = JSON.parse(localStorage.getItem(AUTH_CONFIG.STORAGE_KEY));
        if (!session) return null;
        const elapsed = Date.now() - session.loginTime;
        if (elapsed > AUTH_CONFIG.SESSION_TIMEOUT) {
            AdminSession.clearSession();
            authDebug('Session expired');
            return null;
        }
        return session;
    }
    static isLoggedIn() {
        return !!AdminSession.getSession();
    }
    static clearSession() {
        localStorage.removeItem(AUTH_CONFIG.STORAGE_KEY);
        authDebug('Session cleared');
    }
    static getUsername() {
        const session = AdminSession.getSession();
        return session ? session.username : null;
    }
    static generateToken() {
        return 'token_' + Math.random().toString(36).substr(2, 9) + '_' + Date.now();
    }
}

class AuthValidator {
    static validateCredentials(username, password) {
        const valid = username === CREDENTIALS.username && password === CREDENTIALS.password;
        authDebug('Credentials validation:', { username, valid });
        return valid;
    }
}

function requireAuth() {
    if (!AdminSession.isLoggedIn()) {
        window.location.href = 'admin.html';
        return false;
    }
    return true;
}

function handleLogout() {
    AdminSession.clearSession();
    window.location.href = 'admin.html';
}

/**
 * Display session info
 */
function displaySessionInfo() {
    const session = AdminSession.getSession();
    if (session) {
        const userElement = document.getElementById('currentUser');
        if (userElement) {
            userElement.textContent = session.username;
        }
    }
}

// Check auth on page load
window.addEventListener('DOMContentLoaded', () => {
    const isDashboard = window.location.pathname.includes('admin-dashboard');
    const isAdmin = window.location.pathname.includes('admin.html');

    if (isDashboard && !AdminSession.isLoggedIn()) {
        window.location.href = 'admin.html';
    }

    if (isAdmin && AdminSession.isLoggedIn()) {
        window.location.href = 'admin-dashboard.html';
    }

    displaySessionInfo();
});
