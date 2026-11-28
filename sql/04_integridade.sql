-- 1. Integridade referencial: OS para um veículo inexistente
INSERT INTO ordem_servico (data_abertura, status, id_veiculo, id_cliente_solicitante)
VALUES ('2026-11-24','Aberta',999,1);
-- ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails
-- (`oficina_piracicaba`.`ordem_servico`, CONSTRAINT `fk_os_veiculo` FOREIGN KEY (`id_veiculo`)
-- REFERENCES `veiculo` (`id_veiculo`))

-- 2. Chave: placa duplicada (UNIQUE)
INSERT INTO veiculo (placa, marca, modelo, ano, cor, id_cliente_atual)
VALUES ('ABC-1D23','Fiat','Uno',2015,'Branco',1);
-- ERROR 1062 (23000): Duplicate entry 'ABC-1D23' for key 'veiculo.placa'

-- 3. Domínio: horas negativas (CHECK)
INSERT INTO os_servico (id_os, id_servico, id_mecanico, horas_trabalhadas, valor_hora_praticado)
VALUES (1,3,10,-2.0,220.00);
-- ERROR 3819 (HY000): Check constraint 'os_servico_chk_1' is violated.
