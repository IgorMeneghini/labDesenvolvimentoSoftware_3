const button = document.querySelector('#theme-toggle');
export function initTheme() {
  const saved = localStorage.getItem('moeda-theme');
  const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
  setTheme(saved || (prefersDark ? 'dark' : 'light'));
  button.addEventListener('click', () => setTheme(document.documentElement.dataset.theme === 'dark' ? 'light' : 'dark'));
}

function setTheme(theme) {
  document.documentElement.dataset.theme = theme;
  localStorage.setItem('moeda-theme', theme);
  button.textContent = theme === 'dark' ? '☀ Modo claro' : '☾ Modo escuro';
  button.setAttribute('aria-label', `Ativar ${theme==='dark'?'modo claro':'modo escuro'}`);
}