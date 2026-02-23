/* ============================================
   ADMIN LOGIN HANDLER
   Integrated with Auth System
   ============================================ */

/**
 * MAIN LOGIN HANDLER
 * Process login form submission
 */
function handleLogin(event) {
    event.preventDefault();
    
    // Get form elements
    const usernameInput = document.getElementById('username');
    const passwordInput = document.getElementById('password');
    const messageElement = document.getElementById('loginMessage');
    const submitButton = document.querySelector('button[type="submit"]');
    
    // Get input values
    const username = usernameInput.value.trim();
    const password = passwordInput.value;
    
    authDebug('Login attempt with username:', username);
    
    // Clear previous messages
    messageElement.className = 'message';
    messageElement.textContent = '';
    
    // Validate inputs
    if (!username || !password) {
        showError(messageElement, '❌ Please enter both username and password');
        usernameInput.focus();
        return false;
    }
    
    // Disable button to prevent multiple clicks
    submitButton.disabled = true;
    submitButton.textContent = 'Logging in...';
    
    // Simulate server delay (better UX)
    setTimeout(() => {
        // Validate credentials using new auth system
        if (AuthValidator.validateCredentials(username, password)) {
            authDebug('Credentials valid. Creating session...');
            
            // Create session
            const sessionCreated = AdminSession.setSession(username);
            
            if (sessionCreated) {
                showSuccess(messageElement, '✅ Login successful! Redirecting...');
                submitButton.textContent = 'Redirecting...';
                usernameInput.disabled = true;
                passwordInput.disabled = true;
                
                // Redirect after brief delay
                setTimeout(() => {
                    window.location.href = 'admin-dashboard.html';
                }, 1500);
            } else {
                showError(messageElement, '❌ Session creation failed. Please try again.');
                submitButton.disabled = false;
                submitButton.textContent = 'Login';
            }
        } else {
            authDebug('Credentials invalid');
            showError(messageElement, '❌ Invalid username or password');
            
            // Clear password field for security
            passwordInput.value = '';
            passwordInput.focus();
            
            // Re-enable button
            submitButton.disabled = false;
            submitButton.textContent = 'Login';
        }
    }, 800);
    
    return false;
}

/**
 * SHOW SUCCESS MESSAGE
 */
function showSuccess(element, message) {
    element.textContent = message;
    element.className = 'message success';
    element.style.display = 'block';
    authDebug('Showing success:', message);
}

/**
 * SHOW ERROR MESSAGE
 */
function showError(element, message) {
    element.textContent = message;
    element.className = 'message error';
    element.style.display = 'block';
    authDebug('Showing error:', message);
}

/**
 * PAGE INITIALIZATION
 */
document.addEventListener('DOMContentLoaded', function() {
    authDebug('Login page loaded');
    
    const loginForm = document.getElementById('adminLoginForm');
    const usernameInput = document.getElementById('username');
    const passwordInput = document.getElementById('password');
    
    // Auto-focus username field
    if (usernameInput) {
        usernameInput.focus();
    }
    
    // Allow Enter key to submit
    if (passwordInput) {
        passwordInput.addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                loginForm.dispatchEvent(new Event('submit'));
            }
        });
    }
    
    // Check if already logged in (redirect to dashboard)
    if (AdminSession.isLoggedIn()) {
        authDebug('User already logged in. Redirecting to dashboard...');
        window.location.href = 'admin-dashboard.html';
    }
});