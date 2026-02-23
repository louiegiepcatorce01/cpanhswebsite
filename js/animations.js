/* ============================================
   REFINED ANIMATIONS & INTERACTIONS
   Minimal, functional animations only
   ============================================ */

document.addEventListener('DOMContentLoaded', () => {
    // Smooth scroll to anchor links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function(e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });

    // Parallax effect for hero section (subtle)
    const hero = document.querySelector('.hero');
    if (hero) {
        window.addEventListener('scroll', () => {
            const scrollPosition = window.scrollY;
            hero.style.backgroundPosition = `center ${scrollPosition * 0.3}px`;
        });
    }

    // Page visibility change
    document.addEventListener('visibilitychange', () => {
        if (document.visibilityState === 'visible') {
            document.body.style.opacity = '1';
        }
    });

    console.log('✓ Animations initialized');
});

/**
 * Disable animations for users who prefer reduced motion
 */
if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
    document.documentElement.style.scrollBehavior = 'auto';
    const allElements = document.querySelectorAll('*');
    allElements.forEach(el => {
        el.style.animation = 'none !important';
        el.style.transition = 'none !important';
    });
}
