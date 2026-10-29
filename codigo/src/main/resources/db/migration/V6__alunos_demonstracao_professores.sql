-- Dados fictícios para demonstração. 10 novos alunos por professor.
-- Os vínculos são explícitos e não dependem do curso.
-- A migration V5 deve ter sido aplicada antes desta.
-- As contas usam a senha de demonstração Moeda@2026 (hash BCrypt).
-- Não altera cadastros já existentes.

-- Amanda Andrade | prof.ana.silva
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.01', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.01');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Amanda Andrade', 'aluno.demo.01@example.com', '87357427633', 'MG90000000', 'Endereço fictício 1 - MG', 'Engenharia de Software'
FROM usuario u JOIN usuario up ON up.login='prof.ana.silva' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.01' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.01' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-01-01' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.01' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.ana.silva' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Caio Barbosa | prof.ana.silva
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.02', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.02');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Caio Barbosa', 'aluno.demo.02@example.com', '14426382491', 'MG90000001', 'Endereço fictício 2 - MG', 'Ciência da Computação'
FROM usuario u JOIN usuario up ON up.login='prof.ana.silva' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.02' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.02' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-01-02' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.02' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.ana.silva' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Fernanda Cardoso | prof.ana.silva
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.03', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.03');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Fernanda Cardoso', 'aluno.demo.03@example.com', '59131543715', 'MG90000002', 'Endereço fictício 3 - MG', 'Sistemas de Informação'
FROM usuario u JOIN usuario up ON up.login='prof.ana.silva' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.03' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.03' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-01-03' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.03' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.ana.silva' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Lucas Dias | prof.ana.silva
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.04', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.04');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Lucas Dias', 'aluno.demo.04@example.com', '63388112444', 'MG90000003', 'Endereço fictício 4 - MG', 'Engenharia de Computação'
FROM usuario u JOIN usuario up ON up.login='prof.ana.silva' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.04' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.04' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-01-01' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.04' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.ana.silva' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Marina Esteves | prof.ana.silva
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.05', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.05');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Marina Esteves', 'aluno.demo.05@example.com', '13746228697', 'MG90000004', 'Endereço fictício 5 - MG', 'Análise e Desenvolvimento de Sistemas'
FROM usuario u JOIN usuario up ON up.login='prof.ana.silva' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.05' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.05' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-01-02' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.05' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.ana.silva' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Thiago Farias | prof.ana.silva
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.06', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.06');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Thiago Farias', 'aluno.demo.06@example.com', '97976607960', 'MG90000005', 'Endereço fictício 6 - MG', 'Engenharia de Software'
FROM usuario u JOIN usuario up ON up.login='prof.ana.silva' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.06' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.06' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-01-03' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.06' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.ana.silva' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Isabela Gomes | prof.ana.silva
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.07', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.07');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Isabela Gomes', 'aluno.demo.07@example.com', '08946752734', 'MG90000006', 'Endereço fictício 7 - MG', 'Ciência da Computação'
FROM usuario u JOIN usuario up ON up.login='prof.ana.silva' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.07' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.07' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-01-01' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.07' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.ana.silva' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Vinicius Henriques | prof.ana.silva
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.08', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.08');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Vinicius Henriques', 'aluno.demo.08@example.com', '74258155403', 'MG90000007', 'Endereço fictício 8 - MG', 'Sistemas de Informação'
FROM usuario u JOIN usuario up ON up.login='prof.ana.silva' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.08' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.08' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-01-02' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.08' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.ana.silva' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Leticia Inacio | prof.ana.silva
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.09', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.09');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Leticia Inacio', 'aluno.demo.09@example.com', '77696478435', 'MG90000008', 'Endereço fictício 9 - MG', 'Engenharia de Computação'
FROM usuario u JOIN usuario up ON up.login='prof.ana.silva' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.09' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.09' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-01-03' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.09' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.ana.silva' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Daniel Junqueira | prof.ana.silva
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.10', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.10');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Daniel Junqueira', 'aluno.demo.10@example.com', '20639745512', 'MG90000009', 'Endereço fictício 10 - MG', 'Análise e Desenvolvimento de Sistemas'
FROM usuario u JOIN usuario up ON up.login='prof.ana.silva' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.10' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.10' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-01-01' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.10' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.ana.silva' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Paula Klein | prof.carlos.lima
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.11', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.11');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Paula Klein', 'aluno.demo.11@example.com', '24873868270', 'MG90000010', 'Endereço fictício 11 - MG', 'Engenharia de Software'
FROM usuario u JOIN usuario up ON up.login='prof.carlos.lima' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.11' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.11' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-02-02' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.11' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.carlos.lima' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Renato Lopes | prof.carlos.lima
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.12', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.12');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Renato Lopes', 'aluno.demo.12@example.com', '37509651298', 'MG90000011', 'Endereço fictício 12 - MG', 'Ciência da Computação'
FROM usuario u JOIN usuario up ON up.login='prof.carlos.lima' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.12' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.12' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-02-03' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.12' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.carlos.lima' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Sofia Moraes | prof.carlos.lima
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.13', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.13');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Sofia Moraes', 'aluno.demo.13@example.com', '10339911557', 'MG90000012', 'Endereço fictício 13 - MG', 'Sistemas de Informação'
FROM usuario u JOIN usuario up ON up.login='prof.carlos.lima' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.13' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.13' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-02-01' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.13' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.carlos.lima' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Gustavo Nogueira | prof.carlos.lima
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.14', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.14');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Gustavo Nogueira', 'aluno.demo.14@example.com', '86714326459', 'MG90000013', 'Endereço fictício 14 - MG', 'Engenharia de Computação'
FROM usuario u JOIN usuario up ON up.login='prof.carlos.lima' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.14' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.14' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-02-02' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.14' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.carlos.lima' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Bianca Oliveira | prof.carlos.lima
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.15', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.15');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Bianca Oliveira', 'aluno.demo.15@example.com', '84195007399', 'MG90000014', 'Endereço fictício 15 - MG', 'Análise e Desenvolvimento de Sistemas'
FROM usuario u JOIN usuario up ON up.login='prof.carlos.lima' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.15' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.15' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-02-03' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.15' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.carlos.lima' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Henrique Pereira | prof.carlos.lima
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.16', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.16');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Henrique Pereira', 'aluno.demo.16@example.com', '83980154386', 'MG90000015', 'Endereço fictício 16 - MG', 'Engenharia de Software'
FROM usuario u JOIN usuario up ON up.login='prof.carlos.lima' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.16' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.16' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-02-01' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.16' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.carlos.lima' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Carolina Queiroz | prof.carlos.lima
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.17', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.17');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Carolina Queiroz', 'aluno.demo.17@example.com', '19471309786', 'MG90000016', 'Endereço fictício 17 - MG', 'Ciência da Computação'
FROM usuario u JOIN usuario up ON up.login='prof.carlos.lima' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.17' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.17' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-02-02' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.17' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.carlos.lima' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Felipe Ribeiro | prof.carlos.lima
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.18', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.18');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Felipe Ribeiro', 'aluno.demo.18@example.com', '39927815930', 'MG90000017', 'Endereço fictício 18 - MG', 'Sistemas de Informação'
FROM usuario u JOIN usuario up ON up.login='prof.carlos.lima' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.18' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.18' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-02-03' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.18' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.carlos.lima' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Luana Santos | prof.carlos.lima
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.19', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.19');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Luana Santos', 'aluno.demo.19@example.com', '88319106710', 'MG90000018', 'Endereço fictício 19 - MG', 'Engenharia de Computação'
FROM usuario u JOIN usuario up ON up.login='prof.carlos.lima' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.19' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.19' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-02-01' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.19' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.carlos.lima' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Mateus Teixeira | prof.carlos.lima
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.20', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.20');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Mateus Teixeira', 'aluno.demo.20@example.com', '24970288348', 'MG90000019', 'Endereço fictício 20 - MG', 'Análise e Desenvolvimento de Sistemas'
FROM usuario u JOIN usuario up ON up.login='prof.carlos.lima' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.20' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.20' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-02-02' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.20' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.carlos.lima' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Alice Uchoa | prof.mariana.costa
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.21', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.21');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Alice Uchoa', 'aluno.demo.21@example.com', '44263221460', 'MG90000020', 'Endereço fictício 21 - MG', 'Engenharia de Software'
FROM usuario u JOIN usuario up ON up.login='prof.mariana.costa' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.21' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.21' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-03-03' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.21' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.mariana.costa' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Rodrigo Vieira | prof.mariana.costa
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.22', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.22');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Rodrigo Vieira', 'aluno.demo.22@example.com', '87054080246', 'MG90000021', 'Endereço fictício 22 - MG', 'Ciência da Computação'
FROM usuario u JOIN usuario up ON up.login='prof.mariana.costa' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.22' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.22' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-03-01' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.22' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.mariana.costa' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Natalia Xavier | prof.mariana.costa
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.23', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.23');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Natalia Xavier', 'aluno.demo.23@example.com', '80100426417', 'MG90000022', 'Endereço fictício 23 - MG', 'Sistemas de Informação'
FROM usuario u JOIN usuario up ON up.login='prof.mariana.costa' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.23' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.23' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-03-02' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.23' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.mariana.costa' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Eduardo Zanetti | prof.mariana.costa
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.24', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.24');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Eduardo Zanetti', 'aluno.demo.24@example.com', '05381919379', 'MG90000023', 'Endereço fictício 24 - MG', 'Engenharia de Computação'
FROM usuario u JOIN usuario up ON up.login='prof.mariana.costa' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.24' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.24' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-03-03' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.24' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.mariana.costa' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Yasmin Araujo | prof.mariana.costa
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.25', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.25');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Yasmin Araujo', 'aluno.demo.25@example.com', '06036149069', 'MG90000024', 'Endereço fictício 25 - MG', 'Análise e Desenvolvimento de Sistemas'
FROM usuario u JOIN usuario up ON up.login='prof.mariana.costa' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.25' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.25' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-03-01' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.25' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.mariana.costa' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Igor Batista | prof.mariana.costa
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.26', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.26');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Igor Batista', 'aluno.demo.26@example.com', '12075696900', 'MG90000025', 'Endereço fictício 26 - MG', 'Engenharia de Software'
FROM usuario u JOIN usuario up ON up.login='prof.mariana.costa' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.26' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.26' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-03-02' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.26' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.mariana.costa' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Clara Campos | prof.mariana.costa
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.27', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.27');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Clara Campos', 'aluno.demo.27@example.com', '88821914437', 'MG90000026', 'Endereço fictício 27 - MG', 'Ciência da Computação'
FROM usuario u JOIN usuario up ON up.login='prof.mariana.costa' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.27' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.27' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-03-03' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.27' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.mariana.costa' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Samuel Duarte | prof.mariana.costa
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.28', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.28');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Samuel Duarte', 'aluno.demo.28@example.com', '91892637820', 'MG90000027', 'Endereço fictício 28 - MG', 'Sistemas de Informação'
FROM usuario u JOIN usuario up ON up.login='prof.mariana.costa' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.28' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.28' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-03-01' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.28' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.mariana.costa' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Helena Freitas | prof.mariana.costa
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.29', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.29');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Helena Freitas', 'aluno.demo.29@example.com', '06873748200', 'MG90000028', 'Endereço fictício 29 - MG', 'Engenharia de Computação'
FROM usuario u JOIN usuario up ON up.login='prof.mariana.costa' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.29' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.29' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-03-02' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.29' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.mariana.costa' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);

-- Diego Machado | prof.mariana.costa
INSERT INTO usuario (login, senha_hash) SELECT 'aluno.demo.30', '$2y$10$3dAZ9BPUc9iSy7nVnNESQOSTDfc0fRZ8YML/bPsOUSq3DpGlOfepG' WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE login = 'aluno.demo.30');
INSERT INTO aluno (id_usuario,id_instituicao,nome,email,cpf,rg,endereco,curso)
SELECT u.id, p.id_instituicao, 'Diego Machado', 'aluno.demo.30@example.com', '41591467756', 'MG90000029', 'Endereço fictício 30 - MG', 'Análise e Desenvolvimento de Sistemas'
FROM usuario u JOIN usuario up ON up.login='prof.mariana.costa' JOIN professor p ON p.id_usuario=up.id
WHERE u.login='aluno.demo.30' AND NOT EXISTS (SELECT 1 FROM aluno a WHERE a.id_usuario=u.id);
INSERT INTO conta_moedas (id_usuario,saldo) SELECT u.id,0 FROM usuario u WHERE u.login='aluno.demo.30' AND NOT EXISTS (SELECT 1 FROM conta_moedas c WHERE c.id_usuario=u.id);
INSERT INTO professor_aluno (id_professor,id_aluno,turma)
SELECT up.id, ua.id, 'TURMA-03-03' FROM usuario up JOIN usuario ua ON ua.login='aluno.demo.30' JOIN aluno a ON a.id_usuario=ua.id
WHERE up.login='prof.mariana.costa' AND NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=up.id AND pa.id_aluno=ua.id);
