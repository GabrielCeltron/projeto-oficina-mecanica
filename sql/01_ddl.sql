DROP DATABASE IF EXISTS oficina_piracicaba;
CREATE DATABASE oficina_piracicaba CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE oficina_piracicaba;

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome_razao VARCHAR(120) NOT NULL,
    email VARCHAR(100) UNIQUE,
    logradouro VARCHAR(100) NOT NULL,
    numero VARCHAR(15) NOT NULL,
    bairro VARCHAR(60) NOT NULL,
    cidade VARCHAR(60) NOT NULL DEFAULT 'Piracicaba',
    uf CHAR(2) NOT NULL DEFAULT 'SP',
    cep CHAR(9) NOT NULL
);

CREATE TABLE telefone_cliente (
    id_cliente INT NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_cliente, telefone),
    CONSTRAINT fk_tel_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE CASCADE
);

CREATE TABLE cliente_pf (
    id_cliente INT PRIMARY KEY,
    cpf CHAR(14) NOT NULL UNIQUE,
    rg VARCHAR(20) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    CONSTRAINT fk_pf_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE CASCADE
);

CREATE TABLE cliente_pj (
    id_cliente INT PRIMARY KEY,
    cnpj CHAR(18) NOT NULL UNIQUE,
    inscricao_estadual VARCHAR(20) NOT NULL,
    nome_fantasia VARCHAR(100),
    CONSTRAINT fk_pj_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE CASCADE
);

CREATE TABLE veiculo (
    id_veiculo INT AUTO_INCREMENT PRIMARY KEY,
    placa CHAR(8) NOT NULL UNIQUE,
    marca VARCHAR(40) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    ano INT NOT NULL CHECK (ano BETWEEN 1950 AND 2030),
    cor VARCHAR(30) NOT NULL,
    id_cliente_atual INT NOT NULL,
    CONSTRAINT fk_veiculo_cliente FOREIGN KEY (id_cliente_atual) REFERENCES cliente(id_cliente)
);

CREATE TABLE ordem_servico (
    id_os INT AUTO_INCREMENT PRIMARY KEY,
    data_abertura DATE NOT NULL,
    data_fechamento DATE NULL,
    status ENUM('Aberta','Em Execucao','Concluida','Cancelada') NOT NULL DEFAULT 'Aberta',
    observacoes TEXT,
    id_veiculo INT NOT NULL,
    id_cliente_solicitante INT NOT NULL,
    CONSTRAINT fk_os_veiculo FOREIGN KEY (id_veiculo) REFERENCES veiculo(id_veiculo),
    CONSTRAINT fk_os_cliente FOREIGN KEY (id_cliente_solicitante) REFERENCES cliente(id_cliente),
    CONSTRAINT chk_datas_os CHECK (data_fechamento IS NULL OR data_fechamento >= data_abertura)
);

CREATE TABLE checklist_os (
    id_os INT NOT NULL,
    num_item INT NOT NULL,
    descricao_item VARCHAR(100) NOT NULL,
    estado_constatado VARCHAR(80) NOT NULL,
    PRIMARY KEY (id_os, num_item),
    CONSTRAINT fk_checklist_os FOREIGN KEY (id_os) REFERENCES ordem_servico(id_os) ON DELETE CASCADE
);

CREATE TABLE fornecedor (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    razao_social VARCHAR(120) NOT NULL,
    cnpj CHAR(18) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    cidade VARCHAR(60) NOT NULL
);

CREATE TABLE peca (
    id_peca INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    codigo_fabricante VARCHAR(40) NOT NULL UNIQUE,
    qtd_estoque INT NOT NULL DEFAULT 0 CHECK (qtd_estoque >= 0),
    estoque_minimo INT NOT NULL DEFAULT 5 CHECK (estoque_minimo >= 0),
    valor_venda_atual DECIMAL(10,2) NOT NULL CHECK (valor_venda_atual >= 0),
    id_fornecedor INT NOT NULL,
    CONSTRAINT fk_peca_fornecedor FOREIGN KEY (id_fornecedor) REFERENCES fornecedor(id_fornecedor)
);

CREATE TABLE servico (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(120) NOT NULL,
    valor_hora_padrao DECIMAL(10,2) NOT NULL CHECK (valor_hora_padrao > 0)
);

CREATE TABLE mecanico (
    id_mecanico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(14) NOT NULL UNIQUE,
    especialidade VARCHAR(60) NOT NULL,
    valor_hora_custo DECIMAL(10,2) NOT NULL CHECK (valor_hora_custo > 0)
);

-- Associativa OS x SERVICO, relacionada a MECANICO
CREATE TABLE os_servico (
    id_os INT NOT NULL,
    id_servico INT NOT NULL,
    id_mecanico INT NOT NULL,
    horas_trabalhadas DECIMAL(5,2) NOT NULL CHECK (horas_trabalhadas > 0),
    valor_hora_praticado DECIMAL(10,2) NOT NULL CHECK (valor_hora_praticado >= 0),
    PRIMARY KEY (id_os, id_servico, id_mecanico),
    CONSTRAINT fk_osserv_os   FOREIGN KEY (id_os) REFERENCES ordem_servico(id_os),
    CONSTRAINT fk_osserv_serv FOREIGN KEY (id_servico) REFERENCES servico(id_servico),
    CONSTRAINT fk_osserv_mec  FOREIGN KEY (id_mecanico) REFERENCES mecanico(id_mecanico)
);

CREATE TABLE os_peca (
    id_os INT NOT NULL,
    id_peca INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    valor_unitario_praticado DECIMAL(10,2) NOT NULL CHECK (valor_unitario_praticado >= 0),
    PRIMARY KEY (id_os, id_peca),
    CONSTRAINT fk_ospeca_os   FOREIGN KEY (id_os) REFERENCES ordem_servico(id_os),
    CONSTRAINT fk_ospeca_peca FOREIGN KEY (id_peca) REFERENCES peca(id_peca)
);
