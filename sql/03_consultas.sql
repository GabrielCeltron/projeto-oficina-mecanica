USE oficina_piracicaba;

-- 1. Qual o faturamento de cada mês, separando mão de obra de peça?
SELECT DATE_FORMAT(os.data_fechamento,'%Y-%m') AS mes_ano,
       COALESCE(SUM(s.total),0) AS mao_de_obra,
       COALESCE(SUM(p.total),0) AS pecas,
       COALESCE(SUM(s.total),0) + COALESCE(SUM(p.total),0) AS total
FROM ordem_servico os
LEFT JOIN (SELECT id_os, SUM(horas_trabalhadas*valor_hora_praticado) total
           FROM os_servico GROUP BY id_os) s ON s.id_os = os.id_os
LEFT JOIN (SELECT id_os, SUM(quantidade*valor_unitario_praticado) total
           FROM os_peca GROUP BY id_os) p ON p.id_os = os.id_os
WHERE os.status = 'Concluida'
GROUP BY mes_ano ORDER BY mes_ano;
-- Resultado:
-- 2026-08 | 870.00  | 537.00  | 1407.00
-- 2026-09 | 1315.00 | 1468.00 | 2783.00
-- 2026-10 | 1865.00 | 1071.00 | 2936.00
-- 2026-11 | 1435.00 | 1140.00 | 2575.00

-- 2. Quais veículos voltaram à oficina mais de três vezes no ano?
SELECT v.placa, v.marca, v.modelo, COUNT(*) AS passagens
FROM veiculo v JOIN ordem_servico os ON os.id_veiculo = v.id_veiculo
WHERE YEAR(os.data_abertura) = YEAR(CURDATE())
GROUP BY v.id_veiculo, v.placa, v.marca, v.modelo
HAVING COUNT(*) > 3;
-- Resultado:
-- ABC-1D23 | Volkswagen | Gol 1.0 | 4

-- 3. Quais peças estão abaixo do estoque mínimo?
SELECT p.codigo_fabricante, p.nome, p.qtd_estoque, p.estoque_minimo,
       p.estoque_minimo - p.qtd_estoque AS deficit, f.razao_social AS fornecedor
FROM peca p JOIN fornecedor f ON f.id_fornecedor = p.id_fornecedor
WHERE p.qtd_estoque < p.estoque_minimo;
-- Resultado:
-- FLT-0102 | Filtro de Óleo Motor 1.0/1.6 | 3 | 10 | 7 | Filtros & Correias Nacional Ltda
-- COR-7721 | Kit Correia Dentada + Tensor | 2 | 5  | 3 | Filtros & Correias Nacional Ltda

-- 4. Qual mecânico lançou mais horas no mês? (mês corrente, trata empates)
SELECT m.nome, SUM(s.horas_trabalhadas) AS horas_mes
FROM mecanico m
JOIN os_servico s ON s.id_mecanico = m.id_mecanico
JOIN ordem_servico os ON os.id_os = s.id_os
WHERE YEAR(os.data_abertura) = YEAR(CURDATE())
  AND MONTH(os.data_abertura) = MONTH(CURDATE())
GROUP BY m.id_mecanico, m.nome
HAVING SUM(s.horas_trabalhadas) = (
    SELECT MAX(t.h) FROM (
        SELECT SUM(s2.horas_trabalhadas) h
        FROM os_servico s2 JOIN ordem_servico o2 ON o2.id_os = s2.id_os
        WHERE YEAR(o2.data_abertura) = YEAR(CURDATE())
          AND MONTH(o2.data_abertura) = MONTH(CURDATE())
        GROUP BY s2.id_mecanico) t);
-- Resultado (nov/2026):
-- João Batista Ferreira | 2.50

-- 5. Quais ordens de serviço estão abertas há mais de 15 dias?
SELECT os.id_os, os.data_abertura, os.status,
       DATEDIFF(CURDATE(), os.data_abertura) AS dias_aberta,
       v.placa, c.nome_razao AS cliente
FROM ordem_servico os
JOIN veiculo v ON v.id_veiculo = os.id_veiculo
JOIN cliente c ON c.id_cliente = os.id_cliente_solicitante
WHERE os.status IN ('Aberta','Em Execucao')
  AND DATEDIFF(CURDATE(), os.data_abertura) > 15;
-- Resultado (em 28/11/2026):
-- 11 | 2026-10-15 | Aberta      | 44 | VWX-8K90 | Patrícia Gomes Rocha
-- 12 | 2026-10-25 | Em Execucao | 34 | YZA-9L01 | Transportadora Piracicaba Ltda

-- ===================== PERGUNTAS DO GRUPO =====================

-- 6. Quais clientes nunca abriram uma OS?
SELECT c.id_cliente, c.nome_razao
FROM cliente c
LEFT JOIN ordem_servico os ON os.id_cliente_solicitante = c.id_cliente
WHERE os.id_os IS NULL;
-- Resultado:
-- 10 | Padaria Pão Quente Ltda

-- 7. Quais peças nunca foram utilizadas em uma OS?
SELECT p.codigo_fabricante, p.nome, p.qtd_estoque
FROM peca p LEFT JOIN os_peca op ON op.id_peca = p.id_peca
WHERE op.id_peca IS NULL;
-- Resultado:
-- INJ-8899 | Sensor de Oxigênio (Sonda Lambda) | 6

-- 8. Qual o histórico do veículo ABC-1D23, mostrando a troca de dono?
SELECT os.id_os, os.data_abertura,
       ce.nome_razao AS dono_na_data, ca.nome_razao AS dono_atual
FROM ordem_servico os
JOIN veiculo v  ON v.id_veiculo = os.id_veiculo
JOIN cliente ce ON ce.id_cliente = os.id_cliente_solicitante
JOIN cliente ca ON ca.id_cliente = v.id_cliente_atual
WHERE v.placa = 'ABC-1D23' ORDER BY os.data_abertura;
-- Resultado:
-- 1 | 2026-08-10 | Carlos Eduardo Mendes  | Fernanda Oliveira Lima
-- 3 | 2026-09-05 | Carlos Eduardo Mendes  | Fernanda Oliveira Lima
-- 6 | 2026-10-03 | Fernanda Oliveira Lima | Fernanda Oliveira Lima
-- 8 | 2026-10-20 | Fernanda Oliveira Lima | Fernanda Oliveira Lima

-- 9. Qual o valor total (serviços + peças) de cada OS concluída?
SELECT os.id_os, v.placa,
       COALESCE(s.total,0) AS servicos, COALESCE(p.total,0) AS pecas,
       COALESCE(s.total,0) + COALESCE(p.total,0) AS total_os
FROM ordem_servico os
JOIN veiculo v ON v.id_veiculo = os.id_veiculo
LEFT JOIN (SELECT id_os, SUM(horas_trabalhadas*valor_hora_praticado) total
           FROM os_servico GROUP BY id_os) s ON s.id_os = os.id_os
LEFT JOIN (SELECT id_os, SUM(quantidade*valor_unitario_praticado) total
           FROM os_peca GROUP BY id_os) p ON p.id_os = os.id_os
WHERE os.status = 'Concluida' ORDER BY os.id_os;
-- Resultado:
-- 1  | ABC-1D23 | 320.00 | 227.00 | 547.00
-- 2  | DEF-2E34 | 550.00 | 310.00 | 860.00
-- 3  | ABC-1D23 | 220.00 | 480.00 | 700.00
-- 4  | GHI-3F45 | 567.50 | 536.00 | 1103.50
-- 5  | JKL-4G56 | 527.50 | 452.00 | 979.50
-- 6  | ABC-1D23 | 670.00 | 353.00 | 1023.00
-- 7  | MNO-5H67 | 860.00 | 390.00 | 1250.00
-- 8  | ABC-1D23 | 335.00 | 328.00 | 663.00
-- 9  | PQR-6I78 | 675.00 | 565.00 | 1240.00
-- 10 | STU-7J89 | 760.00 | 575.00 | 1335.00

-- 10. Qual o lucro de mão de obra de cada mecânico (receita - custo)?
SELECT m.nome,
       SUM(s.horas_trabalhadas) AS horas,
       SUM(s.horas_trabalhadas * s.valor_hora_praticado) AS receita,
       SUM(s.horas_trabalhadas * m.valor_hora_custo) AS custo,
       SUM(s.horas_trabalhadas * (s.valor_hora_praticado - m.valor_hora_custo)) AS lucro
FROM mecanico m
JOIN os_servico s ON s.id_mecanico = m.id_mecanico
GROUP BY m.id_mecanico, m.nome
ORDER BY lucro DESC;
-- Resultado:
-- Ricardo Nogueira       | 5.50 | 1070.00 | 220.00 | 850.00
-- Fábio Júnior Barbosa   | 3.00 |  720.00 | 114.00 | 606.00
-- Tiago Henrique Dias    | 5.00 |  735.00 | 175.00 | 560.00
-- João Batista Ferreira  | 5.50 |  795.00 | 247.50 | 547.50
-- Bruno César Tavares    | 2.50 |  550.00 | 125.00 | 425.00
-- André Luiz Martins     | 4.00 |  572.50 | 168.00 | 404.50
-- Sérgio Aparecido Gomes | 3.00 |  490.00 | 144.00 | 346.00
-- Lucas Gabriel Prado    | 3.00 |  442.50 | 108.00 | 334.50
-- Marcelo Augusto Reis   | 1.00 |  110.00 |  46.00 |  64.00

