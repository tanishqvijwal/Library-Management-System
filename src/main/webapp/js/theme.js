const themes = {
    light: {
        '--primary-color': '#4361ee',
        '--dark': '#2d3748',
        '--light': '#f7fafc',
        '--white': '#ffffff',
        '--gradient-bg': 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)'
    },
    dark: {
        '--primary-color': '#6c8cff',
        '--dark': '#f7fafc',
        '--light': '#1a202c',
        '--white': '#2d3748',
        '--gradient-bg': 'linear-gradient(135deg, #1a202c 0%, #2d3748 100%)'
    },
    blue: {
        '--primary-color': '#2196f3',
        '--dark': '#0d47a1',
        '--light': '#e3f2fd',
        '--white': '#ffffff',
        '--gradient-bg': 'linear-gradient(135deg, #42a5f5 0%, #1e88e5 100%)'
    },
    green: {
        '--primary-color': '#4caf50',
        '--dark': '#1b5e20',
        '--light': '#e8f5e9',
        '--white': '#ffffff',
        '--gradient-bg': 'linear-gradient(135deg, #66bb6a 0%, #43a047 100%)'
    }
};
function setTheme(themeName)
{
    const theme = themes[themeName];
    if (!theme) return;
    const root = document.documentElement;
    Object.keys(theme).forEach(key => {
        root.style.setProperty(key, theme[key]);
    });
    localStorage.setItem('theme', themeName);
}
function loadTheme()
{
    const savedTheme = localStorage.getItem('theme');
    if (savedTheme && themes[savedTheme])
    {
        setTheme(savedTheme);
    }
}
function addThemeSwitcher()
{
    const themeSwitcher = document.createElement('div');
    themeSwitcher.className = 'theme-switcher';
    themeSwitcher.innerHTML = `
        <button onclick="setTheme('light')" class="theme-btn">☀️ Light</button>
        <button onclick="setTheme('dark')" class="theme-btn">🌙 Dark</button>
        <button onclick="setTheme('blue')" class="theme-btn">🔵 Blue</button>
        <button onclick="setTheme('green')" class="theme-btn">🟢 Green</button>
    `;
    document.body.appendChild(themeSwitcher);
}
document.addEventListener('DOMContentLoaded', () => {
    loadTheme();
    addThemeSwitcher();
});