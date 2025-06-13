-- Carrega a imagem e retorna um OID (identificador de objeto)
BEGIN;

-- Veículo 1 - Vermelho
INSERT INTO IMAGEM (id_imagem, imagem, descricao, ordem)
VALUES (1, lo_get(lo_import('/caminho/Carro Vermelho.png')), 'Veículo vermelho', 1);

-- Veículo 2 - Azul
INSERT INTO IMAGEM (id_imagem, imagem, descricao, ordem)
VALUES (2, lo_get(lo_import('/caminho/Carro Azul.webp')), 'Veículo azul', 1);

-- Veículo 3 - Branco
INSERT INTO IMAGEM (id_imagem, imagem, descricao, ordem)
VALUES (3, lo_get(lo_import('/caminho/Carro Branco.png')), 'Veículo branco', 1);

-- Veículo 4 - Preto
INSERT INTO IMAGEM (id_imagem, imagem, descricao, ordem)
VALUES (4, lo_get(lo_import('/caminho/Carro Preto.jpg')), 'Veículo preto', 1);

-- Veículo 5 - Prata
INSERT INTO IMAGEM (id_imagem, imagem, descricao, ordem)
VALUES (5, lo_get(lo_import('/caminho/Carro Prata.png')), 'Veículo prata', 1);

COMMIT;


INSERT INTO VEICULO_IMAGEM (id_veiculo, id_imagem) VALUES
(1, 1),  -- Veículo vermelho
(2, 2),  -- Veículo azul
(3, 3),  -- Veículo branco
(4, 4),  -- Veículo preto
(5, 5);  -- Veículo prata


-- Teste se funcionou
SELECT v.id_veiculo, i.descricao
FROM VEICULO_IMAGEM vi
JOIN IMAGEM i ON vi.id_imagem = i.id_imagem
JOIN VEICULO v ON v.id_veiculo = vi.id_veiculo;
