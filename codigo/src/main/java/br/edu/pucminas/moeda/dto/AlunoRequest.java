package br.edu.pucminas.moeda.dto;

import jakarta.validation.constraints.*;

public record AlunoRequest(
        @NotBlank(message = "Informe o nome") @Size(min = 3, message = "Nome deve ter pelo menos 3 caracteres") String nome,
        @Email(message = "Email inválido") @NotBlank(message = "Informe o email") String email,
        @NotBlank(message = "Informe o CPF") @Pattern(regexp = "(?:\\d{11}|\\d{3}\\.\\d{3}\\.\\d{3}-\\d{2})", message = "CPF deve ter 11 dígitos") String cpf,
        @NotBlank(message = "Informe o RG") String rg,
        @NotBlank(message = "Informe o endereço") String endereco,
        @NotBlank(message = "Informe o curso") String curso,
        @NotNull(message = "Selecione uma instituição") Long instituicaoId,
        @NotBlank(message = "Informe o login") @Size(min = 3, message = "Login deve ter pelo menos 3 caracteres") String login,
        String senha) {
}
