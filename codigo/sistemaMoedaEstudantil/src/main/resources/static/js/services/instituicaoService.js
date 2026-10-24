import {
  request
} from '../api/http.js';
export const instituicaoService = {
  listar: () => request('/instituicoes')
};