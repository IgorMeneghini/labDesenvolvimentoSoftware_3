-- Vinculos explicitos. O curso nao determina a associacao.
CREATE TABLE professor_aluno (
 id_professor BIGINT NOT NULL,
 id_aluno BIGINT NOT NULL,
 turma VARCHAR(100) NULL,
 PRIMARY KEY (id_professor,id_aluno),
 CONSTRAINT fk_pa_professor FOREIGN KEY (id_professor) REFERENCES professor(id_usuario),
 CONSTRAINT fk_pa_aluno FOREIGN KEY (id_aluno) REFERENCES aluno(id_usuario)
);
-- Migracao inicial: vincula os alunos atuais aos professores da mesma instituicao.
-- Depois, os vinculos sao administrados individualmente no painel.
INSERT INTO professor_aluno(id_professor,id_aluno,turma)
SELECT p.id_usuario,a.id_usuario,NULL
FROM professor p JOIN aluno a ON a.id_instituicao=p.id_instituicao;
