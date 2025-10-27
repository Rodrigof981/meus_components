-- Acessório - 1
INSERT INTO ACESSORIO (id_acessorio, nome_acessorio, tipo_acessorio, valor_acessorio)
VALUES (1, 'Acessório 1', 'Tipo 1', 1500.00);

-- Acessório - 2
INSERT INTO ACESSORIO (id_acessorio, nome_acessorio, tipo_acessorio, valor_acessorio)
VALUES (2, 'Acessório 2', 'Tipo 2', 2000.00);

-- Acessório - 3
INSERT INTO ACESSORIO (id_acessorio, nome_acessorio, tipo_acessorio, valor_acessorio)
VALUES (3, 'Acessório 3', 'Tipo 3', 2500.00);

-- Acessório - 4
INSERT INTO ACESSORIO (id_acessorio, nome_acessorio, tipo_acessorio, valor_acessorio)
VALUES (4, 'Acessório 4', 'Tipo 4', 1800.00);

-- Acessório - 5
INSERT INTO ACESSORIO (id_acessorio, nome_acessorio, tipo_acessorio, valor_acessorio)
VALUES (5, 'Acessório 5', 'Tipo 5', 3000.00);

-- Modelo - 1
INSERT INTO MODELO (id_modelo, versao_modelo, potencia_modelo, tipo_modelo, nome_modelo) 
VALUES (1, 'Versão 1', 'Potência 1', 'Tipo 1', 'Modelo 1');

-- Modelo - 2
INSERT INTO MODELO (id_modelo, versao_modelo, potencia_modelo, tipo_modelo, nome_modelo) 
VALUES (2, 'Versão 2', 'Potência 2', 'Tipo 2', 'Modelo 2');

-- Modelo - 3
INSERT INTO MODELO (id_modelo, versao_modelo, potencia_modelo, tipo_modelo, nome_modelo) 
VALUES (3, 'Versão 3', 'Potência 3', 'Tipo 3', 'Modelo 3');

-- Modelo - 4
INSERT INTO MODELO (id_modelo, versao_modelo, potencia_modelo, tipo_modelo, nome_modelo) 
VALUES (4, 'Versão 4', 'Potência 4', 'Tipo 4', 'Modelo 4');

-- Modelo - 5
INSERT INTO MODELO (id_modelo, versao_modelo, potencia_modelo, tipo_modelo, nome_modelo) 
VALUES (5, 'Versão 5', 'Potência 5', 'Tipo 5', 'Modelo 5');

-- Associativa entre Acessório e Modelo - 1
INSERT INTO ACESSORIO_MODELO (id_modelo, id_acessorio)
VALUES (1, 1);

-- Associativa entre Acessório e Modelo - 2
INSERT INTO ACESSORIO_MODELO (id_modelo, id_acessorio)
VALUES (2, 2);

-- Associativa entre Acessório e Modelo - 3
INSERT INTO ACESSORIO_MODELO (id_modelo, id_acessorio)
VALUES (3, 3);

-- Associativa entre Acessório e Modelo - 4
INSERT INTO ACESSORIO_MODELO (id_modelo, id_acessorio)
VALUES (4, 4);

-- Associativa entre Acessório e Modelo - 5
INSERT INTO ACESSORIO_MODELO (id_modelo, id_acessorio)
VALUES (5, 5);

-- Ficha técnica - 1
INSERT INTO FICHA_TECNICA (id_ficha_tecnica, id_modelo, personalizacao, performance, design, seguranca, tecnologia, pdf)
VALUES (1, 1, 'Pers 1', 'Perf 1', 'Design 1', 'Segurança 1', 'Tec 1', NULL);

-- Ficha técnica - 2
INSERT INTO FICHA_TECNICA (id_ficha_tecnica, id_modelo, personalizacao, performance, design, seguranca, tecnologia, pdf)
VALUES (2, 2, 'Pers 2', 'Perf 2', 'Design 2', 'Segurança 2', 'Tec 2', NULL);

-- Ficha técnica - 3
INSERT INTO FICHA_TECNICA (id_ficha_tecnica, id_modelo, personalizacao, performance, design, seguranca, tecnologia, pdf)
VALUES (3, 3, 'Pers 3', 'Perf 3', 'Design 3', 'Segurança 3', 'Tec 3', NULL);

-- Ficha técnica - 4
INSERT INTO FICHA_TECNICA (id_ficha_tecnica, id_modelo, personalizacao, performance, design, seguranca, tecnologia, pdf)
VALUES (4, 4, 'Pers 4', 'Perf 4', 'Design 4', 'Segurança 4', 'Tec 4', NULL);

-- Ficha técnica - 5
INSERT INTO FICHA_TECNICA (id_ficha_tecnica, id_modelo, personalizacao, performance, design, seguranca, tecnologia, pdf)
VALUES (5, 5, 'Pers 5', 'Perf 5', 'Design 5', 'Segurança 5', 'Tec 5', NULL);

-- Cliente - Pessoa Física - 1
INSERT INTO CLIENTE (id_cliente) VALUES (1);
INSERT INTO PESSOA_FISICA (id_cliente, nome, data_nascimento, cpf) 
VALUES (1, 'Cliente PF 1', '1991-01-01', '000.000.000-01');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (11, 'cliente1pf@exemplo.com', 1, 'PESSOA_FISICA');

-- Cliente - Pessoa Física - 2
INSERT INTO CLIENTE (id_cliente) VALUES (2);
INSERT INTO PESSOA_FISICA (id_cliente, nome, data_nascimento, cpf) 
VALUES (2, 'Cliente PF 2', '1992-02-02', '000.000.000-02');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (12, 'cliente2pf@exemplo.com', 2, 'PESSOA_FISICA');

-- Cliente - Pessoa Física - 3
INSERT INTO CLIENTE (id_cliente) VALUES (3);
INSERT INTO PESSOA_FISICA (id_cliente, nome, data_nascimento, cpf) 
VALUES (3, 'Cliente PF 3', '1993-03-03', '000.000.000-03');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (13, 'cliente3pf@exemplo.com', 3, 'PESSOA_FISICA');

-- Cliente - Pessoa Jurídica - 4
INSERT INTO CLIENTE (id_cliente) VALUES (4);
INSERT INTO PESSOA_JURIDICA (id_cliente, nome_fantasia, razao_social, cnpj) 
VALUES (4, 'Empresa 4', 'Razão Social 4', '00.000.000/0004-00');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (14, 'empresa4pf@exemplo.com', 4, 'PESSOA_JURIDICA');

-- Cliente - Pessoa Jurídica - 5
INSERT INTO CLIENTE (id_cliente) VALUES (5);
INSERT INTO PESSOA_JURIDICA (id_cliente, nome_fantasia, razao_social, cnpj) 
VALUES (5, 'Empresa 5', 'Razão Social 5', '00.000.000/0005-00');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (15, 'empresa5pf@exemplo.com', 5, 'PESSOA_JURIDICA');

-- Concessionária - 1
INSERT INTO CONCESSIONARIA (id_concessionaria, nome_concessionaria) 
VALUES (1, 'Concessionária 1');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (6, 'contato@concessionaria1.com', 1, 'CONCESSIONARIA');

-- Concessionária - 2
INSERT INTO CONCESSIONARIA (id_concessionaria, nome_concessionaria) 
VALUES (2, 'Concessionária 2');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (7, 'contato@concessionaria2.com', 2, 'CONCESSIONARIA');

-- Concessionária - 3
INSERT INTO CONCESSIONARIA (id_concessionaria, nome_concessionaria) 
VALUES (3, 'Concessionária 3');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (8, 'contato@concessionaria3.com', 3, 'CONCESSIONARIA');

-- Concessionária - 4
INSERT INTO CONCESSIONARIA (id_concessionaria, nome_concessionaria) 
VALUES (4, 'Concessionária 4');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (9, 'contato@concessionaria4.com', 4, 'CONCESSIONARIA');

-- Concessionária - 5
INSERT INTO CONCESSIONARIA (id_concessionaria, nome_concessionaria) 
VALUES (5, 'Concessionária 5');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (10, 'contato@concessionaria5.com', 5, 'CONCESSIONARIA');

-- Vendedor - 1
INSERT INTO VENDEDOR (id_vendedor, id_concessionaria, nome_vendedor, cpf_vendedor) 
VALUES (1, 1, 'Vendedor 1', '111.111.111-01');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (1, 'vendedor1@exemplo.com', 1, 'VENDEDOR');

-- Vendedor - 2
INSERT INTO VENDEDOR (id_vendedor, id_concessionaria, nome_vendedor, cpf_vendedor) 
VALUES (2, 2, 'Vendedor 2', '111.111.111-02');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (2, 'vendedor2@exemplo.com', 2, 'VENDEDOR');

-- Vendedor - 3
INSERT INTO VENDEDOR (id_vendedor, id_concessionaria, nome_vendedor, cpf_vendedor) 
VALUES (3, 3, 'Vendedor 3', '111.111.111-03');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (3, 'vendedor3@exemplo.com', 3, 'VENDEDOR');

-- Vendedor - 4
INSERT INTO VENDEDOR (id_vendedor, id_concessionaria, nome_vendedor, cpf_vendedor) 
VALUES (4, 4, 'Vendedor 4', '111.111.111-04');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (4, 'vendedor4@exemplo.com', 4, 'VENDEDOR');

-- Vendedor - 5
INSERT INTO VENDEDOR (id_vendedor, id_concessionaria, nome_vendedor, cpf_vendedor) 
VALUES (5, 5, 'Vendedor 5', '111.111.111-05');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (5, 'vendedor5@exemplo.com', 5, 'VENDEDOR');

-- Veículo - 1
INSERT INTO VEICULO (id_veiculo, id_modelo, ano, cor, valor_mercado, chassi, descricao)
VALUES (1, 1, 2021, 'Prata', 50000.00, 'CHASSI1XYZ', 'Descrição 1');

-- Veículo - 2
INSERT INTO VEICULO (id_veiculo, id_modelo, ano, cor, valor_mercado, chassi, descricao)
VALUES (2, 2, 2022, 'Preto', 60000.00, 'CHASSI2XYZ', 'Descrição 2');

-- Veículo - 3
INSERT INTO VEICULO (id_veiculo, id_modelo, ano, cor, valor_mercado, chassi, descricao)
VALUES (3, 3, 2023, 'Branco', 70000.00, 'CHASSI3XYZ', 'Descrição 3');

-- Veículo - 4
INSERT INTO VEICULO (id_veiculo, id_modelo, ano, cor, valor_mercado, chassi, descricao)
VALUES (4, 4, 2020, 'Azul', 45000.00, 'CHASSI4XYZ', 'Descrição 4');

-- Veículo - 5
INSERT INTO VEICULO (id_veiculo, id_modelo, ano, cor, valor_mercado, chassi, descricao)
VALUES (5, 5, 2021, 'Vermelho', 55000.00, 'CHASSI5XYZ', 'Descrição 5');

-- Associativa entre Veículo e Acessório - 1 a 5
INSERT INTO VEICULO_ACESSORIO (id_veiculo, id_acessorio) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

-- Pedidos - 1 a 5
INSERT INTO PEDIDO (id_pedido, id_cliente, id_veiculo, id_concessionaria, data_registro, status_pedido) VALUES
(1, 1, 1, 1, '2024-05-01 10:00:00', 'Em análise'),
(2, 1, 1, 2, '2024-05-02 11:30:00', 'Aprovado'),
(3, 2, 2, 3, '2024-05-03 14:20:00', 'Em produção'),
(4, 3, 3, 4, '2024-05-04 09:15:00', 'Entregue'),
(5, 4, 1, 5, '2024-05-05 16:45:00', 'Em produção');

-- Associativa entre Vendedores e Pedidos - 1 a 5
INSERT INTO PEDIDO_VENDEDOR (id_pedido, id_vendedor) VALUES
(1, 1),
(2, 2),
(3, 1),
(4, 3),
(5, 2);

-- Histórico de pedidos - 1 a 5
INSERT INTO HISTORICO_PEDIDO (id_historico_pedido, id_pedido, data_evento, descricao, status_antigo, status_novo) VALUES
(1, 1, '2024-05-01 10:05:00', 'Pedido criado', NULL, 'Em análise'),
(2, 2, '2024-05-02 11:35:00', 'Pedido aprovado', 'Em análise', 'Aprovado'),
(3, 3, '2024-05-03 14:25:00', 'Início da produção', 'Aprovado', 'Em produção'),
(4, 4, '2024-05-04 09:20:00', 'Pedido entregue', 'Em produção', 'Entregue'),
(5, 5, '2024-05-05 16:50:00', 'Pedido cancelado', 'Em análise', 'Cancelado');

-- Contrato - 1
INSERT INTO CONTRATO (id_contrato, id_concessionaria, id_pedido, tipo_pagamento, status_contrato, numero_contrato, data_inicio, data_termino, valor_total, data_assinatura, assinatura)
VALUES (1, 1, 1, 'A_VISTA', 'Ativo', 1001, '2024-01-01', '2025-01-01', 51000, '2024-01-01 11:00:00', 'Assinatura 1');

-- Contrato - 2
INSERT INTO CONTRATO (id_contrato, id_concessionaria, id_pedido,
                      tipo_pagamento, status_contrato, numero_contrato,
                      data_inicio, data_termino, valor_total,
                      data_assinatura, assinatura)
VALUES (2, 2, 3, 'FINANCIAMENTO', 'Ativo', 1002,
        '2024-02-15', '2025-02-15', 70000,
        '2024-02-15 09:30:00', 'Assinatura 2');

-- Contrato - 3
INSERT INTO CONTRATO (id_contrato, id_concessionaria, id_pedido,
                      tipo_pagamento, status_contrato, numero_contrato,
                      data_inicio, data_termino, valor_total,
                      data_assinatura, assinatura)
VALUES (3, 3, 4, 'A_VISTA', 'Ativo', 1003,
        '2024-03-20', '2025-03-20', 45000,
        '2024-03-20 14:45:00', 'Assinatura 3');

-- Contrato - 4
INSERT INTO CONTRATO (id_contrato, id_concessionaria, id_pedido,
                      tipo_pagamento, status_contrato, numero_contrato,
                      data_inicio, data_termino, valor_total,
                      data_assinatura, assinatura)
VALUES (4, 4, 2, 'A_VISTA', 'Inativo', 1004,
        '2025-04-05', '2025-04-30', 45000,
        '2025-02-13 10:56:00', 'Assinatura 4');

-- Contrato - 5
INSERT INTO CONTRATO (id_contrato, id_concessionaria, id_pedido,
                      tipo_pagamento, status_contrato, numero_contrato,
                      data_inicio, data_termino, valor_total,
                      data_assinatura, assinatura)
VALUES (5, 5, 5, 'A_VISTA', 'Inativo', 1005,
        '2024-03-20', '2025-03-20', 45000,
        '2024-03-20 14:45:00', 'Assinatura 5');

-- Histórico contrato - 1 a 5
INSERT INTO HISTORICO_CONTRATO (id_historico_contrato, id_contrato,
                                data_evento, descricao,
                                status_antigo, status_novo) VALUES
(1, 1, '2024-05-01 10:05:00', NULL, 'Contrato criado criado', 'Contrato esperando assinatura'),
(2, 2, '2024-05-02 11:35:00', NULL, 'Contrato esperando assinatura', 'Contrato assinado pelo cliente.'),
(3, 3, '2024-05-03 14:25:00', NULL, 'Contrato assinado pelo cliente.', 'Aguardando aprovação'),
(4, 4, '2024-05-04 09:20:00', NULL, 'Aguardando aprovação', 'Em análise'),
(5, 5, '2024-05-05 16:50:00', NULL, 'Em análise', 'Aprovado');

-- Instituição financeira - 1
INSERT INTO INSTITUICAO_FINANCEIRA (id_instituicao, nome_fantasia)
VALUES (1, 'Banco Toyota');

-- Instituição financeira - 2
INSERT INTO INSTITUICAO_FINANCEIRA (id_instituicao, nome_fantasia)
VALUES (2, 'Financeira Rápida');

-- Instituição financeira - 3
INSERT INTO INSTITUICAO_FINANCEIRA (id_instituicao, nome_fantasia)
VALUES (3, 'Crédito Fácil S/A');

-- Instituição financeira - 4
INSERT INTO INSTITUICAO_FINANCEIRA (id_instituicao, nome_fantasia)
VALUES (4, 'Santander');

-- Instituição financeira - 5
INSERT INTO INSTITUICAO_FINANCEIRA (id_instituicao, nome_fantasia)
VALUES (5, 'Inter');

-- Pagamento - À vista - 1
INSERT INTO PAGAMENTO (id_pagamento, id_instituicao, id_pedido, tipo_pagamento) VALUES (1, 1, 1, 'avista');
INSERT INTO A_VISTA (id_pagamento, desconto, status_a_vista) VALUES (1, 500.0, 'Pago');
INSERT INTO HISTORICO_PAGAMENTO_VISTA (id_historico_pagamento, id_pagamento, data_evento, descricao, status_antigo, status_novo)
VALUES (1, 1, '2024-01-02 14:00:00', 'Desc 2', 'Pendente', 'Pago');

-- Pagamento - À vista - 2
INSERT INTO PAGAMENTO (id_pagamento, id_instituicao, id_pedido, tipo_pagamento)
VALUES (2, 2, 2, 'avista');
INSERT INTO A_VISTA (id_pagamento, desconto, status_a_vista)
VALUES (2, 700.0, 'Pendente');
INSERT INTO HISTORICO_PAGAMENTO_VISTA
(id_historico_pagamento, id_pagamento, data_evento,
 descricao, status_antigo, status_novo)
VALUES
  (2, 2, '2024-03-22 11:30:00',
   'Pagamento confirmado pelo banco.', 'Pendente', 'Pago');

-- Pagamento - Financiamento - 1
INSERT INTO PAGAMENTO (id_pagamento, id_instituicao, id_pedido, tipo_pagamento) VALUES (3, 3, 3, 'financiamento');
INSERT INTO FINANCIAMENTO (id_pagamento, quantidade_parcela, valor_total_parcela, juros, garantia, data_inicio, data_conclusao, status_financiamento)
VALUES (3, 12, 60000.0, 0.05, 'Carro', '2024-01-01', '2025-01-01', 'Em andamento');
INSERT INTO PARCELA_INDIVIDUAL (id_parcela, id_pagamento, valor_parcela, data_pagamento, status_parcela)
VALUES (3, 3, 5000.0, '2024-02-01 10:00:00', 'Pendente');
INSERT INTO HISTORICO_PAGAMENTO_FINANCIAMENTO 
(id_historico_pagamento, id_pagamento, data_evento, descricao, status_antigo, status_novo) VALUES
(3, 3, '2024-02-05 12:00:00', 'Parcela 1 paga', 'Pendente', 'Pago'),
(4, 3, '2024-03-05 12:00:00', 'Parcela 2 pendente', 'Pago', 'Pendente');

-- Pagamento - Financiamento - 2
INSERT INTO PAGAMENTO (id_pagamento, id_instituicao, id_pedido, tipo_pagamento)
VALUES (4, 1, 4, 'financiamento');
INSERT INTO FINANCIAMENTO (id_pagamento, quantidade_parcela, valor_total_parcela,
                           juros, garantia, data_inicio, data_conclusao,
                           status_financiamento)
VALUES (4, 24, 72000.0, 0.06, 'Veículo', '2024-02-15', '2026-02-15',
        'Em andamento');
INSERT INTO PARCELA_INDIVIDUAL (id_parcela, id_pagamento, valor_parcela,
                                data_pagamento, status_parcela)
VALUES (2, 4, 3000.0, '2024-03-15 10:00:00', 'Pendente');
INSERT INTO HISTORICO_PAGAMENTO_FINANCIAMENTO
(id_historico_pagamento, id_pagamento, data_evento,
 descricao, status_antigo, status_novo)
VALUES
  (5, 4, '2024-03-15 12:00:00', 'Parcela 1 paga',      'Pendente', 'Pago'),
  (6, 4, '2024-04-15 12:00:00', 'Parcela 2 pendente',  'Pago',     'Pendente');

-- Telefone - Pessoa Física - 1
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (1, 11999990001, 'Celular', 1, 'PESSOA_FISICA');

-- Telefone - Pessoa Física - 2
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (2, 11999990002, 'Residencial', 2, 'PESSOA_FISICA');

-- Telefone - Pessoa Física - 3
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (3, 11999990003, 'Celular', 3, 'PESSOA_FISICA');

-- Telefone - Pessoa Física - 4
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (4, 11944440002, 'Residencial', 4, 'PESSOA_FISICA');

-- Telefone - Pessoa Física - 5
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (5, 11991110003, 'Celular', 5, 'PESSOA_FISICA');

-- Telefone - Pessoa Jurídica - 1
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (6, 1133330004, 'Comercial', 4, 'PESSOA_JURIDICA');

-- Telefone - Pessoa Jurídica - 2
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (7, 1133330005, 'Comercial', 5, 'PESSOA_JURIDICA');

-- Telefone - Pessoa Jurídica - 3
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (8, 1333330004, 'Comercial', 2, 'PESSOA_JURIDICA');

-- Telefone - Pessoa Jurídica - 4
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (9, 55133330005, 'Comercial', 3, 'PESSOA_JURIDICA');

-- Telefone - Pessoa Jurídica - 5
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (10, 5515464330005, 'Comercial', 3, 'PESSOA_JURIDICA');

-- Telefone - Concessionária - 1
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (26, 1130001001, 'Comercial', 1, 'CONCESSIONARIA');

-- Telefone - Concessionária - 2
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (27, 1130001002, 'Comercial', 2, 'CONCESSIONARIA');

-- Telefone - Concessionária - 3
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (28, 1130001003, 'Comercial', 3, 'CONCESSIONARIA');

-- Telefone - Concessionária - 4
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (29, 1130001004, 'Comercial', 4, 'CONCESSIONARIA');

-- Telefone - Concessionária - 5
INSERT INTO TELEFONE (id_telefone, telefone, tipo_telefone, id_entidade, tipo_entidade)
VALUES (30, 1130001005, 'Comercial', 5, 'CONCESSIONARIA');

-- Endereço - Pessoa Física - 1
INSERT INTO ENDERECO (id_endereco, bairro, numero, complemento, cidade, rua, cep, estado, pais, tipo_endereco, status_endereco, id_entidade, tipo_entidade)
VALUES (1, 'Centro', 101, 'Apto 1', 'São Paulo', 'Rua A', '01000-000', 'SP', 'Brasil', 'Residencial', 'Ativo', 1, 'PESSOA_FISICA');

-- Endereço - Pessoa Física - 2
INSERT INTO ENDERECO (id_endereco, bairro, numero, complemento, cidade, rua, cep, estado, pais, tipo_endereco, status_endereco, id_entidade, tipo_entidade)
VALUES (2, 'Bela Vista', 202, NULL, 'São Paulo', 'Rua B', '01001-001', 'SP', 'Brasil', 'Residencial', 'Ativo', 2, 'PESSOA_FISICA');

-- Endereço - Pessoa Física - 3
INSERT INTO ENDERECO (id_endereco, bairro, numero, complemento, cidade, rua, cep, estado, pais, tipo_endereco, status_endereco, id_entidade, tipo_entidade)
VALUES (3, 'Moema', 303, 'Bloco C', 'São Paulo', 'Rua C', '01002-002', 'SP', 'Brasil', 'Residencial', 'Ativo', 3, 'PESSOA_FISICA');

-- Endereço - Pessoa Jurídica - 1
INSERT INTO ENDERECO (id_endereco, bairro, numero, complemento, cidade, rua, cep, estado, pais, tipo_endereco, status_endereco, id_entidade, tipo_entidade)
VALUES (4, 'Centro', 1000, 'Sala 10', 'Campinas', 'Av. Empresarial', '13000-000', 'SP', 'Brasil', 'Comercial', 'Ativo', 4, 'PESSOA_JURIDICA');

-- Endereço - Pessoa Jurídica - 2
INSERT INTO ENDERECO (id_endereco, bairro, numero, complemento, cidade, rua, cep, estado, pais, tipo_endereco, status_endereco, id_entidade, tipo_entidade)
VALUES (5, 'Jardins', 2000, NULL, 'Campinas', 'Rua Industrial', '13001-001', 'SP', 'Brasil', 'Comercial', 'Ativo', 5, 'PESSOA_JURIDICA');

-- Endereço - Concessionária - 1
INSERT INTO ENDERECO (id_endereco, bairro, numero, complemento, cidade, rua, cep, estado, pais, tipo_endereco, status_endereco, id_entidade, tipo_entidade)
VALUES (6, 'Vila Nova', 111, NULL, 'São Paulo', 'Rua X', '05000-000', 'SP', 'Brasil', 'Comercial', 'Ativo', 1, 'CONCESSIONARIA');

-- Endereço - Concessionária - 2
INSERT INTO ENDERECO (id_endereco, bairro, numero, complemento, cidade, rua, cep, estado, pais, tipo_endereco, status_endereco, id_entidade, tipo_entidade)
VALUES (7, 'Aclimação', 222, 'Piso 1', 'São Paulo', 'Rua Y', '05001-001', 'SP', 'Brasil', 'Comercial', 'Ativo', 2, 'CONCESSIONARIA');

-- Endereço - Concessionária - 3
INSERT INTO ENDERECO (id_endereco, bairro, numero, complemento, cidade, rua, cep, estado, pais, tipo_endereco, status_endereco, id_entidade, tipo_entidade)
VALUES (8, 'Liberdade', 333, NULL, 'São Paulo', 'Rua Z', '05002-002', 'SP', 'Brasil', 'Comercial', 'Ativo', 3, 'CONCESSIONARIA');

-- Endereço - Concessionária - 4
INSERT INTO ENDERECO (id_endereco, bairro, numero, complemento, cidade, rua, cep, estado, pais, tipo_endereco, status_endereco, id_entidade, tipo_entidade)
VALUES (9, 'Santana', 444, NULL, 'Guarulhos', 'Av. Norte', '07000-000', 'SP', 'Brasil', 'Comercial', 'Ativo', 4, 'CONCESSIONARIA');

-- Endereço - Concessionária - 5
INSERT INTO ENDERECO (id_endereco, bairro, numero, complemento, cidade, rua, cep, estado, pais, tipo_endereco, status_endereco, id_entidade, tipo_entidade)
VALUES (10, 'Pirituba', 555, NULL, 'São Paulo', 'Av. Oeste', '07001-001', 'SP', 'Brasil', 'Comercial', 'Ativo', 5, 'CONCESSIONARIA');

-- Imagem - Vermelho - 1
INSERT INTO IMAGEM (descricao, ordem, imagem)
VALUES (
  'Veículo vermelho',
  1,
  decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR4nGNgYAAAAAMAASsJTYQAAAAASUVORK5CYII=',
    'base64'
  )
);

-- Imagem - Azul - 2
INSERT INTO IMAGEM (descricao, ordem, imagem)
VALUES (
  'Veículo azul',
  2,
  decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR4nGNgYAAAAAMAASsJTYQAAAAASUVORK5CYII=',
    'base64'
  )
);

-- Imagem - Branco - 3
INSERT INTO IMAGEM (descricao, ordem, imagem)
VALUES (
  'Veículo branco',
  2,
  decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR4nGNgYAAAAAMAASsJTYQAAAAASUVORK5CYII=',
    'base64'
  )
);

-- Imagem - Preto - 4
INSERT INTO IMAGEM (descricao, ordem, imagem)
VALUES (
  'Veículo preto',
  3,
  decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR4nGNgYAAAAAMAASsJTYQAAAAASUVORK5CYII=',
    'base64'
  )
);

-- Imagem - Prata - 5
INSERT INTO IMAGEM (descricao, ordem, imagem)
VALUES (
  'Veículo prata',
  1,
  decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR4nGNgYAAAAAMAASsJTYQAAAAASUVORK5CYII=',
    'base64'
  )
);

-- Associativa entre Veículo e Imagem - 1 a 5
INSERT INTO VEICULO_IMAGEM (id_veiculo, id_imagem) VALUES
(1, 1),  -- Veículo vermelho
(2, 2),  -- Veículo azul
(3, 3),  -- Veículo branco
(4, 4),  -- Veículo preto
(5, 5);  -- Veículo prata