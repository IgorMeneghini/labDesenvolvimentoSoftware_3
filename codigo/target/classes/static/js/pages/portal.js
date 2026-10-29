import {request} from '../api/http.js';
import {toast} from '../components/toast.js';
let currentRole='';
const $=id=>document.getElementById(id);
function cell(row,value){const td=row.insertCell();td.textContent=String(value??'');return td;}
function empty(tbody,colspan,message){if(tbody.rows.length)return;const tr=tbody.insertRow();const td=tr.insertCell();td.colSpan=colspan;td.textContent=message;}
function formatDate(date){return date?new Date(date).toLocaleString('pt-BR'):'—';}
async function refresh(){
 const data=await request('/merito/painel');
 if(currentRole!=='EMPRESA') $('role-saldo').textContent=`${Number(data.saldo??0).toLocaleString('pt-BR')} moedas`;
 const tb=$('extrato-lista');tb.replaceChildren();
 for(const m of data.movimentacoes){const tr=tb.insertRow();cell(tr,formatDate(m.criado_em));cell(tr,m.tipo);cell(tr,(m.id_destino===window.__meritoUserId && m.tipo!=='RESGATE'?'+':'−')+m.quantidade);cell(tr,m.motivo);}
 empty(tb,4,currentRole==='EMPRESA'?'Extrato de moedas não se aplica a empresas.':'Nenhuma movimentação registrada.');
 if(currentRole==='ALUNO')await loadCatalogo();
 if(currentRole==='EMPRESA')await loadMinhasVantagens();
 if(currentRole!=='PROFESSOR')await loadResgates();
}
async function loadCatalogo(){
 const list=await request('/merito/vantagens'),host=$('catalogo');host.replaceChildren();
 for(const v of list){const card=document.createElement('article');card.className='vantagem-card';
  const img=document.createElement('img');img.src=v.foto_url;img.alt=v.titulo;img.loading='lazy';img.referrerPolicy='no-referrer';
  const title=document.createElement('h3');title.textContent=v.titulo;
  const desc=document.createElement('p');desc.textContent=v.descricao;
  const company=document.createElement('small');company.textContent=`${v.empresa} · ${v.custo} moedas`;
  const btn=document.createElement('button');btn.className='primary';btn.textContent='Resgatar';
  btn.onclick=async()=>{if(!confirm(`Resgatar ${v.titulo} por ${v.custo} moedas?`))return;btn.disabled=true;try{const result=await request(`/merito/resgates/${v.id}`,{method:'POST'});toast(`Cupom: ${result.codigo}`);await refresh();}catch(e){toast(e.message,'error');}finally{btn.disabled=false;}};
  card.append(img,title,desc,company,btn);host.append(card);
 }if(!list.length)host.textContent='Nenhuma vantagem disponível.';
}
async function loadMinhasVantagens(){
 const list=await request('/merito/minhas-vantagens'),host=$('minhas-vantagens');host.replaceChildren();
 for(const v of list){const line=document.createElement('p');line.textContent=`${v.titulo} — ${v.custo} moedas — ${v.ativa?'Ativa':'Inativa'} `;
  const btn=document.createElement('button');btn.className='secondary';btn.textContent=v.ativa?'Desativar':'Reativar';
  btn.onclick=async()=>{try{await request(`/merito/vantagens/${v.id}`,{method:'PUT',body:JSON.stringify({titulo:v.titulo,descricao:v.descricao,fotoUrl:v.foto_url,custo:v.custo,ativa:!v.ativa})});await refresh();}catch(e){toast(e.message,'error');}};
  line.append(btn);host.append(line);
 }if(!list.length)host.textContent='Você ainda não cadastrou vantagens.';
}
async function loadResgates(){
 const list=await request('/merito/resgates'),tb=$('resgates-lista');tb.replaceChildren();
 for(const r of list){const tr=tb.insertRow();cell(tr,r.titulo+(r.aluno?` · ${r.aluno}`:''));cell(tr,r.codigo);cell(tr,r.custo);cell(tr,r.utilizado_em?'Utilizado':'Pendente');}
 empty(tb,4,'Nenhum resgate registrado.');
}
export async function abrirPortal(user){
 currentRole=user.role;window.__meritoUserId=user.id;
 const roleLabels={PROFESSOR:'Professor',ALUNO:'Aluno',EMPRESA:'Empresa parceira'};
 $('role-title').textContent=`${roleLabels[currentRole]||currentRole} / ${user.login}`;
 $('role-overview').hidden=currentRole==='EMPRESA';
 $('role-subtitle').textContent=currentRole==='PROFESSOR'?'Reconheça seus alunos e acompanhe suas transferências.':currentRole==='ALUNO'?'Acompanhe suas moedas e descubra vantagens para resgatar.':'Gerencie as vantagens oferecidas e confira os cupons recebidos.';
 $('prof-actions').hidden=currentRole!=='PROFESSOR';
 $('partner-actions').hidden=currentRole!=='EMPRESA';
 $('catalog-section').hidden=currentRole!=='ALUNO';
 $('history-section').hidden=currentRole==='EMPRESA';
 $('resgates-section').hidden=currentRole==='PROFESSOR';
 $('role-view').classList.toggle('role-is-partner',currentRole==='EMPRESA');
 if(currentRole==='PROFESSOR'){
  const alunos=await request('/merito/alunos'),select=$('transfer-aluno');select.replaceChildren();
  for(const a of alunos)select.add(new Option(`${a.nome} · ${a.curso}`,a.id));
 }
 await refresh();
}
$('transfer-form').addEventListener('submit',async e=>{e.preventDefault();try{
 await request('/merito/transferencias',{method:'POST',body:JSON.stringify({alunoId:Number($('transfer-aluno').value),quantidade:Number($('transfer-quantidade').value),motivo:$('transfer-motivo').value})});
 $('transfer-form').reset();toast('Moedas enviadas!');await refresh();
 }catch(error){toast(error.message,'error');}});
$('vantagem-form').addEventListener('submit',async e=>{e.preventDefault();try{
 await request('/merito/vantagens',{method:'POST',body:JSON.stringify({titulo:$('vantagem-titulo').value,descricao:$('vantagem-descricao').value,fotoUrl:$('vantagem-foto').value,custo:Number($('vantagem-custo').value)})});
 $('vantagem-form').reset();toast('Vantagem cadastrada!');await refresh();
 }catch(error){toast(error.message,'error');}});
$('cupom-form').addEventListener('submit',async e=>{e.preventDefault();try{
 await request('/merito/cupons/utilizar',{method:'POST',body:JSON.stringify({codigo:$('cupom-codigo').value.trim()})});
 $('cupom-form').reset();toast('Cupom validado e utilizado!');await refresh();
 }catch(error){toast(error.message,'error');}});
