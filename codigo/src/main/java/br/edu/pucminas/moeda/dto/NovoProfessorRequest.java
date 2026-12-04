package br.edu.pucminas.moeda.dto;

public record NovoProfessorRequest(String nome, String cpf, String departamento, Long instituicaoId, String login,
    String senha) {
}
