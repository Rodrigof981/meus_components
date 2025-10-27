SELECT * FROM cliente ORDER BY id_cliente ASC;

SELECT * FROM contrato WHERE valor_total > 45000;

SELECT * FROM endereco WHERE estado = 'SP' ORDER BY cidade ASC;

SELECT * FROM endereco WHERE pais = 'Brasil' ORDER BY rua ASC;

SELECT * FROM cliente ORDER BY id_cliente DESC;

SELECT * FROM pedido WHERE id_concessionaria = 1 ORDER BY id_cliente ASC;

SELECT data_evento FROM historico_pedido ORDER BY id_pedido DESC;

SELECT * FROM financiamento ORDER BY id_pagamento ASC;

SELECT * FROM email ORDER BY email ASC;

SELECT versao_modelo, nome_modelo, tipo_modelo FROM modelo ORDER BY nome_modelo ASC;

SELECT * FROM veiculo WHERE cor = 'Azul' ORDER BY id_veiculo ASC;

SELECT imagem, descricao FROM imagem ORDER BY id_imagem ASC;

SELECT * FROM acessorio ORDER BY nome_acessorio ASC;

SELECT * FROM ficha_tecnica ORDER BY id_modelo DESC;

SELECT design, performance, personalizacao, pdf FROM ficha_tecnica ORDER BY design ASC;

SELECT * FROM concessionaria ORDER BY nome_concessionaria ASC;

SELECT * FROM vendedor ORDER BY id_vendedor ASC;

SELECT nome_vendedor, cpf_vendedor FROM vendedor ORDER BY nome_vendedor ASC;

SELECT * FROM historico_pedido ORDER BY id_historico_pedido ASC;

SELECT data_evento, descricao FROM historico_pedido ORDER BY data_evento DESC;

SELECT * FROM historico_contrato ORDER BY id_historico_contrato ASC;

SELECT data_evento, descricao FROM historico_contrato ORDER BY data_evento DESC;