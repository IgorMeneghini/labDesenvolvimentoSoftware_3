package br.edu.pucminas.moeda.config;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Arrays;
import java.util.Set;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

@Component
public class AuthFilter extends OncePerRequestFilter {
    private final Set<String> allowedOrigins;

    public AuthFilter(@Value("${app.allowed-origins:}") String allowedOrigins) {
        this.allowedOrigins = Arrays.stream(allowedOrigins.split(","))
                .map(String::trim)
                .map(o -> o.endsWith("/") ? o.substring(0, o.length() - 1) : o)
                .filter(o -> !o.isEmpty())
                .collect(Collectors.toSet());
    }

    @Override
    protected void doFilterInternal(HttpServletRequest req, HttpServletResponse res, FilterChain chain)
            throws ServletException, IOException {
        String path = req.getRequestURI();
        if (!path.startsWith("/api/") || path.equals("/api/auth/login") || path.equals("/api/auth/me")) {
            chain.doFilter(req, res);
            return;
        }
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            reject(res, 401, "Faça login para continuar");
            return;
        }
        String role = (String) session.getAttribute("role");
        boolean admin = path.startsWith("/api/admin/") || path.startsWith("/api/alunos")
                || path.startsWith("/api/empresas") || path.startsWith("/api/instituicoes");
        if (admin && !"ADMIN".equals(role)) {
            reject(res, 403, "Acesso restrito à administração");
            return;
        }
        if (!"GET".equals(req.getMethod()) && !"HEAD".equals(req.getMethod())) {
            String origin = req.getHeader("Origin");
            if (origin != null && !origemPermitida(origin, req)) {
                reject(res, 403, "Origem inválida");
                return;
            }
        }
        chain.doFilter(req, res);
    }

    private boolean origemPermitida(String origin, HttpServletRequest req) {
        String self = req.getScheme() + "://" + req.getServerName()
                + (req.getServerPort() == 80 || req.getServerPort() == 443 ? "" : ":" + req.getServerPort());
        return origin.equals(self) || allowedOrigins.contains(origin);
    }

    private void reject(HttpServletResponse res, int code, String message) throws IOException {
        res.setStatus(code);
        res.setContentType("application/json;charset=UTF-8");
        res.getWriter().write("{\"erro\":\"" + message + "\"}");
    }
}
