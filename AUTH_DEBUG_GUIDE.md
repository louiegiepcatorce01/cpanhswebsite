# 🔍 Authentication Debug Guide

## Quick Login Test

### Credentials
```
Username: admin
Password: admin123
```

### How to Enable Debug Mode
1. Open browser DevTools (F12)
2. Go to Console tab
3. All auth operations will show with **[AUTH DEBUG]** prefix in gold/yellow

### What to Look For

#### ✅ Successful Login Flow
```
[AUTH DEBUG] Login attempt with username: admin
[AUTH DEBUG] Credentials validation: { inputUsername: 'admin', expectedUsername: 'admin', match: true }
[AUTH DEBUG] Session created for user: admin
[AUTH DEBUG] Token generated: token_xxx_1708...
[AUTH DEBUG] Session valid for user: admin
```

#### ❌ Failed Login (Wrong Password)
```
[AUTH DEBUG] Login attempt with username: admin
[AUTH DEBUG] Credentials validation: { inputUsername: 'admin', expectedUsername: 'admin', match: false }
```

#### ⏰ Session Timeout Check
```
[AUTH DEBUG] Session valid for user: admin Elapsed: 3600 seconds
[AUTH DEBUG] Session expired. Elapsed: 7200001 Timeout: 7200000
[AUTH DEBUG] Session cleared
```

---

## Testing Checklist

### 1️⃣ Basic Login
- [ ] Navigate to http://localhost:8000/admin.html
- [ ] Enter: `admin` / `admin123`
- [ ] Should see: "✅ Login successful! Redirecting..."
- [ ] Should redirect to dashboard
- [ ] Console should show green [AUTH DEBUG] messages

### 2️⃣ Wrong Password
- [ ] Go back to admin.html
- [ ] Enter: `admin` / `wrongpassword`
- [ ] Should see: "❌ Invalid username or password"
- [ ] Password field should clear
- [ ] No redirect should happen

### 3️⃣ Session Persistence
- [ ] Log in successfully
- [ ] Refresh the page (F5)
- [ ] Should stay on dashboard (not redirect to login)
- [ ] Session info should still show

### 4️⃣ Session Timeout
- [ ] Log in successfully
- [ ] Wait 2 hours (or modify `SESSION_TIMEOUT` in auth.js for testing)
- [ ] Refresh page
- [ ] Should redirect to login
- [ ] Message: "Not authenticated. Redirecting to login..."

### 5️⃣ Logout
- [ ] While logged in, click Logout button
- [ ] Should redirect to admin.html
- [ ] Should not be able to go back to dashboard
- [ ] Console shows: "Logout initiated" + "Session cleared"

### 6️⃣ Already Logged In
- [ ] Log in successfully (you're on dashboard)
- [ ] Open new browser tab
- [ ] Go to http://localhost:8000/admin.html
- [ ] Should auto-redirect to dashboard
- [ ] Console shows: "User already logged in. Redirecting..."

---

## Debug Console Commands

### Check Current Session
```javascript
// In browser console, type:
AdminSession.getSession()
```
Output: Full session object with username, token, timestamps

### Check if Logged In
```javascript
AdminSession.isLoggedIn()
```
Output: `true` or `false`

### Get Current Username
```javascript
AdminSession.getUsername()
```
Output: `"admin"` or `null`

### Get Remaining Session Time
```javascript
AdminSession.getRemainingTime()
```
Output: Milliseconds remaining in session

### Clear Session Manually
```javascript
AdminSession.clearSession()
```
Output: Clears all session data (like logout)

### Get Storage Keys
```javascript
// See what's stored
Object.keys(localStorage).filter(k => k.includes('admin'))
```
Output: Array of admin-related localStorage keys

### Validate Credentials
```javascript
AuthValidator.validateCredentials('admin', 'admin123')
```
Output: `true` or `false`

---

## Common Issues & Solutions

### ❌ "Cannot read property 'isLoggedIn' of undefined"
**Problem:** auth.js not loaded
**Solution:** Make sure admin.html has this BEFORE admin.js:
```html
<script src="js/auth.js"></script>
<script src="js/admin.js"></script>
```

### ❌ Login button does nothing
**Problem:** Form not submitting or auth.js not loaded
**Solution:**
1. Check console for errors (F12)
2. Verify auth.js is in js/ folder
3. Clear browser cache (Ctrl+Shift+Delete)
4. Hard refresh (Ctrl+Shift+R)

### ❌ "authDebug is not defined"
**Problem:** auth.js not fully loaded
**Solution:** Wait for page to fully load before submitting form

### ❌ Logs in but immediately redirects back to login
**Problem:** Dashboard can't find CMS system
**Solution:** Check that cms.js is loaded in admin-dashboard.html

### ❌ Session not persisting after refresh
**Problem:** localStorage disabled or cleared
**Solution:**
1. Check browser privacy settings
2. Make sure cookies/storage are enabled
3. Check browser console for storage errors

---

## Testing with Modified Timeout

### For Faster Testing
Edit `js/auth.js`, line 6:
```javascript
// Change from 2 hours to 10 seconds for testing
SESSION_TIMEOUT: 10 * 1000,  // 10 seconds instead of 2 hours
```

Then:
1. Log in
2. Wait 10 seconds
3. Refresh - should redirect to login
4. **Don't forget to change back before deployment!**

---

## Network/Performance Testing

### Check Load Order
Open DevTools → Network tab:
1. admin.html loads first
2. auth.js loads second
3. admin.js loads third
4. All green (200 status)

### Check Script Errors
DevTools → Console:
- Should have NO red errors
- May have yellow warnings (but not from our code)
- [AUTH DEBUG] messages in gold

### Check Redirect Speed
- Click Login
- Should redirect within 1.5 seconds
- Shows progress: "Redirecting..."

---

## Mobile/Touch Testing

### Via DevTools Device Emulation
1. Open DevTools (F12)
2. Click Device Toolbar (Ctrl+Shift+M)
3. Choose device (iPhone, Android, iPad)
4. Test login
5. Test keyboard appearance
6. Check touch targets (44x44px minimum)

### What to Verify
- [ ] Username field auto-focuses
- [ ] Keyboard appears
- [ ] Form is readable
- [ ] Buttons are tappable (44x44px)
- [ ] Error messages are visible
- [ ] No horizontal scroll

---

## Security Testing

### ⚠️ IMPORTANT: Default Credentials
```
Username: admin
Password: admin123
```

**MUST CHANGE BEFORE DEPLOYMENT!**

### How to Change
Edit `js/auth.js`, line 18:
```javascript
const CREDENTIALS = {
    username: 'your-username',
    password: 'your-strong-password'
};
```

### Test New Credentials
1. Change username/password in auth.js
2. Refresh admin.html
3. Old credentials should NOT work
4. New credentials should work

### Test Session Token
Console:
```javascript
AdminSession.getSession().token
```
Should show a unique token like: `token_a1b2c3d4e5_1708...`

---

## Browser Compatibility

### Test These Browsers
- [ ] Chrome/Edge (latest) - should work perfectly
- [ ] Firefox (latest) - should work perfectly
- [ ] Safari (latest) - should work perfectly
- [ ] Mobile Chrome - should work perfectly
- [ ] Mobile Safari - should work perfectly

### Known Issues
- No IE11 support (old browser)
- Requires modern browser with localStorage

---

## Console Output Examples

### Successful Session
```
[AUTH DEBUG] Checking authentication...
[AUTH DEBUG] User authenticated: admin
[AUTH DEBUG] Dashboard page loaded
[AUTH DEBUG] Initializing dashboard components...
```

### Session Expired
```
[AUTH DEBUG] Checking dashboard authentication...
[AUTH DEBUG] User not authenticated. Redirecting to login...
```

### Token Validation
```
[AUTH DEBUG] Credentials validation: {
    inputUsername: "admin",
    expectedUsername: "admin",
    match: true
}
[AUTH DEBUG] Session created for user: admin
[AUTH DEBUG] Token generated: token_abc123_1708500000000
```

---

## Troubleshooting Steps

1. **Clear Everything**
   ```javascript
   localStorage.clear()
   location.reload()
   ```

2. **Check auth.js Loaded**
   ```javascript
   typeof AdminSession
   ```
   Should show: `"object"` or `"function"`

3. **Check Credentials**
   ```javascript
   CREDENTIALS
   ```
   Should show: `{ username: 'admin', password: 'admin123' }`

4. **Force Logout**
   ```javascript
   AdminSession.clearSession()
   location.href = 'admin.html'
   ```

5. **Full Reset**
   ```javascript
   localStorage.clear()
   sessionStorage.clear()
   location.reload()
   ```

---

## Testing Workflow

### Day 1: Basic Testing
- [ ] Test login with correct credentials
- [ ] Test login with wrong password
- [ ] Test session persistence (refresh)
- [ ] Test logout
- [ ] Check console for errors

### Day 2: Edge Cases
- [ ] Test already logged in (new tab)
- [ ] Test session timeout (modified timeout)
- [ ] Test mobile responsiveness
- [ ] Test different browsers

### Day 3: Security
- [ ] Verify old credentials don't work
- [ ] Test new credentials work
- [ ] Check token generation
- [ ] Verify logout clears data

### Ready to Deploy
- [ ] All tests pass
- [ ] Credentials changed
- [ ] No console errors
- [ ] Works on all browsers
- [ ] Works on mobile

---

## Still Having Issues?

### Check These Files
- `/admin.html` - Has `<script src="js/auth.js"></script>` BEFORE admin.js
- `/admin-dashboard.html` - Has `<script src="js/auth.js"></script>` BEFORE dashboard.js
- `/js/auth.js` - Exists and has CREDENTIALS object
- `/js/admin.js` - Uses AuthValidator class
- `/js/dashboard.js` - Uses AdminSession.isLoggedIn()

### Common File Paths
```
c:\Users\Kai\Documents\cpanhswebsite\
├── admin.html
├── admin-dashboard.html
├── js/
│   ├── auth.js          ← CRITICAL
│   ├── admin.js
│   ├── dashboard.js
│   └── cms.js
└── css/
    └── admin.css
```

### Last Resort
1. Delete browser cache completely
2. Close all browser tabs
3. Restart browser
4. Go to http://localhost:8000/admin.html
5. Try login again

---

**For more help, check the PROJECT_GUIDE.md file.**

🔐 Your login system is now rock-solid! ✨
