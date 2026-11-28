USE oficina_piracicaba;

INSERT INTO cliente (nome_razao, email, logradouro, numero, bairro, cidade, uf, cep) VALUES
('Carlos Eduardo Mendes','carlos.mendes@email.com','Rua Boa Morte','1240','Centro','Piracicaba','SP','13400-140'),
('Fernanda Oliveira Lima','fernanda.lima@email.com','Av. Independência','850','Alto','Piracicaba','SP','13419-155'),
('Roberto Almeida Souza','roberto.souza@email.com','Rua Moraes Barros','412','Centro','Piracicaba','SP','13400-350'),
('Juliana Costa Pereira','juliana.pereira@email.com','Rua Santa Cruz','990','Cidade Alta','Piracicaba','SP','13419-030'),
('Marcos Vinícius Silva','marcos.silva@email.com','Av. Carlos Botelho','510','São Dimas','Piracicaba','SP','13416-145'),
('Patrícia Gomes Rocha','patricia.rocha@email.com','Rua Tiradentes','320','Centro','Piracicaba','SP','13400-760'),
('Transportadora Piracicaba Ltda','frota@transpiracicaba.com.br','Rod. Luiz de Queiroz','Km 158','Distrito Industrial','Piracicaba','SP','13414-000'),
('Agropecuária Rio Claro S.A.','logistica@agrorioclaro.com.br','Av. Pádua Dias','1500','Agronomia','Piracicaba','SP','13418-260'),
('Construtora Horizonte Ltda','manutencao@horizonte.com.br','Rua do Porto','740','Porto','Piracicaba','SP','13405-230'),
('Padaria Pão Quente Ltda','contato@paoquente.com.br','Rua Gov. Pedro de Toledo','615','Centro','Piracicaba','SP','13400-070');

INSERT INTO telefone_cliente VALUES
(1,'(19) 99111-1001'),(1,'(19) 3422-1001'),(2,'(19) 99111-1002'),(3,'(19) 99111-1003'),
(4,'(19) 99111-1004'),(5,'(19) 99111-1005'),(6,'(19) 99111-1006'),(7,'(19) 3433-2007'),
(7,'(19) 99222-2007'),(8,'(19) 3433-2008'),(9,'(19) 3433-2009'),(10,'(19) 3433-2010');

INSERT INTO cliente_pf VALUES
(1,'111.222.333-44','12.345.678-1','1988-05-12'),
(2,'222.333.444-55','23.456.789-2','1992-08-23'),
(3,'333.444.555-66','34.567.890-3','1980-11-04'),
(4,'444.555.666-77','45.678.901-4','1995-02-19'),
(5,'555.666.777-88','56.789.012-5','1990-07-30'),
(6,'666.777.888-99','67.890.123-6','1985-12-10');

INSERT INTO cliente_pj VALUES
(7,'12.345.678/0001-90','535.111.222.333','TransPira Frota'),
(8,'23.456.789/0001-80','535.222.333.444','AgroRio Logística'),
(9,'34.567.890/0001-70','535.333.444.555','Horizonte Engenharia'),
(10,'45.678.901/0001-60','535.444.555.666','Pão Quente');

INSERT INTO veiculo (placa, marca, modelo, ano, cor, id_cliente_atual) VALUES
('ABC-1D23','Volkswagen','Gol 1.0',2012,'Prata',2),
('DEF-2E34','Fiat','Strada Endurance',2021,'Branco',7),
('GHI-3F45','Chevrolet','Onix LT',2020,'Preto',3),
('JKL-4G56','Toyota','Hilux CD',2022,'Prata',8),
('MNO-5H67','Hyundai','HB20 Comfort',2019,'Branco',4),
('PQR-6I78','Ford','Ranger XLS',2021,'Azul',9),
('STU-7J89','Honda','Civic EXL',2018,'Cinza',5),
('VWX-8K90','Renault','Kwid Zen',2022,'Vermelho',6),
('YZA-9L01','Fiat','Fiorino Furgão',2020,'Branco',7),
('BCD-0M12','Volkswagen','Saveiro Robust',2023,'Branco',9);

INSERT INTO fornecedor (razao_social, cnpj, telefone, cidade) VALUES
('Distribuidora AutoPeças Paulista Ltda','10.111.222/0001-01','(19) 3400-1101','Piracicaba'),
('Freios & Suspensão Brasil S.A.','20.222.333/0001-02','(19) 3400-1102','Campinas'),
('Lubrificantes do Interior Ltda','30.333.444/0001-03','(19) 3400-1103','Limeira'),
('Elétrica Automotiva SP Ltda','40.444.555/0001-04','(19) 3400-1104','Americana'),
('Filtros & Correias Nacional Ltda','50.555.666/0001-05','(19) 3400-1105','Piracicaba'),
('Embreagens Piracicaba Comércio Ltda','60.666.777/0001-06','(19) 3400-1106','Piracicaba'),
('Injeção Eletrônica Tech Ltda','70.777.888/0001-07','(11) 4002-1107','São Paulo'),
('Baterias Energia Total S.A.','80.888.999/0001-08','(19) 3400-1108','Sorocaba'),
('Rolamentos & Retentores Centro Ltda','90.999.000/0001-09','(19) 3400-1109','Rio Claro'),
('Arrefecimento Sul Ltda','11.222.333/0001-10','(19) 3400-1110','Piracicaba');

INSERT INTO peca (nome, codigo_fabricante, qtd_estoque, estoque_minimo, valor_venda_atual, id_fornecedor) VALUES
('Óleo Sintético 5W30 1L','LUB-5W30',40,15,52.00,3),
('Filtro de Óleo Motor 1.0/1.6','FLT-0102',3,10,38.00,5),
('Jogo Pastilha de Freio Dianteira','FR-9088',12,6,145.00,2),
('Vela de Ignição Iridium (Jogo)','IGN-4410',14,5,180.00,7),
('Kit Correia Dentada + Tensor','COR-7721',2,5,290.00,5),
('Amortecedor Dianteiro Par','SUS-3310',8,4,520.00,2),
('Bateria 60Ah Selada','BAT-6000',9,4,430.00,8),
('Filtro de Ar do Motor','FLT-2040',22,8,45.00,5),
('Bomba d''Água Completa','ARR-1190',7,3,210.00,10),
('Sensor de Oxigênio (Sonda Lambda)','INJ-8899',6,3,310.00,7);

INSERT INTO servico (descricao, valor_hora_padrao) VALUES
('Troca de Óleo e Filtros',120.00),('Revisão Sistema de Freios',150.00),
('Troca de Correia Dentada',220.00),('Diagnóstico Injeção Eletrônica',140.00),
('Alinhamento e Balanceamento',110.00),('Substituição de Amortecedores',180.00),
('Manutenção Sistema de Arrefecimento',160.00),('Revisão Elétrica Geral',150.00),
('Troca de Kit Embreagem',250.00),('Retífica Completa de Cabeçote',300.00);

INSERT INTO mecanico (nome, cpf, especialidade, valor_hora_custo) VALUES
('João Batista Ferreira','701.111.222-01','Motor e Injeção',45.00),
('Ricardo Nogueira','702.222.333-02','Freios e Suspensão',40.00),
('André Luiz Martins','703.333.444-03','Elétrica e Eletrônica',42.00),
('Tiago Henrique Dias','704.444.555-04','Revisão Geral',35.00),
('Sérgio Aparecido Gomes','705.555.666-05','Transmissão e Embreagem',48.00),
('Lucas Gabriel Prado','706.666.777-06','Alinhamento e Suspensão',36.00),
('Bruno César Tavares','707.777.888-07','Motor Diesel e Utilitários',50.00),
('Fábio Júnior Barbosa','708.888.999-08','Arrefecimento',38.00),
('Marcelo Augusto Reis','709.999.000-09','Diagnóstico Avançado',46.00),
('Diego Armando Pinto','710.000.111-10','Auxiliar Mecânico',28.00);

INSERT INTO ordem_servico (data_abertura, data_fechamento, status, observacoes, id_veiculo, id_cliente_solicitante) VALUES
('2026-08-10','2026-08-11','Concluida','Revisão preventiva 60.000 km',1,1),
('2026-08-18','2026-08-20','Concluida','Troca de freios e suspensão frota',2,7),
('2026-09-05','2026-09-06','Concluida','Falha na ignição e troca de correia',1,1),
('2026-09-14','2026-09-15','Concluida','Revisão periódica',3,3),
('2026-09-22','2026-09-24','Concluida','Manutenção pesada utilitário',4,8),
('2026-10-03','2026-10-04','Concluida','Revisão pré-compra novo proprietário',1,2),
('2026-10-12','2026-10-13','Concluida','Superaquecimento no motor',5,4),
('2026-10-20','2026-10-21','Concluida','Alinhamento e freios traseiros',1,2),
('2026-11-02','2026-11-03','Concluida','Troca de amortecedores frota',6,9),
('2026-11-05','2026-11-06','Concluida','Revisão elétrica e arrefecimento',7,5),
('2026-10-15',NULL,'Aberta','Aguardando peça do fornecedor',8,6),
('2026-10-25',NULL,'Em Execucao','Desmontagem de câmbio e embreagem',9,7);

INSERT INTO checklist_os VALUES
(1,1,'Nível de Combustível','1/2 Tanque'),
(1,2,'Lataria e Pintura','Risco leve para-choque dianteiro'),
(1,3,'Pneus','Desgaste normal'),
(2,1,'Estepe e Macaco','Conferido e completo'),
(2,2,'Nível de Combustível','1/4 Tanque'),
(5,1,'Lataria e Pintura','Amassado porta traseira'),
(9,1,'Documentos no veículo','CRLV presente'),
(11,1,'Painel de Instrumentos','Luz de injeção acesa'),
(11,2,'Nível de Combustível','Reserva'),
(12,1,'Ruídos','Barulho ao engatar marchas');

-- 20 linhas: (os, serviço, mecânico, horas, valor/hora praticado)
INSERT INTO os_servico (id_os, id_servico, id_mecanico, horas_trabalhadas, valor_hora_praticado) VALUES
(1,1,1,1.0,110.00),(1,2,2,1.5,140.00),
(2,3,2,2.0,210.00),(2,4,3,1.0,130.00),
(3,1,1,1.0,115.00),(3,5,4,1.0,105.00),
(4,2,3,1.5,145.00),(4,6,5,2.0,175.00),
(5,7,4,2.0,155.00),(5,8,6,1.5,145.00),
(6,1,1,1.0,120.00),(6,3,7,2.5,220.00),
(7,4,5,1.0,140.00),(7,9,8,3.0,240.00),
(8,2,6,1.5,150.00),(8,5,9,1.0,110.00),
(9,6,1,2.5,180.00),(9,8,3,1.5,150.00),
(10,3,2,2.0,220.00),(10,7,4,2.0,160.00);

-- 20 linhas
INSERT INTO os_peca (id_os, id_peca, quantidade, valor_unitario_praticado) VALUES
(1,1,4,48.00),(1,2,1,35.00),(2,3,1,140.00),(2,4,1,170.00),
(3,1,4,50.00),(3,5,1,280.00),(4,2,1,36.00),(4,6,1,500.00),
(5,7,1,410.00),(5,8,1,42.00),(6,1,4,52.00),(6,3,1,145.00),
(7,4,1,180.00),(7,9,1,210.00),(8,2,1,38.00),(8,5,1,290.00),
(9,6,1,520.00),(9,8,1,45.00),(10,3,1,145.00),(10,7,1,430.00);
