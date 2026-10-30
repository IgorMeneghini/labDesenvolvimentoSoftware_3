-- V7: vantagens demonstrativas das empresas cadastradas na V2.
-- Evita duplicar vantagens ao executar novamente o script manualmente.
INSERT INTO vantagem (id_empresa, titulo, descricao, foto_url, custo, ativa)
SELECT e.id_usuario, dados.titulo, dados.descricao, dados.foto_url, dados.custo, TRUE
FROM (
    SELECT 'empresa.cafe.campus' AS login, 'Cafe e pao de queijo' AS titulo, 'Combo de cafe e pao de queijo para retirar no campus.' AS descricao, 'https://placehold.co/600x400/png?text=Cafe+e+Pao+de+Queijo' AS foto_url, 80 AS custo
    UNION ALL SELECT 'empresa.cafe.campus', 'Chocolate quente', 'Uma bebida de chocolate quente.', 'https://placehold.co/600x400/png?text=Chocolate+Quente', 60
    UNION ALL SELECT 'empresa.livraria.saber', 'Vale-livros de R$ 30', 'Desconto de R$ 30 na compra de livros.', 'https://placehold.co/600x400/png?text=Vale+Livros', 250
    UNION ALL SELECT 'empresa.livraria.saber', 'Marcador de paginas', 'Um marcador de paginas para retirar na livraria.', 'https://placehold.co/600x400/png?text=Marcador+de+Paginas', 40
    UNION ALL SELECT 'empresa.papelaria.criativa', 'Kit de canetas', 'Kit com tres canetas para estudos.', 'https://placehold.co/600x400/png?text=Kit+de+Canetas', 120
    UNION ALL SELECT 'empresa.papelaria.criativa', 'Caderno universitario', 'Um caderno universitario para anotacoes.', 'https://placehold.co/600x400/png?text=Caderno', 200
    UNION ALL SELECT 'empresa.bistro.universitario', 'Almoco vegetariano', 'Uma refeicao vegetariana no bistro.', 'https://placehold.co/600x400/png?text=Almoco+Vegetariano', 300
    UNION ALL SELECT 'empresa.bistro.universitario', 'Suco natural', 'Um copo de suco natural.', 'https://placehold.co/600x400/png?text=Suco+Natural', 70
) AS dados
JOIN usuario u ON u.login = dados.login
JOIN empresa_parceira e ON e.id_usuario = u.id
WHERE NOT EXISTS (
    SELECT 1 FROM vantagem v
    WHERE v.id_empresa = e.id_usuario AND v.titulo = dados.titulo
);
