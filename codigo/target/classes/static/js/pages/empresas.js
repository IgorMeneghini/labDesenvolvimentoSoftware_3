import {
  empresaService
} from '../services/empresaService.js';
import {
  renderTable,
  inlineEdit
} from '../components/table.js';
import {
  openEditor
} from '../components/editor.js';
import {
  confirmDelete
} from '../components/confirm.js';
import {
  toast
} from '../components/toast.js';
let lista = [];
const schema = editing => [{
    name: 'nome',
    label: 'Nome da empresa',
    full: true,
    minlength: 3
  },
  {
    name: 'email',
    label: 'Email',
    type: 'email',
    full: true
  },
  {
    name: 'login',
    label: 'Login',
    minlength: 3
  },
  {
    name: 'senha',
    label: editing ? 'Nova senha (opcional)' : 'Senha inicial',
    type: 'password',
    required: !editing,
    minlength: 6,
    hint: editing ? 'Em branco mantém a senha. Mínimo: 6 caracteres.' : 'Mínimo: 6 caracteres.'
  }
];
export async function carregarEmpresas() {
  lista = await empresaService.listar();
  render();
}
function render() {
  const q = document.querySelector('#search-empresas').value.trim().toLowerCase();
  const filtered = lista.filter(e => [e.nome, e.email, e.login].some(v => String(v || '').toLowerCase().includes(q)));
  document.querySelector('#empresas-count').textContent = lista.length;
  renderTable(document.querySelector('#empresas-lista'), filtered, [e => e.nome, e => e.email, e => e.login], [
    ['Editar', editar],
    ['Excluir', excluir, true]
  ]);
}

function abrir() {
  openEditor({
    title: 'Cadastrar empresa parceira',
    schema: schema(false),
    onSave: async data => {
      await empresaService.criar(data);
      await carregarEmpresas();
      toast('Empresa cadastrada com sucesso.');
    }
  })
}

function editar(e, row) {
  inlineEdit(row, {
    schema: schema(true),
    initial: e,
    columns: 3,
    onSave: async data => {
      await empresaService.atualizar(e.id, data);
      await carregarEmpresas();
      toast('Empresa atualizada.');
    }
  })
}
async function excluir(e) {
  if (!await confirmDelete(`a empresa ${e.nome}`)) return;
  try {
    await empresaService.excluir(e.id);
    await carregarEmpresas();
    toast('Empresa excluída.');
  } catch (error) {
    toast(error.message, 'error');
  }
}
document.querySelector('#nova-empresa').addEventListener('click', abrir);
document.querySelector('#search-empresas').addEventListener('input', render);
window.addEventListener('app:rerender', render);