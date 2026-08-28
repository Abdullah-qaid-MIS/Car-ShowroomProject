// Theme Toggle Logic
function toggleTheme() {
    const root = document.documentElement;
    const isLightMode = root.classList.contains('light-mode');
    const themeIcon = document.querySelector('#theme-toggle-btn i');
    
    if (isLightMode) {
        root.classList.remove('light-mode');
        document.body.classList.remove('light-mode');
        localStorage.setItem('theme', 'dark');
        if (themeIcon) {
            themeIcon.className = 'fa-solid fa-moon';
        }
        document.dispatchEvent(new Event('themeChanged'));
    } else {
        root.classList.add('light-mode');
        document.body.classList.add('light-mode');
        localStorage.setItem('theme', 'light');
        if (themeIcon) {
            themeIcon.className = 'fa-solid fa-sun';
        }
        document.dispatchEvent(new Event('themeChanged'));
    }
}

function initTheme() {
    const savedTheme = localStorage.getItem('theme');
    const root = document.documentElement;
    const themeIcon = document.querySelector('#theme-toggle-btn i');
    
    if (savedTheme === 'light') {
        root.classList.add('light-mode');
        document.body.classList.add('light-mode');
        if (themeIcon) {
            themeIcon.className = 'fa-solid fa-sun';
        }
    } else if (savedTheme === 'dark') {
        root.classList.remove('light-mode');
        document.body.classList.remove('light-mode');
        if (themeIcon) {
            themeIcon.className = 'fa-solid fa-moon';
        }
    }
    // Update charts on load
    document.dispatchEvent(new Event('themeChanged'));
}

// Call initTheme immediately to avoid flickering
initTheme();

// Also call on DOMContentLoaded to ensure icon is updated if DOM wasn't ready
document.addEventListener('DOMContentLoaded', () => {
    initTheme();
});
