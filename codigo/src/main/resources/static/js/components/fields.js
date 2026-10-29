export const digits = value => String(value ?? '').replace(/\D/g, '');
export function formatCPF(value) {
  const n = digits(value).slice(0, 11);
  return n.replace(/^(\d{3})(\d)/, '$1.$2').replace(/^(\d{3})\.(\d{3})(\d)/, '$1.$2.$3').replace(/\.(\d{3})(\d)/, '.$1-$2');
}
export function formatRG(value) {
  const raw = String(value ?? '').toUpperCase().replace(/[^0-9A-Z]/g, '').slice(0, 12);
  const match = raw.match(/^([A-Z]{2})(\d*)$/);
  if (!match) return raw;
  const n = match[2].slice(0, 9);
  return match[1] + (n ? '-' : '') + n.replace(/^(\d{2})(\d)/, '$1.$2').replace(/\.(\d{3})(\d)/, '.$1.$2');
}
export function normalizeData(data) {
  if ('cpf' in data) data.cpf = digits(data.cpf);
  if ('rg' in data) data.rg = String(data.rg).replace(/[.\-\s]/g, '');
  return data;
}
export function makeField(f, initial = {}) {
  const wrap = document.createElement('div');
  wrap.className = `field${f.full?' full':''}`;
  const label = document.createElement('label');
  label.htmlFor = `f-${f.name}`;
  label.textContent = f.label + (f.required === false ? '' : ' *');
  const line = document.createElement('div');
  line.className = 'input-wrap';
  let input;
  if (f.options) {
    input = document.createElement('select');
    input.append(new Option('Selecione...', ''));
    for (const o of f.options) input.append(new Option(o.label, o.value));
  } else {
    input = document.createElement('input');
    input.type = f.type || 'text';
  }
  input.name = f.name;
  input.id = `f-${f.name}`;
  input.required = f.required !== false;
  input.value = f.name === 'senha' ? '' : (initial[f.name] ?? '');
  if (f.name === 'login' || f.name === 'senha') input.autocomplete = f.name === 'senha' ? 'new-password' : 'off';
  if (f.placeholder) input.placeholder = f.placeholder;
  if (f.minlength) input.minLength = f.minlength;
  if (f.maxlength) input.maxLength = f.maxlength;
  if (f.name === 'cpf') {
    input.type = 'text';
    input.inputMode = 'numeric';
    input.setAttribute('autocomplete', 'off');
    input.maxLength = 14;
    input.value = formatCPF(input.value);
    input.addEventListener('input', () => {
      input.value = formatCPF(input.value);
      clearError(wrap);
    });
  }
  if (f.name === 'rg') {
    input.type = 'text';
    input.setAttribute('autocomplete', 'off');
    input.value = formatRG(input.value);
    input.addEventListener('input', () => {
      input.value = formatRG(input.value);
      clearError(wrap);
    });
  }
  if (f.name === 'senha') {
    const toggle = document.createElement('button');
    toggle.type = 'button';
    toggle.className = 'eye';
    toggle.innerHTML = '<svg viewBox="0 0 24 24" width="19" height="19" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12Z"/><circle cx="12" cy="12" r="3"/></svg>';
    toggle.setAttribute('aria-pressed', 'false');
    toggle.setAttribute('aria-label', 'Mostrar ou ocultar senha');
    toggle.addEventListener('click', () => {
      input.type = input.type === 'password' ? 'text' : 'password';
      toggle.setAttribute('aria-pressed', String(input.type === 'text'));
      toggle.setAttribute('aria-label', input.type === 'password' ? 'Mostrar senha' : 'Ocultar senha');
      toggle.classList.toggle('visible', input.type === 'text');
    });
    line.append(input, toggle);
  } else line.append(input);
  const hint = document.createElement('small');
  hint.className = 'field-hint';
  hint.textContent = f.hint || (f.minlength ? `Mínimo de ${f.minlength} caracteres` : '');
  const error = document.createElement('small');
  error.className = 'field-error';
  error.id = `error-${f.name}`;
  error.setAttribute('aria-live', 'polite');
  input.setAttribute('aria-describedby', `error-${f.name}`);
  input.addEventListener('input', () => clearError(wrap));
  input.addEventListener('change', () => clearError(wrap));
  wrap.append(label, line, hint, error);
  return wrap;
}

function clearError(wrap) {
  wrap.classList.remove('invalid');
  const error = wrap.querySelector('.field-error');
  if (error) error.textContent = '';
}
export function setFieldError(form, name, message) {
  const input = Array.from(form.elements).find(e => e.name === name);
  if (!input) return false;
  const wrap = input.closest('.field');
  wrap.classList.add('invalid');
  wrap.querySelector('.field-error').textContent = message;
  return true;
}
export function validateFields(form) {
  let valid = true;
  for (const input of form.querySelectorAll('input,select')) {
    const raw = input.value.trim();
    let message = '';
    if (input.required && !raw) message = 'Este campo é obrigatório';
    else if (input.name === 'cpf' && digits(raw).length !== 11) message = 'Informe os 11 dígitos do CPF';
    else if (input.name === 'senha' && raw && raw.length < 6) message = 'Use pelo menos 6 caracteres';
    else if (input.minLength > 0 && raw && raw.length < input.minLength) message = `Use pelo menos ${input.minLength} caracteres`;
    else if (input.type === 'email' && raw && !input.validity.valid) message = 'Informe um email válido';
    if (message) {
      setFieldError(form, input.name, message);
      valid = false;
    }
  }
  return valid;
}
export function applyApiErrors(form, error) {
  let first = null;
  for (const [name, message] of Object.entries(error.fields || {})) {
    if (setFieldError(form, name, message) && !first) first = name;
  }
  const match = String(error.message).match(/^(cpf|login|senha|email|nome|rg|endereco|curso|instituicaoId):\s*(.+)/i);
  if (match) {
    setFieldError(form, match[1], match[2]);
    first ||= match[1];
  }
  if (first) {
    const field = Array.from(form.elements).find(e => e.name === first);
    field?.focus();
    return true;
  }
  return false;
}