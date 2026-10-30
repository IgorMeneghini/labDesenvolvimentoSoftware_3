package br.edu.pucminas.moeda.config;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

@Component
public class AuthFilter extends OncePerRequestFilter {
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
            if (origin != null && !origin.equals(req.getScheme() + "://" + req.getServerName()
                    + (req.getServerPort() == 80 || req.getServerPort() == 443 ? "" : ":" + req.getServerPort()))) {
                reject(res, 403, "Origem inválida");
                return;
            }
        }
        chain.doFilter(req, res);
    }

    private void reject(HttpServletResponse res, int code, String message) throws IOException {
        res.setStatus(code);
        res.setContentType("application/json;charset=UTF-8");
        res.getWriter().write("{\"erro\":\"" + message + "\"}");
    }
}
