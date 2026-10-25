CREATE TABLE IF NOT EXISTS professor (
    id_usuario BIGINT NOT NULL PRIMARY KEY,
    id_instituicao BIGINT NOT NULL,
    nome VARCHAR(255) NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    departamento VARCHAR(255) NOT NULL,
    CONSTRAINT fk_professor_usuario FOREIGN KEY (id_usuario) REFERENCES usuario(id),
    CONSTRAINT fk_professor_instituicao FOREIGN KEY (id_instituicao) REFERENCES instituicao_ensino(id)
);

INSERT INTO instituicao_ensino (nome) SELECT 'PUC Minas' WHERE NOT EXISTS (SELECT 1 FROM instituicao_ensino WHERE nome = 'PUC Minas');

INSERT INTO instituicao_ensino (nome) SELECT 'Universidade Federal de Minas Gerais (UFMG)' WHERE NOT EXISTS (SELECT 1 FROM instituicao_ensino WHERE nome = 'Universidade Federal de Minas Gerais (UFMG)');

INSERT INTO instituicao_ensino (nome) SELECT 'CEFET-MG' WHERE NOT EXISTS (SELECT 1 FROM instituicao_ensino WHERE nome = 'CEFET-MG');

INSERT INTO instituicao_ensino (nome) SELECT 'Universidade Federal de Ouro Preto (UFOP)' WHERE NOT EXISTS (SELECT 1 FROM instituicao_ensino WHERE nome = 'Universidade Federal de Ouro Preto (UFOP)');

INSERT INTO instituicao_ensino (nome) SELECT 'Universidade Federal de Lavras (UFLA)' WHERE NOT EXISTS (SELECT 1 FROM instituicao_ensino WHERE nome = 'Universidade Federal de Lavras (UFLA)');

INSERT INTO instituicao_ensino (nome) SELECT 'Universidade Federal de Juiz de Fora (UFJF)' WHERE NOT EXISTS (SELECT 1 FROM instituicao_ensino WHERE nome = 'Universidade Federal de Juiz de Fora (UFJF)');

INSERT INTO usuario (login, senha_hash) SELECT 'prof.ana.silva', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'prof.ana.silva');

INSERT INTO usuario (login, senha_hash) SELECT 'prof.carlos.lima', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'prof.carlos.lima');

INSERT INTO usuario (login, senha_hash) SELECT 'prof.mariana.costa', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'prof.mariana.costa');

INSERT INTO usuario (login, senha_hash) SELECT 'aluno.julia.martins', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.julia.martins');

INSERT INTO usuario (login, senha_hash) SELECT 'aluno.pedro.almeida', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.pedro.almeida');

INSERT INTO usuario (login, senha_hash) SELECT 'aluno.larissa.souza', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.larissa.souza');

INSERT INTO usuario (login, senha_hash) SELECT 'aluno.rafael.costa', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.rafael.costa');

INSERT INTO usuario (login, senha_hash) SELECT 'aluno.camila.rocha', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.camila.rocha');

INSERT INTO usuario (login, senha_hash) SELECT 'aluno.bruno.ferreira', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.bruno.ferreira');

INSERT INTO usuario (login, senha_hash) SELECT 'aluno.beatriz.lima', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.beatriz.lima');

INSERT INTO usuario (login, senha_hash) SELECT 'aluno.gabriel.oliveira', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.gabriel.oliveira');

INSERT INTO usuario (login, senha_hash) SELECT 'empresa.cafe.campus', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'empresa.cafe.campus');

INSERT INTO usuario (login, senha_hash) SELECT 'empresa.livraria.saber', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'empresa.livraria.saber');

INSERT INTO usuario (login, senha_hash) SELECT 'empresa.papelaria.criativa', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'empresa.papelaria.criativa');

INSERT INTO usuario (login, senha_hash) SELECT 'empresa.bistro.universitario', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'empresa.bistro.universitario');

INSERT INTO professor (id_usuario, id_instituicao, nome, cpf, departamento)
SELECT u.id, i.id, 'Ana Silva', '52998224725', 'Engenharia de Software'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'PUC Minas'
WHERE u.login = 'prof.ana.silva'
  AND NOT EXISTS (SELECT 1 FROM professor p WHERE p.id_usuario = u.id OR p.cpf = '52998224725');

INSERT INTO professor (id_usuario, id_instituicao, nome, cpf, departamento)
SELECT u.id, i.id, 'Carlos Lima', '11144477735', 'Ciência da Computação'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'Universidade Federal de Minas Gerais (UFMG)'
WHERE u.login = 'prof.carlos.lima'
  AND NOT EXISTS (SELECT 1 FROM professor p WHERE p.id_usuario = u.id OR p.cpf = '11144477735');

INSERT INTO professor (id_usuario, id_instituicao, nome, cpf, departamento)
SELECT u.id, i.id, 'Mariana Costa', '12345678909', 'Informática'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'CEFET-MG'
WHERE u.login = 'prof.mariana.costa'
  AND NOT EXISTS (SELECT 1 FROM professor p WHERE p.id_usuario = u.id OR p.cpf = '12345678909');

INSERT INTO aluno (id_usuario, id_instituicao, nome, email, cpf, rg, endereco, curso)
SELECT u.id, i.id, 'Julia Martins', 'julia.martins@example.com', '57746370691', 'MG12345678', 'Rua das Acacias, 120 - Belo Horizonte/MG', 'Engenharia de Software'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'PUC Minas'
WHERE u.login = 'aluno.julia.martins'
  AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario = u.id OR a.cpf = '57746370691');

INSERT INTO aluno (id_usuario, id_instituicao, nome, email, cpf, rg, endereco, curso)
SELECT u.id, i.id, 'Pedro Almeida', 'pedro.almeida@example.com', '43304452982', 'MG23456789', 'Avenida Central, 450 - Belo Horizonte/MG', 'Ciencia da Computacao'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'Universidade Federal de Minas Gerais (UFMG)'
WHERE u.login = 'aluno.pedro.almeida'
  AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario = u.id OR a.cpf = '43304452982');

INSERT INTO aluno (id_usuario, id_instituicao, nome, email, cpf, rg, endereco, curso)
SELECT u.id, i.id, 'Larissa Souza', 'larissa.souza@example.com', '40394029011', 'MG34567890', 'Rua Horizonte, 85 - Belo Horizonte/MG', 'Engenharia de Computacao'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'CEFET-MG'
WHERE u.login = 'aluno.larissa.souza'
  AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario = u.id OR a.cpf = '40394029011');

INSERT INTO aluno (id_usuario, id_instituicao, nome, email, cpf, rg, endereco, curso)
SELECT u.id, i.id, 'Rafael Costa', 'rafael.costa@example.com', '77943454642', 'MG45678901', 'Rua das Flores, 210 - Ouro Preto/MG', 'Sistemas de Informacao'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'Universidade Federal de Ouro Preto (UFOP)'
WHERE u.login = 'aluno.rafael.costa'
  AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario = u.id OR a.cpf = '77943454642');

INSERT INTO aluno (id_usuario, id_instituicao, nome, email, cpf, rg, endereco, curso)
SELECT u.id, i.id, 'Camila Rocha', 'camila.rocha@example.com', '15768294996', 'MG56789012', 'Avenida Universitaria, 300 - Lavras/MG', 'Administracao'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'Universidade Federal de Lavras (UFLA)'
WHERE u.login = 'aluno.camila.rocha'
  AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario = u.id OR a.cpf = '15768294996');

INSERT INTO aluno (id_usuario, id_instituicao, nome, email, cpf, rg, endereco, curso)
SELECT u.id, i.id, 'Bruno Ferreira', 'bruno.ferreira@example.com', '04108537203', 'MG67890123', 'Rua Sao Pedro, 77 - Juiz de Fora/MG', 'Engenharia Eletrica'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'Universidade Federal de Juiz de Fora (UFJF)'
WHERE u.login = 'aluno.bruno.ferreira'
  AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario = u.id OR a.cpf = '04108537203');

INSERT INTO aluno (id_usuario, id_instituicao, nome, email, cpf, rg, endereco, curso)
SELECT u.id, i.id, 'Beatriz Lima', 'beatriz.lima@example.com', '44577127016', 'MG78901234', 'Rua dos Ipês, 510 - Contagem/MG', 'Direito'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'PUC Minas'
WHERE u.login = 'aluno.beatriz.lima'
  AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario = u.id OR a.cpf = '44577127016');

INSERT INTO aluno (id_usuario, id_instituicao, nome, email, cpf, rg, endereco, curso)
SELECT u.id, i.id, 'Gabriel Oliveira', 'gabriel.oliveira@example.com', '77071791708', 'MG89012345', 'Avenida Brasil, 1020 - Belo Horizonte/MG', 'Matematica'
FROM usuario u JOIN instituicao_ensino i ON i.nome = 'Universidade Federal de Minas Gerais (UFMG)'
WHERE u.login = 'aluno.gabriel.oliveira'
  AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario = u.id OR a.cpf = '77071791708');

INSERT INTO empresa_parceira (id_usuario, nome, email)
SELECT u.id, 'Cafe do Campus', 'contato.cafe@example.com'
FROM usuario u WHERE u.login = 'empresa.cafe.campus'
  AND NOT EXISTS (SELECT 1 FROM empresa_parceira e WHERE e.id_usuario = u.id);

INSERT INTO empresa_parceira (id_usuario, nome, email)
SELECT u.id, 'Livraria Saber', 'contato.livraria@example.com'
FROM usuario u WHERE u.login = 'empresa.livraria.saber'
  AND NOT EXISTS (SELECT 1 FROM empresa_parceira e WHERE e.id_usuario = u.id);

INSERT INTO empresa_parceira (id_usuario, nome, email)
SELECT u.id, 'Papelaria Criativa', 'contato.papelaria@example.com'
FROM usuario u WHERE u.login = 'empresa.papelaria.criativa'
  AND NOT EXISTS (SELECT 1 FROM empresa_parceira e WHERE e.id_usuario = u.id);

INSERT INTO empresa_parceira (id_usuario, nome, email)
SELECT u.id, 'Bistro Universitario', 'contato.bistro@example.com'
FROM usuario u WHERE u.login = 'empresa.bistro.universitario'
  AND NOT EXISTS (SELECT 1 FROM empresa_parceira e WHERE e.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 1000 FROM usuario u
WHERE u.login = 'prof.ana.silva'
  AND EXISTS (SELECT 1 FROM professor x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 1000 FROM usuario u
WHERE u.login = 'prof.carlos.lima'
  AND EXISTS (SELECT 1 FROM professor x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 1000 FROM usuario u
WHERE u.login = 'prof.mariana.costa'
  AND EXISTS (SELECT 1 FROM professor x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 0 FROM usuario u
WHERE u.login = 'aluno.julia.martins'
  AND EXISTS (SELECT 1 FROM aluno x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 0 FROM usuario u
WHERE u.login = 'aluno.pedro.almeida'
  AND EXISTS (SELECT 1 FROM aluno x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 0 FROM usuario u
WHERE u.login = 'aluno.larissa.souza'
  AND EXISTS (SELECT 1 FROM aluno x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 0 FROM usuario u
WHERE u.login = 'aluno.rafael.costa'
  AND EXISTS (SELECT 1 FROM aluno x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 0 FROM usuario u
WHERE u.login = 'aluno.camila.rocha'
  AND EXISTS (SELECT 1 FROM aluno x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 0 FROM usuario u
WHERE u.login = 'aluno.bruno.ferreira'
  AND EXISTS (SELECT 1 FROM aluno x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 0 FROM usuario u
WHERE u.login = 'aluno.beatriz.lima'
  AND EXISTS (SELECT 1 FROM aluno x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);

INSERT INTO conta_moedas (id_usuario, saldo)
SELECT u.id, 0 FROM usuario u
WHERE u.login = 'aluno.gabriel.oliveira'
  AND EXISTS (SELECT 1 FROM aluno x WHERE x.id_usuario = u.id)
  AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario = u.id);
