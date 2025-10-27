-- Atualizar telefone: mudar tipo de um número
UPDATE telefone
SET tipo_telefone = 'Fixo'
WHERE id_telefone = 1;

-- Atualizar modelo: alterar a potência do modelo 'Corolla Cross'
UPDATE modelo
SET potencia_modelo = '160cv'
WHERE nome_modelo = 'Corolla Cross';

-- Atualizar endereço: mudar o número do endereço no bairro Centro
UPDATE endereco
SET numero = 999
WHERE bairro = 'Centro' AND cidade = 'São Paulo';

-- Atualizar concessionária: renomear
UPDATE concessionaria
SET nome_concessionaria = 'Toyota Paulista Matriz'
WHERE id_concessionaria = 1;

-- Atualizar veículo: alterar valor de mercado
UPDATE veiculo
SET valor_mercado = 125000.00
WHERE id_veiculo = 1;

-- Atualizar acessório: aumentar valor do GPS Integrado
UPDATE acessorio
SET valor_acessorio = 1700.00
WHERE nome_acessorio = 'GPS Integrado';

-- Atualizar email: corrigir domínio
UPDATE email
SET email = 'cliente1@email.com'
WHERE id_email = 1;

-- Atualizar vendedor: mudar nome
UPDATE vendedor
SET nome_vendedor = 'Carlos Eduardo da Silva'
WHERE id_vendedor = 1;

-- Atualizar pessoa física: corrigir nome do cliente
UPDATE pessoa_fisica
SET nome = 'Ana Paula Oliveira'
WHERE id_cliente = 1;

-- Atualizar instituição financeira: renomear
UPDATE instituicao_financeira
SET nome_fantasia = 'Banco Toyota do Brasil'
WHERE id_instituicao = 1;

-- Atualizar pedido: mudar vendedor responsável
UPDATE pedido
SET data_registro = '2024-05-02 10:00:00'
WHERE data_registro = '2024-05-01 10:00:00';

-- Atualizar pagamento: mudar status
UPDATE pagamento
SET id_instituicao = 4
WHERE id_pagamento = 3;

-- Atualizar financiamento: mudar status
UPDATE financiamento
SET status_financiamento = 'Encerrado'
WHERE id_pagamento = 1;

-- Atualizar contrato: mudar status do contrato
UPDATE contrato
SET status_contrato = 'Cancelado'
WHERE id_contrato = 3;

-- Atualizar ficha técnica: mudar tecnologia do modelo 1
UPDATE ficha_tecnica
SET tecnologia = 'Autônoma'
WHERE id_modelo = 1;