#!/usr/bin/env bash

# CPANHS Website - Setup & Testing Script
# This script helps you get started with the website

echo "================================"
echo "CPANHS Website Setup Guide"
echo "================================"
echo ""

# Function to display menu
show_menu() {
    echo "What would you like to do?"
    echo ""
    echo "1. View website locally (Python required)"
    echo "2. Test admin login"
    echo "3. Check file structure"
    echo "4. View troubleshooting tips"
    echo "5. Exit"
    echo ""
}

# Function to start local server
start_server() {
    echo "Starting local server..."
    echo ""
    echo "Checking Python version..."
    
    if command -v python3 &> /dev/null; then
        echo "✓ Python 3 found"
        echo ""
        echo "Starting server on http://localhost:8000"
        echo "Press Ctrl+C to stop the server"
        echo ""
        python3 -m http.server 8000
    elif command -v python &> /dev/null; then
        echo "✓ Python found"
        echo ""
        echo "Starting server on http://localhost:8000"
        echo "Press Ctrl+C to stop the server"
        echo ""
        python -m http.server 8000
    else
        echo "✗ Python not found"
        echo ""
        echo "Please install Python from https://www.python.org/downloads/"
        echo ""
        echo "Or open index.html directly in your browser:"
        echo "  Double-click: index.html"
    fi
}

# Function to show admin test info
test_admin() {
    echo ""
    echo "================================"
    echo "Admin Login Test"
    echo "================================"
    echo ""
    echo "1. Open http://localhost:8000/admin.html"
    echo "   (or open admin.html in your browser)"
    echo ""
    echo "2. Use these credentials:"
    echo "   Username: admin"
    echo "   Password: admin123"
    echo ""
    echo "3. After login, you should see:"
    echo "   ✓ Admin Dashboard"
    echo "   ✓ Sidebar menu"
    echo "   ✓ Content editor"
    echo "   ✓ Image manager"
    echo "   ✓ Logout button"
    echo ""
    echo "⚠️  Remember: Change these credentials in production!"
    echo "   Edit: js/admin.js (DEMO_CREDENTIALS)"
    echo ""
}

# Function to show file structure
show_structure() {
    echo ""
    echo "================================"
    echo "Project File Structure"
    echo "================================"
    echo ""
    echo "cpanhswebsite/"
    echo "├── Public Pages:"
    echo "│   ├── index.html (Home)"
    echo "│   ├── about.html"
    echo "│   ├── academics.html"
    echo "│   ├── events.html"
    echo "│   ├── updates.html"
    echo "│   └── contact.html"
    echo ""
    echo "├── Admin Pages:"
    echo "│   ├── admin.html (Login)"
    echo "│   └── admin-dashboard.html (Dashboard)"
    echo ""
    echo "├── CSS Styles:"
    echo "│   ├── styles.css (Global)"
    echo "│   ├── animations.css (Animations)"
    echo "│   ├── home.css, admin.css, etc."
    echo ""
    echo "├── JavaScript:"
    echo "│   ├── auth.js (Authentication)"
    echo "│   ├── admin.js (Login handler)"
    echo "│   ├── dashboard.js (Dashboard)"
    echo "│   ├── cms.js (Content)"
    echo "│   └── animations.js (Animations)"
    echo ""
    echo "├── Images:"
    echo "│   ├── cpanhslogo.png"
    echo "│   ├── school-bg.jpg"
    echo "│   └── backgrounds/"
    echo ""
    echo "└── Documentation:"
    echo "    ├── PROJECT_GUIDE.md"
    echo "    ├── ANIMATIONS_GUIDE.md"
    echo "    ├── ENHANCEMENT_SUMMARY.md"
    echo "    └── README.md"
    echo ""
}

# Function to show troubleshooting
show_troubleshooting() {
    echo ""
    echo "================================"
    echo "Troubleshooting Guide"
    echo "================================"
    echo ""
    echo "PROBLEM: Website won't load"
    echo "SOLUTION:"
    echo "  • Make sure you're in the correct folder"
    echo "  • Check if all files are present"
    echo "  • Try clearing browser cache (Ctrl+Shift+Delete)"
    echo ""
    echo "PROBLEM: Admin login fails"
    echo "SOLUTION:"
    echo "  • Username: admin, Password: admin123"
    echo "  • Check if localStorage is enabled"
    echo "  • Try incognito/private mode"
    echo ""
    echo "PROBLEM: Images not showing"
    echo "SOLUTION:"
    echo "  • Check image file exists in /images/ folder"
    echo "  • Verify image paths in CSS/HTML"
    echo "  • Try using relative paths: ../images/file.jpg"
    echo ""
    echo "PROBLEM: Animations look jumpy"
    echo "SOLUTION:"
    echo "  • Check browser performance"
    echo "  • Try disabling other extensions"
    echo "  • Refresh the page"
    echo ""
    echo "PROBLEM: CMS content not saving"
    echo "SOLUTION:"
    echo "  • Make sure localStorage is enabled"
    echo "  • Check browser storage limits"
    echo "  • Backup content: see PROJECT_GUIDE.md"
    echo ""
    echo "For more help, see PROJECT_GUIDE.md"
    echo ""
}

# Main loop
while true; do
    show_menu
    read -p "Enter your choice [1-5]: " choice
    
    case $choice in
        1)
            start_server
            break
            ;;
        2)
            test_admin
            ;;
        3)
            show_structure
            ;;
        4)
            show_troubleshooting
            ;;
        5)
            echo "Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid option. Please try again."
            echo ""
            ;;
    esac
done
