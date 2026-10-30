-- V4: executar após V2 e V3 aplicadas com sucesso.
CREATE TABLE IF NOT EXISTS movimentacao_moedas (
 id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
 id_origem BIGINT NULL, id_destino BIGINT NULL,
 tipo VARCHAR(25) NOT NULL, quantidade INT NOT NULL,
 motivo VARCHAR(1000) NOT NULL, criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_mov_origem FOREIGN KEY (id_origem) REFERENCES usuario(id),
 CONSTRAINT fk_mov_destino FOREIGN KEY (id_destino) REFERENCES usuario(id),
 INDEX ix_mov_origem (id_origem, criado_em), INDEX ix_mov_destino (id_destino, criado_em)
);
CREATE TABLE IF NOT EXISTS vantagem (
 id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
 id_empresa BIGINT NOT NULL, titulo VARCHAR(160) NOT NULL,
 descricao VARCHAR(2000) NOT NULL, foto_url VARCHAR(1000) NOT NULL,
 custo INT NOT NULL, ativa BOOLEAN NOT NULL DEFAULT TRUE,
 CONSTRAINT fk_vant_empresa FOREIGN KEY (id_empresa) REFERENCES empresa_parceira(id_usuario)
);
CREATE TABLE IF NOT EXISTS resgate (
 id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
 id_aluno BIGINT NOT NULL, id_vantagem BIGINT NOT NULL,
 codigo VARCHAR(64) NOT NULL UNIQUE, custo INT NOT NULL,
 criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 utilizado_em TIMESTAMP NULL,
 CONSTRAINT fk_res_aluno FOREIGN KEY (id_aluno) REFERENCES aluno(id_usuario),
 CONSTRAINT fk_res_vant FOREIGN KEY (id_vantagem) REFERENCES vantagem(id)
);
CREATE TABLE IF NOT EXISTS recarga_semestre (
 id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
 id_professor BIGINT NOT NULL, periodo VARCHAR(7) NOT NULL,
 quantidade INT NOT NULL, criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 UNIQUE KEY uk_recarga (id_professor, periodo),
 CONSTRAINT fk_rec_prof FOREIGN KEY (id_professor) REFERENCES professor(id_usuario)
);
-- A recarga inicial já ocorreu na V2: impede crédito duplo no semestre atual.
INSERT INTO recarga_semestre (id_professor, periodo, quantidade)
SELECT p.id_usuario, CONCAT(YEAR(CURDATE()), '-', IF(MONTH(CURDATE()) <= 6, '1', '2')), 1000
FROM professor p
ON DUPLICATE KEY UPDATE id = id;
