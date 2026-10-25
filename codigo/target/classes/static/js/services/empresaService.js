import {
  request
} from '../api/http.js';
const path = '/empresas';
export const empresaService = {
  listar: () => request(path),
  criar: data => request(path, {
    method: 'POST',
    body: JSON.stringify(data)
  }),
  atualizar: (id, data) => request(`${path}/${id}`, {
    method: 'PUT',
    body: JSON.stringify(data)
  }),
  excluir: id => request(`${path}/${id}`, {
    method: 'DELETE'
  }),
};