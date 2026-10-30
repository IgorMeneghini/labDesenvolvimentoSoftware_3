import { request } from '../api/http.js';
import { renderTable } from '../components/table.js';
import { toast } from '../components/toast.js';
let professores = [];
let professorAtual = null;
let alunosVinculados = [];
let paginaAlunos = 1;
const ALUNOS_POR_PAGINA = 8;
const dialog = document.querySelector('#professor-dialog');
export async function carregarProfessores() {
  professores = await request('/admin/professores');
  render();
}
function render() {
  const q = document.querySelector('#search-professores').value.trim().toLowerCase();
  const items = professores.filter(p => [p.nome, p.instituicao, p.login, p.departamento].some(x => String(x || '').toLowerCase().includes(q)));
  renderTable(document.querySelector('#professores-lista'), items,
    [p => p.nome, p => p.instituicao, p => p.departamento, p => p.login, p => p.saldo, p => p.alunos_contemplados],
    [['Detalhes', abrir]]);
}
function proximaRecarga() {
  const now = new Date();
  const year = now.getFullYear();
  const next = now.getMonth() < 6 ? new Date(year, 6, 1) : new Date(year + 1, 0, 1);
  const dias = Math.ceil((next - now) / 86400000);
  return `${dias} dias (recarga automática)`;
}
async function abrir(p, preservarPagina = false) {
  if (!preservarPagina || professorAtual?.id !== p.id) paginaAlunos = 1;
  professorAtual = p;
  document.querySelector('#professor-nome').textContent = p.nome;
  document.querySelector('#professor-saldo').textContent = `${p.saldo} moedas`;
  document.querySelector('#professor-recarga').textContent = proximaRecarga();
  document.querySelector('#professor-contemplados').textContent = p.alunos_contemplados;
  document.querySelector('#professor-alunos').replaceChildren();
  dialog.showModal();
  try {
    const [alunos, transferencias, disponiveis] = await Promise.all([request(`/admin/professores/${p.id}/alunos`), request(`/admin/professores/${p.id}/transferencias`), request(`/admin/professores/${p.id}/disponiveis`)]);
    const select = document.querySelector("#professor-vincular-aluno"); select.replaceChildren(new Option("Selecione um aluno...", ""));
    for (const a of disponiveis) select.add(new Option(`${a.nome} · ${a.instituicao}`, a.id));
    const mov = document.querySelector('#professor-transferencias'); mov.replaceChildren();
    for (const t of transferencias) { const tr = mov.insertRow(); for (const value of [t.aluno, t.quantidade, t.motivo, new Date(t.criado_em).toLocaleString('pt-BR')]) tr.insertCell().textContent = value; }
    if (!transferencias.length) { const tr = mov.insertRow(); const td = tr.insertCell(); td.colSpan = 4; td.textContent = 'Nenhuma transferência registrada.'; }
    alunosVinculados = alunos;
    renderizarAlunosVinculados();
  } catch (e) { toast(e.message, 'error'); }
}
function renderizarAlunosVinculados() {
  const tbody = document.querySelector('#professor-alunos');
  tbody.replaceChildren();
  const total = alunosVinculados.length;
  const totalPaginas = Math.max(1, Math.ceil(total / ALUNOS_POR_PAGINA));
  paginaAlunos = Math.min(Math.max(1, paginaAlunos), totalPaginas);
  const inicio = (paginaAlunos - 1) * ALUNOS_POR_PAGINA;
  const alunos = alunosVinculados.slice(inicio, inicio + ALUNOS_POR_PAGINA);
  document.querySelector('#professor-alunos-resumo').textContent = total
    ? `Exibindo ${inicio + 1}–${inicio + alunos.length} de ${total} alunos`
    : 'Nenhum aluno vinculado';
  document.querySelector('#professor-alunos-pagina').textContent = `Página ${paginaAlunos} de ${totalPaginas}`;
  document.querySelector('#professor-alunos-anterior').disabled = paginaAlunos <= 1;
  document.querySelector('#professor-alunos-proximo').disabled = paginaAlunos >= totalPaginas;
  document.querySelector('#professor-alunos-paginacao').hidden = total <= ALUNOS_POR_PAGINA;
  if (!alunos.length) {
    const tr = tbody.insertRow(); const td = tr.insertCell(); td.colSpan = 6;
    td.textContent = 'Nenhum aluno vinculado a este professor.';
  }
  for (const a of alunos) {
    const tr = tbody.insertRow();
    tr.insertCell().textContent = a.nome;
    tr.insertCell().textContent = a.curso;
    const turmaCell = tr.insertCell();
    const turmaField = document.createElement('input'); turmaField.value = a.turma || ''; turmaField.maxLength = 100; turmaField.placeholder = 'Sem turma';
    const turmaSave = document.createElement('button'); turmaSave.type = 'button'; turmaSave.className = 'secondary'; turmaSave.textContent = 'Salvar turma';
    turmaSave.addEventListener('click', async () => { try { await request(`/admin/professores/${professorAtual.id}/alunos/${a.id}/turma`, { method: 'PUT', body: JSON.stringify({ turma: turmaField.value }) }); toast('Turma salva.'); } catch (e) { toast(e.message, 'error'); } });
    turmaCell.append(turmaField, turmaSave);
    tr.insertCell().textContent = a.saldo;
    const td = tr.insertCell();
    const field = document.createElement('textarea');
    field.value = a.observacao || '';
    field.maxLength = 1000;
    field.rows = 2;
    field.setAttribute('aria-label', `Observação sobre ${a.nome}`);
    const save = document.createElement('button');
    save.className = 'secondary'; save.type = 'button'; save.textContent = 'Salvar observação';
    save.addEventListener('click', async () => {
      save.disabled = true;
      try {
        await request(`/admin/professores/${professorAtual.id}/alunos/${a.id}/observacao`, { method: 'PUT', body: JSON.stringify({ observacao: field.value }) });
        toast('Observação salva.');
      } catch (e) { toast(e.message, 'error'); }
      finally { save.disabled = false; }
    });
    td.append(field, save);
    const actions = tr.insertCell(); const remove = document.createElement('button'); remove.type = 'button'; remove.className = 'secondary'; remove.textContent = 'Desvincular';
    remove.addEventListener('click', async () => { if (!confirm(`Desvincular ${a.nome} deste professor?`)) return; try { await request(`/admin/professores/${professorAtual.id}/alunos/${a.id}`, { method: 'DELETE' }); toast('Vínculo removido.'); await abrir(professorAtual, true); } catch (e) { toast(e.message, 'error'); } });
    actions.append(remove);
  }
}
document.querySelector('#professor-alunos-anterior').addEventListener('click', () => {
  if (paginaAlunos > 1) { paginaAlunos--; renderizarAlunosVinculados(); }
});
document.querySelector('#professor-alunos-proximo').addEventListener('click', () => {
  if (paginaAlunos * ALUNOS_POR_PAGINA < alunosVinculados.length) { paginaAlunos++; renderizarAlunosVinculados(); }
});
document.querySelector('#search-professores').addEventListener('input', render);
document.querySelector('#professor-fechar').addEventListener('click', () => dialog.close());

const novoDialog = document.querySelector('#novo-professor-dialog');
document.querySelector('#novo-professor').addEventListener('click', async () => {
  try {
    const institutions = await request('/instituicoes');
    const select = novoDialog.querySelector('[name="instituicaoId"]'); select.replaceChildren(new Option('Selecione...', ''));
    for (const i of institutions) select.add(new Option(i.nome, i.id));
    novoDialog.querySelector('form').reset(); novoDialog.showModal();
  } catch (e) { toast(e.message, 'error'); }
});
for (const id of ['novo-professor-fechar', 'novo-professor-cancelar']) document.getElementById(id).addEventListener('click', () => novoDialog.close());
document.getElementById('novo-professor-form').addEventListener('submit', async e => {
  e.preventDefault(); const form = e.currentTarget;
  const data = Object.fromEntries(new FormData(form)); data.cpf = data.cpf.replace(/\D/g, ''); data.instituicaoId = Number(data.instituicaoId);
  try { await request('/admin/professores', { method: 'POST', body: JSON.stringify(data) }); novoDialog.close(); toast('Professor cadastrado!'); await carregarProfessores(); }
  catch (error) { toast(error.message, 'error'); }
});

document.querySelector('#professor-vincular').addEventListener('click', async () => {
  if (!professorAtual) return;
  const alunoId = Number(document.querySelector('#professor-vincular-aluno').value);
  const turma = document.querySelector('#professor-vincular-turma').value;
  if (!alunoId) { toast('Selecione um aluno.', 'error'); return; }
  try { await request(`/admin/professores/${professorAtual.id}/alunos`, { method: 'POST', body: JSON.stringify({ alunoId, turma }) }); toast('Aluno vinculado!'); document.querySelector('#professor-vincular-turma').value = ''; await abrir(professorAtual, true); } catch (e) { toast(e.message, 'error'); }
});
