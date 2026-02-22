# 🎨 Enhanced Animations & Visual Effects Guide

This document describes all the new animations and visual enhancements added to your CPANHS website.

## 📁 New Files Added

### CSS
- **`css/animations.css`** - Comprehensive animations, transitions, and visual effects library

### JavaScript
- **`js/animations.js`** - Interactive animation controller with scroll effects and user interactions

## ✨ Animation Categories

### 1. **Page Load Animations**

#### Fade In
- **Element**: Full page content
- **Effect**: Smooth fade in on page load
- **Duration**: 0.8s

#### Slide Down
- **Element**: Header
- **Effect**: Header slides down from top
- **Duration**: 0.6s

#### Slide Up
- **Elements**: Sections, cards, links
- **Effect**: Content slides up with opacity
- **Duration**: 0.6-0.8s

### 2. **Navigation Animations**

#### Logo Float
- **Element**: School logo
- **Effect**: Continuous floating motion
- **Duration**: 3s infinite
- **Interaction**: Click to spin (rotates 360°)

#### Nav Links Slide
- **Elements**: Navigation menu items
- **Effect**: Each link slides up with staggered timing
- **Stagger**: 0.1s between each item
- **Duration**: 0.6s

#### Link Underline Hover
- **Elements**: Navigation links
- **Effect**: Animated underline appears on hover
- **Duration**: 0.3s
- **Bonus**: Slight upward movement and color change

### 3. **Card & Section Animations**

#### Highlight Cards
- **Effect**: Slide up on load
- **Stagger**: 0.1s between cards
- **Hover**: Lifts up 10px with enhanced shadow
- **Shimmer**: Light reflection effect on hover

#### Quick Links
- **Effect**: Zoom in on load
- **Stagger**: 0.1s between links
- **Hover**: Transforms with ripple effect
- **Duration**: 0.6s

#### Collage Items
- **Effect**: Zoom in on load
- **Hover**: Image zooms 1.1x
- **Duration**: 0.3-0.6s

### 4. **Interactive Effects**

#### Hover Effects
- **Cards**: Transform up 10px, enhanced shadow
- **Links**: Color change to gold, text shadow glow
- **Buttons**: Lift effect with shadow

#### Ripple Click Effect
- **Elements**: Cards and links
- **Effect**: Water ripple animation on click
- **Duration**: 0.6s

#### Parallax Scrolling
- **Element**: Hero section background
- **Effect**: Background moves slower than scroll (0.5x speed)

### 5. **Special Animations**

#### FAQ Button
- **Pulse**: Continuous pulse with yellow glow
- **Hover**: Pulsing accelerates and scale increases
- **Question Mark**: Continuous glow effect

#### Floating Logo
- **Effect**: Smooth floating motion up/down
- **Duration**: 3s infinite
- **Easing**: ease-in-out

#### Bounce on Logo Hover
- **Effect**: Logo bounces when hovered
- **Duration**: 0.6s

### 6. **Text Animations**

#### Glow Effect
- **Elements**: Section headings
- **Effect**: Text shadow increases/decreases
- **Duration**: 2s infinite

#### Heartbeat
- **Effect**: Subtle scale animation like heartbeat
- **Duration**: Variable

## 🎯 Animation Easing Functions

All animations use these easing functions for smooth effects:
- `ease` - Standard easing
- `ease-out` - Quick start, slow end (used for page loads)
- `ease-in-out` - Smooth throughout
- `cubic-bezier(0.34, 1.56, 0.64, 1)` - Bouncy spring effect for cards

## 📱 Responsive Animations

### Desktop (1024px+)
- Full animations with all effects
- Parallax scrolling enabled
- Mouse move gradient effects

### Tablet (768px - 1023px)
- Optimized stagger timings
- Simplified parallax
- Touch-friendly animations

### Mobile (Below 768px)
- Faster animations (0.5-0.6s)
- Removed parallax scrolling
- Touch-specific interactions
- Simplified effects for performance

## 🔄 Scroll Animations

Elements have built-in scroll detection that triggers animations when they enter the viewport:

### Intersection Observer
- **Threshold**: 10% visibility
- **Root Margin**: -100px bottom (start animation earlier)
- **Classes**: Automatically observes sections, cards, and items

### Scroll Animation Classes (Utility)
You can apply these classes to any element:
- `.scroll-fade` - Fade in animation
- `.scroll-slide-up` - Slide up animation
- `.scroll-slide-left` - Slide from left
- `.scroll-slide-right` - Slide from right
- `.scroll-zoom` - Zoom in animation

```html
<!-- Example usage -->
<section class="scroll-slide-up">Content</section>
```

## 🎬 Keyframe Animations Reference

### Basic Animations
- `fadeIn` - Opacity 0 to 1
- `slideUp` - Translate up 30px, fade in
- `slideDown` - Translate down 30px, fade in
- `slideLeft` - Translate left 50px, fade in
- `slideRight` - Translate right 50px, fade in
- `zoomIn` - Scale 0.95 to 1, fade in

### Special Animations
- `bounce` - Vertical bounce effect
- `pulse` - Expanding box shadow pulse
- `glow` - Text shadow glow effect
- `float` - Floating up/down motion
- `shimmer` - Moving light reflection
- `rotate` - 360° rotation
- `gradientShift` - Background gradient shift
- `heartbeat` - Subtle scale pulse

## 🎮 Interactive Features

### Click Ripple Effect
- Triggered on card/link click
- Creates water ripple from click point
- Scales outward over 0.6s
- Opacity fades to 0

### Smooth Scroll Behavior
- `html { scroll-behavior: smooth; }` enabled
- Smooth scrolling for anchor links
- Accessible and performance-optimized

### Page Visibility Changes
- Page fades in when tab becomes visible
- Helps with context switching

### Logo Click Interaction
- Click logo to spin it (360°)
- Returns to floating animation after
- Great for easter egg engagement

## ♿ Accessibility

### Prefers Reduced Motion Support
Automatically detects user preferences:
```css
@media (prefers-reduced-motion: reduce)
```

If user has reduced motion enabled:
- All animations are disabled
- Scroll behavior becomes instant
- Full functionality preserved

## 🚀 Performance Optimizations

### RequestAnimationFrame
- Scroll animations use rAF
- Smooth 60fps animations
- Prevents jank

### CSS vs JavaScript
- CSS animations for simple transitions
- JS for complex interactive effects
- Separates concerns for maintainability

### Loading Performance
- `animations.js` is loaded at end of body
- Non-blocking script loading
- Lightweight (~15KB)

## 📊 Animation Timing Reference

| Animation | Duration | Delay | Easing |
|-----------|----------|-------|--------|
| Header Slide | 0.6s | 0s | ease-out |
| Hero Fade | 1s | 0s | ease-out |
| Hero Heading | 0.8s | 0.2s | ease-out |
| Nav Links | 0.6s | 0.1-0.6s | ease-out |
| Card Hover | 0.4s | 0s | cubic-bezier |
| FAQ Button | 2s | 0s | infinite |
| Logo Float | 3s | 0s | infinite |
| Card Ripple | 0.6s | 0s | ease-out |

## 🎨 Color Variables Used

```css
--primary-color: #006400;    /* Dark green */
--secondary-color: #FFD700;  /* Yellow */
--text-light: #ffffff;
--text-dark: #333333;
--hover-color: #008000;      /* Lighter green */
```

## 🔧 How to Customize

### Change Animation Duration
Edit `css/animations.css`:
```css
.highlight-card {
    animation: slideUp 0.7s ease-out;  /* Change 0.7s to desired duration */
}
```

### Change Animation Colors
Edit `js/animations.js`:
```javascript
background: linear-gradient(90deg, 
    rgba(0, 100, 0, 0.1),      /* Change RGB values */
    rgba(255, 215, 0, 0.2),
    rgba(0, 100, 0, 0.1));
```

### Disable Specific Animations
Comment out in `css/animations.css`:
```css
/* .nav-links a::after {
    display: none;
} */
```

### Add New Animation
1. Define keyframes in `css/animations.css`
2. Apply to elements with `animation` property
3. Or use `js/animations.js` for interactive triggers

## 📚 Browser Support

All animations are supported in:
- Chrome/Edge 90+
- Firefox 88+
- Safari 14+
- Mobile Safari iOS 14+
- Android Chrome 90+

## 🐛 Troubleshooting

### Animations not showing
- Check if `css/animations.css` is linked in `<head>`
- Check if `js/animations.js` is loaded before closing `</body>`
- Verify browser console for errors

### Animations too slow/fast
- Adjust duration values in CSS
- Check user's `prefers-reduced-motion` setting
- Test on different devices

### Performance issues
- Reduce number of simultaneous animations
- Use `will-change` CSS property sparingly
- Profile in DevTools Performance tab

## 📝 Notes

- All animations are non-essential and will not block page interaction
- Animations degrade gracefully on older browsers
- Mobile animations are optimized for touch devices
- Respects user accessibility preferences

## 🎓 Learning Resources

To understand animations better:
- MDN: CSS Animations - https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_Animations
- MDN: Transitions - https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_Transitions
- CSS Tricks: Animations - https://css-tricks.com/almanac/properties/a/animation/

---

**Version**: 1.0  
**Last Updated**: February 2026  
**Created for**: CPANHS Website Enhancement
