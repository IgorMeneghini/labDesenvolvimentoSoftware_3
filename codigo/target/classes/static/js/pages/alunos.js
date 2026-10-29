import {
  alunoService
} from '../services/alunoService.js';
import {
  instituicaoService
} from '../services/instituicaoService.js';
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
let lista = [],
  instituicoes = [];
const schema = editing => [{
    name: 'nome',
    label: 'Nome completo',
    full: true,
    minlength: 3,
    placeholder: 'Ex.: Lucas Mendes da Silva'
  },
  {
    name: 'email',
    label: 'Email',
    type: 'email',
    full: true,
    placeholder: 'aluno@instituicao.edu.br'
  },
  {
    name: 'cpf',
    label: 'CPF',
    placeholder: '000.000.000-00',
    hint: '11 dígitos'
  },
  {
    name: 'rg',
    label: 'RG',
    placeholder: 'MG-00.000.000'
  },
  {
    name: 'endereco',
    label: 'Endereço residencial',
    full: true
  },
  {
    name: 'curso',
    label: 'Curso'
  },
  {
    name: 'instituicaoId',
    label: 'Instituição',
    options: instituicoes.map(i => ({
      value: i.id,
      label: i.nome
    }))
  },
  {
    name: 'login',
    label: 'Login de acesso',
    minlength: 3
  },
  {
    name: 'senha',
    label: editing ? 'Nova senha (opcional)' : 'Senha inicial',
    type: 'password',
    required: !editing,
    minlength: 6,
    hint: editing ? 'Deixe em branco para manter a senha. Mínimo: 6 caracteres.' : 'Mínimo: 6 caracteres.'
  }
];
export async function carregarAlunos() {
  [lista, instituicoes] = await Promise.all([alunoService.listar(), instituicaoService.listar()]);
  render();
}

function render() {
  const q = document.querySelector('#search-alunos').value.toLowerCase(),
    filter = document.querySelector('#filter-instituicao').value;
  const filtered = lista.filter(a => (!filter || String(a.instituicaoId) === filter) && [a.nome, a.cpf, a.curso, a.instituicaoNome].some(v => String(v || '').toLowerCase().includes(q)));
  document.querySelector('#alunos-count').textContent = lista.length;
  renderTable(document.querySelector('#alunos-lista'), filtered, [a => a.nome, a => a.cpf.replace(/(\d{3})(\d{3})(\d{3})(\d{2})/, '$1.$2.$3-$4'), a => a.curso, a => a.instituicaoNome], [
    ['Editar', editar],
    ['Excluir', excluir, true]
  ]);
  const select = document.querySelector('#filter-instituicao'),
    selected = select.value;
  select.replaceChildren(new Option('Todas as instituições', ''));
  for (const i of instituicoes) select.append(new Option(i.nome, i.id));
  select.value = selected;
}

function abrir() {
  openEditor({
    title: 'Cadastrar novo aluno',
    schema: schema(false),
    onSave: async data => {
      data.instituicaoId = Number(data.instituicaoId);
      await alunoService.criar(data);
      await carregarAlunos();
      toast('Aluno cadastrado com sucesso.');
    }
  })
}

function editar(a, row) {
  inlineEdit(row, {
    schema: schema(true),
    initial: a,
    columns: 4,
    onSave: async data => {
      data.instituicaoId = Number(data.instituicaoId);
      await alunoService.atualizar(a.id, data);
      await carregarAlunos();
      toast('Aluno atualizado com sucesso.');
    }
  })
}
async function excluir(a) {
  if (!await confirmDelete(`o aluno ${a.nome}`)) return;
  try {
    await alunoService.excluir(a.id);
    await carregarAlunos();
    toast('Aluno excluído.');
  } catch (e) {
    toast(e.message, 'error');
  }
}
document.querySelector('#novo-aluno').addEventListener('click', abrir);
document.querySelector('#search-alunos').addEventListener('input', render);
document.querySelector('#filter-instituicao').addEventListener('change', render);
window.addEventListener('app:rerender', render);
window.addEventListener('app:refresh', () => carregarAlunos().catch(e => toast(e.message, 'error')));