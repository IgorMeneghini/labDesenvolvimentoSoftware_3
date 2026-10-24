const dialog = document.querySelector('#confirm-dialog');
const text = document.querySelector('#confirm-text');
export function confirmDelete(name) {
  return new Promise(resolve => {
    text.textContent = `Deseja excluir ${name}? Esta ação não pode ser desfeita.`;
    const yes = document.querySelector('#confirm-yes'),
      no = document.querySelector('#confirm-no');
    const finish = value => {
      yes.removeEventListener('click', accept);
      no.removeEventListener('click', reject);
      dialog.removeEventListener('cancel', cancel);
      dialog.close();
      resolve(value);
    };
    const accept = () => finish(true),
      reject = () => finish(false),
      cancel = e => {
        e.preventDefault();
        finish(false)
      };
    yes.addEventListener('click', accept);
    no.addEventListener('click', reject);
    dialog.addEventListener('cancel', cancel);
    dialog.showModal();
  });
}