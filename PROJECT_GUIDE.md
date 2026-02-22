# 🏫 CPANHS Website - Complete Guide

## Project Overview

This is a modern, responsive website for **Col. Patrocino Artuz National High School (CPANHS)** with an integrated admin dashboard for content management.

### Key Features
✅ **Responsive Design** - Works on desktop, tablet, and mobile  
✅ **Modern Animations** - Subtle, non-distracting animations  
✅ **Admin Dashboard** - Secure content management system  
✅ **Image Gallery** - Upload and manage school photos  
✅ **Rich Text Editor** - TinyMCE for content editing  
✅ **Local Storage** - Persistent data management  
✅ **Accessibility** - WCAG compliant, respects motion preferences  

---

## 🗂️ Project Structure

```
cpanhswebsite/
├── index.html                 # Home page
├── about.html                 # About page
├── academics.html             # Academics page
├── events.html                # Events page
├── updates.html               # Updates/News page
├── contact.html               # Contact page
├── admin.html                 # Admin login page
├── admin-dashboard.html       # Admin dashboard
├── animation-showcase.html    # Animation demo (optional)
│
├── css/
│   ├── styles.css            # Global styles
│   ├── home.css              # Homepage specific
│   ├── admin.css             # Admin panel styles
│   ├── dashboard.css         # Dashboard styles
│   ├── animations.css        # Subtle animations
│   ├── events.css            # Events page
│   ├── updates.css           # Updates page
│   ├── faq.css               # FAQ styles
│   └── styles_pages.css      # Additional page styles
│
├── js/
│   ├── main.js               # Main functionality
│   ├── admin.js              # Admin login handler
│   ├── auth.js               # Authentication system
│   ├── dashboard.js          # Dashboard functionality
│   ├── cms.js                # Content management system
│   ├── content-display.js    # Content display logic
│   ├── image-manager.js      # Image upload/management
│   ├── animations.js         # Animation controller
│   └── tinymce/              # Rich text editor
│
├── images/
│   ├── cpanhslogo.png        # School logo
│   ├── school-bg.jpg         # Hero background
│   └── backgrounds/          # Background images
│
├── package.json              # Dependencies
└── README.md                 # This file
```

---

## 🔐 Admin System

### Login Credentials
```
Username: admin
Password: admin123
```

⚠️ **IMPORTANT**: Change these credentials in production!

### How to Change Admin Credentials

Edit `js/admin.js`:
```javascript
const DEMO_CREDENTIALS = {
    username: 'your-username',
    password: 'your-new-password'
};
```

### Authentication Flow

1. **Login Page** (`admin.html`)
   - User enters credentials
   - Validates against DEMO_CREDENTIALS
   - Creates secure session token

2. **Session Management** (`js/auth.js`)
   - Session timeout: 2 hours
   - Token-based authentication
   - Automatic token refresh every 30 minutes
   - Session data stored in localStorage

3. **Dashboard** (`admin-dashboard.html`)
   - Protected page - redirects to login if not authenticated
   - Displays current user
   - Logout button for ending session

### Security Features
- Session timeout after 2 hours of inactivity
- Token generation for each session
- Automatic redirect to login for unauthorized access
- Respects prefers-reduced-motion for accessibility

---

## 📄 Pages & Features

### Public Pages

#### 1. **Home (index.html)**
- Hero section with background image
- School highlights
- Quick links to main sections
- Image collage

**Styling**: `css/home.css`, `css/styles.css`

#### 2. **About (about.html)**
- School history
- Mission statement
- Vision
- Core values

#### 3. **Academics (academics.html)**
- Academic programs
- Course information
- Requirements

#### 4. **Events (events.html)**
- School events calendar
- Event details
- Event management via admin

**Styling**: `css/events.css`

#### 5. **Updates (updates.html)**
- Latest school news
- Announcements
- Facebook feed integration

**Styling**: `css/updates.css`

#### 6. **Contact (contact.html)**
- Contact form
- School information
- Location map (optional)

### Admin Pages

#### 1. **Admin Login (admin.html)**
- Secure login form
- Session management
- Error/success messages

**Styling**: `css/admin.css`

#### 2. **Admin Dashboard (admin-dashboard.html)**
- Content management
- Image gallery management
- Rich text editor (TinyMCE)
- Menu editor
- Event management

**Styling**: `css/dashboard.css`

---

## 🎨 Styling & Animations

### Color Scheme
```css
--primary-color: #006400;    /* Dark green */
--secondary-color: #FFD700;  /* Yellow */
--text-light: #ffffff;
--text-dark: #333333;
--hover-color: #008000;
```

### Animations
All animations are **subtle and non-distracting**:
- **slideUp**: 0.4-0.5s - Elements slide up on load
- **slideDown**: 0.4s - Header slides down
- **fadeIn**: 0.5-0.6s - Elements fade in
- **Hover effects**: 0.25-0.3s smooth transitions
- **Scroll behavior**: Smooth scrolling enabled

### Typography
```
Font Family: System fonts (-apple-system, Segoe UI, Roboto, etc.)
Base Font Size: 16px
Line Height: 1.6
Font Weights: 500 (medium), 600 (semibold), 700 (bold)
```

### Responsive Breakpoints
```css
Desktop:   1200px+
Tablet:    768px - 1199px
Mobile:    < 768px
Small:     < 480px
```

---

## 🚀 Getting Started

### 1. **Basic Setup**
```bash
# No installation required - pure HTML/CSS/JS
# Just open index.html in a browser
```

### 2. **View the Website**
```bash
# Option A: Open in browser
# Double-click index.html

# Option B: Use a local server (recommended)
# Python 3:
python -m http.server 8000

# Then visit: http://localhost:8000
```

### 3. **Access Admin Dashboard**
1. Go to `http://localhost:8000/admin.html`
2. Login with provided credentials
3. Manage content, images, and pages

---

## 📝 Content Management

### Using the CMS

#### **Edit Pages**
1. Login to admin dashboard
2. Select page to edit
3. Use rich text editor to modify content
4. Click "Save"

#### **Manage Images**
1. Go to "Image Manager" section
2. Upload images or select from gallery
3. Images automatically saved to localStorage
4. Delete images from gallery management

#### **Edit Events**
1. Select "Events" tab
2. Add/edit event details
3. Include date, description, location
4. Publish to events page

#### **Edit Updates/News**
1. Select "Updates" tab
2. Write/edit announcements
3. Add images and formatting
4. Schedule or publish immediately

---

## 🔧 Development & Customization

### Customizing Colors
Edit `css/styles.css`:
```css
:root {
    --primary-color: #006400;
    --secondary-color: #FFD700;
    --text-dark: #333333;
    /* ... */
}
```

### Adding New Pages
1. Create new HTML file (e.g., `programs.html`)
2. Copy structure from existing page
3. Update navigation in all pages
4. Add styles to appropriate CSS file

### Modifying Animations
Edit `css/animations.css`:
```css
/* Change animation duration */
@keyframes slideUp {
    from {
        opacity: 0;
        transform: translateY(12px);  /* Adjust distance */
    }
}

/* Change header animation duration */
header {
    animation: slideDown 0.4s ease-out;  /* Change 0.4s */
}
```

### Using TinyMCE Editor
The admin dashboard includes TinyMCE for rich text editing:
- **Location**: `js/tinymce/`
- **Plugins**: Tables, images, links, formatting
- **Skins**: Default and dark mode available

---

## 📱 Mobile Optimization

### Responsive Features
- Flexible grid layouts
- Touch-friendly buttons and links
- Readable font sizes on all devices
- Optimized images with proper aspect ratios
- Mobile-first design approach

### Mobile Testing
1. Open DevTools (F12)
2. Toggle device toolbar
3. Test on iPhone, iPad, Android sizes

---

## ♿ Accessibility Features

### Implemented
✅ Semantic HTML structure  
✅ ARIA labels where needed  
✅ Keyboard navigation support  
✅ Focus states for all interactive elements  
✅ Color contrast ratios meet WCAG standards  
✅ Respects `prefers-reduced-motion` setting  

### Testing
- Use keyboard to navigate (Tab key)
- Use screen reader if available
- Check color contrast with tools like WCAG Color Contrast Checker

---

## 🐛 Troubleshooting

### Page won't load
- Check browser console for errors (F12)
- Ensure all CSS/JS files are in correct paths
- Try clearing cache (Ctrl+Shift+Delete)

### Admin login not working
- Verify credentials in `js/admin.js`
- Check if localStorage is enabled
- Clear browser storage and try again

### Images not displaying
- Verify image paths are correct
- Check image file exists in `/images/` folder
- Use relative paths: `../images/filename.jpg`

### Animations not smooth
- Check browser supports CSS animations
- Reduce animation count if performance is slow
- Disable animations in DevTools Performance tab

### CMS content not saving
- Verify localStorage is enabled
- Check browser storage limits
- Try using incognito/private mode

---

## 📦 Dependencies

### External Libraries
```json
{
  "firebase": "^12.5.0"  // Optional: for backend
}
```

### Included Libraries
- **TinyMCE 6+** - Rich text editor
- **Modern CSS** - No CSS framework needed
- **Vanilla JavaScript** - No jQuery required

---

## 🔄 Maintenance & Updates

### Regular Tasks
1. **Update Admin Password** - Every 3 months
2. **Backup Content** - Weekly (localStorage data)
3. **Test Links** - Monthly
4. **Update Images** - As needed
5. **Browser Compatibility** - Check quarterly

### Backup Data
```javascript
// Backup CMS content
const backup = localStorage.getItem('websiteContent');
console.log(backup); // Copy this to a file

// Restore from backup
localStorage.setItem('websiteContent', backupData);
```

---

## 🚢 Deployment

### Hosting Options
1. **GitHub Pages** - Free, easy
2. **Netlify** - Free tier available
3. **Vercel** - Free tier available
4. **Traditional Hosting** - FTP upload

### Before Deployment
- [ ] Change admin credentials
- [ ] Update contact information
- [ ] Test all links
- [ ] Optimize images
- [ ] Clear console errors
- [ ] Test on mobile
- [ ] Update favicon
- [ ] Add favicon (place `favicon.ico` in root)

### Deployment Example (GitHub Pages)
```bash
# 1. Create GitHub repository
# 2. Push files to main branch
# 3. Go to Settings > Pages
# 4. Select "main" branch as source
# 5. Website will be live at: username.github.io/cpanhswebsite
```

---

## 📞 Support & Resources

### Documentation
- MDN Web Docs: https://developer.mozilla.org
- CSS Tricks: https://css-tricks.com
- TinyMCE Docs: https://www.tiny.cloud/docs/

### Tools
- VS Code: https://code.visualstudio.com (Recommended editor)
- Lighthouse: Built into Chrome DevTools
- WAVE: https://wave.webaim.org (Accessibility)

### Learning
- HTML/CSS: https://www.w3schools.com
- JavaScript: https://javascript.info
- Responsive Design: https://web.dev

---

## 📋 Checklist for Going Live

- [ ] Change admin login credentials
- [ ] Update all school contact information
- [ ] Add school logo and images
- [ ] Write content for all pages
- [ ] Test admin dashboard functionality
- [ ] Test on mobile devices
- [ ] Fix any console errors
- [ ] Set up analytics (optional)
- [ ] Configure domain name
- [ ] Test email contact form
- [ ] Create backup of content
- [ ] Document admin procedures
- [ ] Train admin users

---

## 📄 License

This website is created for **Col. Patrocino Artuz National High School**. All content and design are proprietary.

---

## 🎓 Version History

### v1.1 (Current)
- ✨ Refined animations (subtle, non-distracting)
- 🔐 Improved authentication system with sessions
- 📝 Better typography and font sizing
- 🎨 Enhanced color scheme and gradients
- 📱 Better responsive design
- ♿ Improved accessibility
- 🐛 Bug fixes and optimizations

### v1.0 (Initial)
- Initial website creation
- Basic admin dashboard
- Content management system
- Image gallery

---

**Last Updated**: February 2026  
**Created By**: Development Team  
**For**: CPANHS Web Team

---

## 🙏 Notes for Administrators

### Daily Operations
- Check updates/news section daily
- Monitor contact form submissions
- Update event calendar as needed
- Add new announcements promptly

### Seasonal Tasks
- Update academic calendar
- Add new events
- Update staff directory
- Archive old news items

### Emergency Contact
For website issues, contact the IT department or original developers.

---

**Website is ready for production! 🚀**
