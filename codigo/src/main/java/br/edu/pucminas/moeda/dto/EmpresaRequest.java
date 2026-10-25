package br.edu.pucminas.moeda.dto;
import jakarta.validation.constraints.*;
public record EmpresaRequest(@NotBlank(message = "Informe o nome") @Size(min = 3,
                                 message = "Nome deve ter pelo menos 3 caracteres") String nome,
    @NotBlank(message = "Informe o email") @Email(message = "Email inválido") String email,
    @NotBlank(message = "Informe o login")
    @Size(min = 3, message = "Login deve ter pelo menos 3 caracteres") String login, String senha) {
}
