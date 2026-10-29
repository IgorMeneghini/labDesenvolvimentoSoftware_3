import {
  makeField,
  validateFields,
  normalizeData,
  applyApiErrors
} from './fields.js';
import {
  toast
} from './toast.js';
export function renderTable(tbody, items, columns, actions) {
  tbody.replaceChildren();
  if (!items.length) {
    const tr = document.createElement('tr'),
      td = document.createElement('td');
    td.colSpan = columns.length + 1;
    td.className = 'empty';
    td.textContent = 'Nenhum registro cadastrado ainda.';
    tr.append(td);
    tbody.append(tr);
    return;
  }
  for (const item of items) {
    const tr = document.createElement('tr');
    tr.dataset.id = item.id;
    for (const col of columns) {
      const td = document.createElement('td');
      td.textContent = String(col(item) ?? '—');
      tr.append(td);
    }
    const td = document.createElement('td'),
      group = document.createElement('div');
    group.className = 'actions';
    for (const [label, handler, danger] of actions) {
      const btn = document.createElement('button');
      btn.className = `action${danger?' danger':''}`;
      btn.textContent = label;
      btn.addEventListener('click', () => handler(item, tr));
      group.append(btn);
    }
    td.append(group);
    tr.append(td);
    tbody.append(tr);
  }
}
export function inlineEdit(row, {
  schema,
  initial,
  onSave,
  columns
}) {
  if (row.classList.contains('editing')) return;
  const originalRow = row.cloneNode(true);
  row.classList.add('editing');
  row.replaceChildren();
  const td = document.createElement('td');
  td.colSpan = columns + 1;
  const form = document.createElement('form');
  form.className = 'inline-form';
  form.noValidate = true;
  const fields = document.createElement('div');
  fields.className = 'fields inline-fields';
  for (const f of schema) fields.append(makeField(f, initial));
  const buttons = document.createElement('div');
  buttons.className = 'inline-actions';
  const cancel = document.createElement('button');
  cancel.type = 'button';
  cancel.className = 'secondary';
  cancel.textContent = 'Cancelar';
  const save = document.createElement('button');
  save.type = 'submit';
  save.className = 'primary';
  save.textContent = 'Salvar alterações';
  cancel.addEventListener('click', () => {
    row.replaceWith(originalRow);
    // Reconstroi os handlers da tabela, sem descartar a edição por erro de rede.
    window.dispatchEvent(new CustomEvent('app:rerender'));
  });
  buttons.append(cancel, save);
  form.append(fields, buttons);
  td.append(form);
  row.append(td);
  form.addEventListener('submit', async event => {
    event.preventDefault();
    if (!validateFields(form)) {
      toast('Confira os campos destacados.', 'error');
      return;
    }
    save.disabled = true;
    save.textContent = 'Salvando...';
    try {
      await onSave(normalizeData(Object.fromEntries(new FormData(form).entries())));
    } catch (error) {
      applyApiErrors(form, error);
      toast(error.message || 'Erro ao atualizar.', 'error');
      save.disabled = false;
      save.textContent = 'Salvar alterações';
    }
  });
}