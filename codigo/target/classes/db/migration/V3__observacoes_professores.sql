-- Aplicar após a V2 de professores ter sido concluída com sucesso.
CREATE TABLE professor_aluno_observacao (
    id_professor BIGINT NOT NULL,
    id_aluno BIGINT NOT NULL,
    observacao VARCHAR(1000) NOT NULL DEFAULT '',
    PRIMARY KEY (id_professor, id_aluno),
    CONSTRAINT fk_obs_prof FOREIGN KEY (id_professor) REFERENCES professor(id_usuario),
    CONSTRAINT fk_obs_aluno FOREIGN KEY (id_aluno) REFERENCES aluno(id_usuario)
);
