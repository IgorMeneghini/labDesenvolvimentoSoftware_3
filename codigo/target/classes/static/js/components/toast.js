let timer;
const root = document.querySelector('#toast-root');
export function toast(message, type = 'success', duration = 4600) {
  const el = document.createElement('div');
  el.className = `toast ${type}`;
  el.setAttribute('role', type === 'error' ? 'alert' : 'status');
  const content = document.createElement('div');
  content.className = 'toast-content';
  const symbol = document.createElement('span');
  symbol.textContent = type === 'error' ? '⚠' : '✓';
  const text = document.createElement('span');
  text.textContent = String(message);
  const close = document.createElement('button');
  close.type = 'button';
  close.textContent = '×';
  close.setAttribute('aria-label', 'Fechar aviso');
  const bar = document.createElement('div');
  bar.className = 'toast-progress';
  bar.style.animationDuration = `${duration}ms`;
  content.append(symbol, text, close);
  el.append(content, bar);
  const activeDialog = Array.from(document.querySelectorAll('dialog[open]')).find(d => d.matches(':modal'));
  const host = type === 'success' ? root : (activeDialog || root);
  if (activeDialog && type !== 'success') {
    let overlay = activeDialog.querySelector('.dialog-toast-host');
    if (!overlay) { overlay = document.createElement('div'); overlay.className = 'dialog-toast-host'; activeDialog.append(overlay); }
    overlay.append(el);
  } else host.append(el);
  const remove = () => {
    el.classList.add('leaving');
    setTimeout(() => el.remove(), 200)
  };
  close.addEventListener('click', remove);
  setTimeout(remove, duration);
}