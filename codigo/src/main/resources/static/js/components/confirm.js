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
export function confirmAction(message, title='Confirmar ação', action='Confirmar') {
 return new Promise(resolve=>{
  const dialog=document.querySelector('#action-confirm-dialog');
  dialog.querySelector('#action-confirm-title').textContent=title;
  dialog.querySelector('#action-confirm-text').textContent=message;
  const yes=dialog.querySelector('#action-confirm-yes'),no=dialog.querySelector('#action-confirm-no');
  yes.textContent=action;
  const finish=value=>{dialog.removeEventListener('cancel',cancel);yes.removeEventListener('click',accept);no.removeEventListener('click',reject);dialog.close();resolve(value);};
  const accept=()=>finish(true),reject=()=>finish(false),cancel=e=>{e.preventDefault();finish(false);};
  yes.addEventListener('click',accept);no.addEventListener('click',reject);dialog.addEventListener('cancel',cancel);dialog.showModal();
 });
}
