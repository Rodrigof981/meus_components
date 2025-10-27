-- database
CREATE DATABASE toyota;

-- cliente
CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY
);

-- pessoa_fisica
CREATE TABLE pessoa_fisica (
    id_cliente INT PRIMARY KEY REFERENCES cliente(id_cliente) ON DELETE CASCADE,
    nome VARCHAR(255) NOT NULL,
    data_nascimento DATE NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL
);

-- pessoa_juridica
CREATE TABLE pessoa_juridica (
    id_cliente INT PRIMARY KEY REFERENCES cliente(id_cliente) ON DELETE CASCADE,
    nome_fantasia VARCHAR(255) NOT NULL,
    razao_social VARCHAR(255) NOT NULL,
    cnpj VARCHAR(18) UNIQUE NOT NULL
);

-- concessionaria
CREATE TABLE concessionaria (
    id_concessionaria SERIAL PRIMARY KEY,
    nome_concessionaria VARCHAR(255) NOT NULL
);

-- vendedor
CREATE TABLE vendedor (
    id_vendedor SERIAL PRIMARY KEY,
    nome_vendedor VARCHAR(255) NOT NULL,
    cpf_vendedor VARCHAR(14) UNIQUE NOT NULL,
    id_concessionaria INT REFERENCES concessionaria(id_concessionaria)
);

-- modelo
CREATE TABLE modelo (
    id_modelo SERIAL PRIMARY KEY,
    versao_modelo VARCHAR(100),
    potencia_modelo VARCHAR(100),
    tipo_modelo VARCHAR(100),
    nome_modelo VARCHAR(100) UNIQUE NOT NULL
);

-- veiculo
CREATE TABLE veiculo (
    id_veiculo SERIAL PRIMARY KEY,
    id_modelo INT REFERENCES modelo(id_modelo) ON DELETE CASCADE,
    ano INT,
    cor VARCHAR(50),
    valor_mercado NUMERIC,
    chassi VARCHAR(50) UNIQUE NOT NULL,
    descricao TEXT
);

-- pedido
CREATE TABLE pedido (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES cliente(id_cliente) ON DELETE CASCADE,
    id_veiculo INT REFERENCES veiculo(id_veiculo) ON DELETE CASCADE,
    id_concessionaria INT REFERENCES concessionaria(id_concessionaria),
    data_registro TIMESTAMP NOT NULL,
    status_pedido VARCHAR(50) NOT NULL
);

-- pedido_vendedor
CREATE TABLE pedido_vendedor (
    id_pedido INT REFERENCES pedido(id_pedido) ON DELETE CASCADE,
    id_vendedor INT REFERENCES vendedor(id_vendedor) ON DELETE CASCADE,
    PRIMARY KEY (id_pedido, id_vendedor)
);

-- historico_pedido
CREATE TABLE historico_pedido (
    id_historico_pedido SERIAL PRIMARY KEY,
    id_pedido INT REFERENCES pedido(id_pedido) ON DELETE CASCADE,
    data_evento TIMESTAMP NOT NULL,
    descricao TEXT,
    status_antigo VARCHAR(50),
    status_novo VARCHAR(50)
);

-- contrato
CREATE TABLE contrato (
    id_contrato SERIAL PRIMARY KEY,
    id_concessionaria INT REFERENCES concessionaria(id_concessionaria),
    id_pedido INT REFERENCES pedido(id_pedido) ON DELETE CASCADE,
    tipo_pagamento VARCHAR(100) NOT NULL,
    status_contrato VARCHAR(50) NOT NULL,
    numero_contrato INT UNIQUE NOT NULL,
    data_inicio DATE,
    data_termino DATE,
    valor_total NUMERIC NOT NULL,
    data_assinatura TIMESTAMP,
    assinatura VARCHAR(255)
);

-- historico_contrato
CREATE TABLE historico_contrato (
    id_historico_contrato SERIAL PRIMARY KEY,
    id_contrato INT REFERENCES contrato(id_contrato) ON DELETE CASCADE,
    data_evento TIMESTAMP NOT NULL,
    descricao TEXT,
    status_antigo VARCHAR(50),
    status_novo VARCHAR(50)
);

-- instituicao_financeira
CREATE TABLE instituicao_financeira (
    id_instituicao SERIAL PRIMARY KEY,
    nome_fantasia VARCHAR(255) NOT NULL
);

-- pagamento
CREATE TABLE pagamento (
   id_pagamento SERIAL PRIMARY KEY,
   id_instituicao INT REFERENCES instituicao_financeira(id_instituicao),
   id_pedido INT REFERENCES pedido(id_pedido) ON DELETE CASCADE,
   tipo_pagamento VARCHAR(50) NOT NULL,
   CHECK (tipo_pagamento IN ('avista', 'financiamento'))
);

-- a_vista
CREATE TABLE a_vista (
    id_pagamento INT PRIMARY KEY REFERENCES pagamento(id_pagamento) ON DELETE CASCADE,
    desconto NUMERIC,
    status_a_vista VARCHAR(50)
);

-- historico_pagamento_vista
CREATE TABLE historico_pagamento_vista (
    id_historico_pagamento SERIAL PRIMARY KEY,
    id_pagamento INT REFERENCES a_vista(id_pagamento) ON DELETE CASCADE,
    data_evento TIMESTAMP NOT NULL,
    descricao TEXT,
    status_antigo VARCHAR(50),
    status_novo VARCHAR(50)
);

-- financiamento
CREATE TABLE financiamento (
    id_pagamento INT PRIMARY KEY REFERENCES pagamento(id_pagamento) ON DELETE CASCADE,
    quantidade_parcela INT,
    valor_total_parcela NUMERIC,
    juros NUMERIC,
    garantia VARCHAR(255),
    data_inicio DATE,
    data_conclusao DATE,
    status_financiamento VARCHAR(50)
);

-- historico_pagamento_financiamento
CREATE TABLE historico_pagamento_financiamento (
    id_historico_pagamento SERIAL PRIMARY KEY,
    id_pagamento INT REFERENCES financiamento(id_pagamento) ON DELETE CASCADE,
    data_evento TIMESTAMP NOT NULL,
    descricao TEXT,
    status_antigo VARCHAR(50),
    status_novo VARCHAR(50)
);

-- parcela_individual
CREATE TABLE parcela_individual (
    id_parcela SERIAL PRIMARY KEY,
    id_pagamento INT REFERENCES financiamento(id_pagamento) ON DELETE CASCADE,
    valor_parcela NUMERIC NOT NULL,
    data_pagamento TIMESTAMP,
    status_parcela VARCHAR(50)
);

-- endereco
CREATE TABLE endereco (
    id_endereco SERIAL PRIMARY KEY,
    bairro VARCHAR(100),
    numero INT,
    complemento VARCHAR(100),
    cidade VARCHAR(100),
    rua VARCHAR(100),
    cep VARCHAR(20),
    estado VARCHAR(50),
    pais VARCHAR(50),
    tipo_endereco VARCHAR(50),
    status_endereco VARCHAR(50),
    id_entidade INT NOT NULL,
    tipo_entidade VARCHAR(50) NOT NULL
);

-- telefone
CREATE TABLE telefone (
    id_telefone SERIAL PRIMARY KEY,
    telefone BIGINT UNIQUE NOT NULL,
    tipo_telefone VARCHAR(50),
    id_entidade INT NOT NULL,
    tipo_entidade VARCHAR(50) NOT NULL
);

-- email
CREATE TABLE email (
    id_email SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    id_entidade INT NOT NULL,
    tipo_entidade VARCHAR(50) NOT NULL
);

-- imagem
CREATE TABLE imagem (
    id_imagem SERIAL PRIMARY KEY,
    descricao TEXT,
    ordem INT,
    imagem BYTEA
);

-- veiculo_imagem
CREATE TABLE veiculo_imagem (
    id_veiculo INT REFERENCES veiculo (id_veiculo) ON DELETE CASCADE,
    id_imagem INT REFERENCES imagem (id_imagem) ON DELETE CASCADE,
    PRIMARY KEY (id_veiculo, id_imagem)
);

-- acessorio
CREATE TABLE acessorio (
    id_acessorio SERIAL PRIMARY KEY,
    nome_acessorio VARCHAR(100) NOT NULL,
    tipo_acessorio VARCHAR(100),
    valor_acessorio NUMERIC
);

-- veiculo_acessorio
CREATE TABLE veiculo_acessorio (
    id_veiculo INT REFERENCES veiculo(id_veiculo) ON DELETE CASCADE,
    id_acessorio INT REFERENCES acessorio(id_acessorio) ON DELETE CASCADE,
    PRIMARY KEY (id_veiculo, id_acessorio)
);

-- acessorio_modelo
CREATE TABLE acessorio_modelo (
    id_modelo INT REFERENCES modelo(id_modelo) ON DELETE CASCADE,
    id_acessorio INT REFERENCES acessorio(id_acessorio) ON DELETE CASCADE,
    PRIMARY KEY (id_modelo, id_acessorio)
);

-- ficha_tecnica
CREATE TABLE ficha_tecnica (
    id_ficha_tecnica SERIAL PRIMARY KEY,
    id_modelo INT REFERENCES modelo(id_modelo) ON DELETE CASCADE,
    personalizacao TEXT,
    performance TEXT,
    design TEXT,
    seguranca TEXT,
    tecnologia TEXT,
    pdf BYTEA
);
