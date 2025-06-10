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
VALUES (6, 'contato@concessionaria6.com', 1, 'CONCESSIONARIA');

-- Concessionária - 2
INSERT INTO CONCESSIONARIA (id_concessionaria, nome_concessionaria) 
VALUES (2, 'Concessionária 2');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (7, 'contato@concessionaria7.com', 2, 'CONCESSIONARIA');

-- Concessionária - 3
INSERT INTO CONCESSIONARIA (id_concessionaria, nome_concessionaria) 
VALUES (3, 'Concessionária 3');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (8, 'contato@concessionaria8.com', 3, 'CONCESSIONARIA');

-- Concessionária - 4
INSERT INTO CONCESSIONARIA (id_concessionaria, nome_concessionaria) 
VALUES (4, 'Concessionária 4');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (9, 'contato@concessionaria9.com', 4, 'CONCESSIONARIA');

-- Concessionária - 5
INSERT INTO CONCESSIONARIA (id_concessionaria, nome_concessionaria) 
VALUES (5, 'Concessionária 5');
INSERT INTO EMAIL (id_email, email, id_entidade, tipo_entidade)
VALUES (10, 'contato@concessionaria10.com', 5, 'CONCESSIONARIA');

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

-- Pedidos - 1 a 5
INSERT INTO PEDIDO (id_pedido, id_cliente, id_concessionaria, data_registro, status_pedido) VALUES
(1, 1, 1, '2024-05-01 10:00:00', 'Em análise'),
(2, 1, 1, '2024-05-02 11:30:00', 'Aprovado'),
(3, 2, 2, '2024-05-03 14:20:00', 'Em produção'),
(4, 3, 3, '2024-05-04 09:15:00', 'Entregue'),
(5, 4, 1, '2024-05-05 16:45:00', 'Cancelado');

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
INSERT INTO CONTRATO (id_contrato, id_concessionaria, id_pedido, forma_pagamento, status_contrato, numero_contrato, data_inicio, data_termino, valor_total, data_assinatura, assinatura)
VALUES (1, 1, 1, 'A_VISTA', 'Ativo', 1001, '2024-01-01', '2025-01-01', 51000, '2024-01-01 11:00:00', 'Assinatura 1');
