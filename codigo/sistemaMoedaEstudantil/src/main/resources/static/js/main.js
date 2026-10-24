import {
  carregarAlunos
} from './pages/alunos.js';
import {
  carregarEmpresas
} from './pages/empresas.js';
import {
  initTheme
} from './components/theme.js';
import {
  toast
} from './components/toast.js';
initTheme();

function activate(name) {
  for (const key of ['alunos', 'empresas']) {
    const active = key === name;
    document.querySelector(`#panel-${key}`).hidden = !active;
    document.querySelector(`#tab-${key}`).classList.toggle('active', active);
    document.querySelector(`#tab-${key}`).setAttribute('aria-selected', String(active));
  }
  document.querySelector('#active-module').textContent = name === 'alunos' ? 'Alunos' : 'Empresas parceiras';
}
document.querySelector('#tab-alunos').addEventListener('click', () => activate('alunos'));
document.querySelector('#tab-empresas').addEventListener('click', () => activate('empresas'));
Promise.allSettled([carregarAlunos(), carregarEmpresas()]).then(results => results.forEach(r => {
  if (r.status === 'rejected') toast(`Não foi possível carregar os dados: ${r.reason.message}`, 'error');
}));