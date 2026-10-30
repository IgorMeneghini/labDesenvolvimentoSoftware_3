package br.edu.pucminas.moeda.dto;

public record AlunoResponse(Long id, String nome, String email, String cpf, String rg, String endereco, String curso,
        Long instituicaoId, String instituicaoNome, String login) {
}
