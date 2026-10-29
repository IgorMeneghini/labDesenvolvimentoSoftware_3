const BASE = '/api';
export class ApiError extends Error {
  constructor(message, fields = {}, status = 0) {
    super(message);
    this.name = 'ApiError';
    this.fields = fields;
    this.status = status;
  }
}
export async function request(path, options = {}) {
  let response;
  try {
    response = await fetch(`${BASE}${path}`, {
      ...options,
      headers: {
        'Content-Type': 'application/json',
        ...options.headers
      }
    });
  } catch {
    throw new ApiError('Não foi possível conectar ao servidor. Confira se o Spring Boot está iniciado.');
  }
  if (response.status === 204) return null;
  const data = await response.json().catch(() => null);
  if (!response.ok) {
    const errors = data?.erro;
    throw new ApiError(Array.isArray(errors) ? errors.join('; ') : errors || data?.detail || data?.message || `Erro HTTP ${response.status}`, data?.campos || {}, response.status);
  }
  return data;
}