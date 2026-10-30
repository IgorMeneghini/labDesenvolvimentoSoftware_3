package br.edu.pucminas.moeda.controller;

import jakarta.servlet.http.*;
import java.util.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/auth")
public class AuthController {
    private final JdbcTemplate jdbc;
    private final PasswordEncoder encoder;
    @Value("${app.admin.login:admin}")
    private String adminLogin;
    @Value("${app.admin.password:}")
    private String adminPassword;

    public AuthController(JdbcTemplate jdbc, PasswordEncoder encoder) {
        this.jdbc = jdbc;
        this.encoder = encoder;
    }

    public record Login(String login, String senha) {
    }

    @PostMapping("/login")
    public Map<String, Object> login(@RequestBody Login body, HttpServletRequest req) {
        if (body.login() == null || body.senha() == null)
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Informe login e senha");
        String role;
        Long id;
        if (!adminPassword.isBlank() && adminLogin.equals(body.login()) && adminPassword.equals(body.senha())) {
            role = "ADMIN";
            id = 0L;
        } else {
            var found = jdbc.queryForList("SELECT id,senha_hash FROM usuario WHERE login=?", body.login());
            if (found.isEmpty() || !encoder.matches(body.senha(), (String) found.get(0).get("senha_hash")))
                throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Credenciais inválidas");
            id = ((Number) found.get(0).get("id")).longValue();
            if (exists("professor", id))
                role = "PROFESSOR";
            else if (exists("aluno", id))
                role = "ALUNO";
            else if (exists("empresa_parceira", id))
                role = "EMPRESA";
            else
                throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Usuário sem perfil cadastrado");
        }
        HttpSession old = req.getSession(false);
        if (old != null)
            old.invalidate();
        HttpSession s = req.getSession(true);
        s.setAttribute("userId", id);
        s.setAttribute("role", role);
        s.setAttribute("login", body.login());
        req.changeSessionId();
        return Map.of("id", id, "role", role, "login", body.login());
    }

    private boolean exists(String table, Long id) {
        return jdbc.queryForObject("SELECT COUNT(*) FROM " + table + " WHERE id_usuario=?", Integer.class, id) > 0;
    }

    @GetMapping("/me")
    public Map<String, Object> me(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("userId") == null)
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Não autenticado");
        return Map.of("id", s.getAttribute("userId"), "role", s.getAttribute("role"), "login", s.getAttribute("login"));
    }

    @PostMapping("/logout")
    public void logout(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        if (s != null)
            s.invalidate();
    }
}
