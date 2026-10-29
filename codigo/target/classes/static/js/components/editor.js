import {
  makeField,
  validateFields,
  normalizeData,
  applyApiErrors
} from './fields.js';
import {
  toast
} from './toast.js';
const dialog = document.querySelector('#editor'),
  form = document.querySelector('#editor-form'),
  fields = document.querySelector('#form-fields');
document.querySelector('#fechar').addEventListener('click', () => dialog.close());
document.querySelector('#cancelar').addEventListener('click', () => dialog.close());
export function openEditor({
  title,
  schema,
  initial = {},
  onSave
}) {
  document.querySelector('#editor-title').textContent = title;
  fields.replaceChildren();
  form.reset();
  form.setAttribute('autocomplete', 'off');
  for (const f of schema) fields.append(makeField(f, initial));
  const save = form.querySelector('[type=submit]');
  save.disabled = false;
  save.textContent = 'Salvar registro';
  form.onsubmit = async event => {
    event.preventDefault();
    if (!validateFields(form)) {
      toast('Confira os campos destacados.', 'error');
      return;
    }
    const data = normalizeData(Object.fromEntries(new FormData(form).entries()));
    save.disabled = true;
    save.textContent = 'Salvando...';
    try {
      await onSave(data);
      dialog.close();
    } catch (error) {
      applyApiErrors(form, error);
      toast(error.message || 'Erro ao salvar.', 'error');
    } finally {
      save.disabled = false;
      save.textContent = 'Salvar registro';
    }
  };
  dialog.showModal();
}