```mermaid
---
id: 4dc129a2-13ca-4d35-8a4e-f8701cc780ef
---

erDiagram
    CLIENTE ||--|| PESSOA_FISICA : é
    CLIENTE ||--|| PESSOA_JURIDICA : é
    CLIENTE ||--o{ PEDIDO : tem
    CLIENTE ||--|| PAGAMENTO : depende
    CLIENTE ||--|{ TELEFONE : tem
    CLIENTE ||--|{ EMAIL : tem
    CLIENTE ||--|{ ENDERECO : tem

    PEDIDO ||--|{ HISTORICO_PEDIDO : tem
    PEDIDO }|--|{ PEDIDO_VENDEDOR : tem
    PEDIDO_VENDEDOR }|..|{ VENDEDOR : tem
    PEDIDO ||--|| VEICULO : tem
    PEDIDO ||--|| CONTRATO : tem
    CONTRATO ||--|{ HISTORICO_CONTRATO : tem
    PEDIDO }|--|| CONCESSIONARIA : tem
    PEDIDO ||--|| PAGAMENTO : tem

    PAGAMENTO ||--|| FINANCIAMENTO : é
    PAGAMENTO ||--|| A_VISTA : é

    A_VISTA ||--|{ HISTORICO_PAGAMENTO_VISTA : tem
    A_VISTA || -- || INSTITUICAO_FINANCEIRA : depende

    FINANCIAMENTO ||--|| INSTITUICAO_FINANCEIRA : depende
    FINANCIAMENTO ||--|{ PARCELA_INDIVIDUAL : compõe
    FINANCIAMENTO ||--|{ HISTORICO_PAGAMENTO_FINANCIAMENTO : tem

    INSTITUICAO_FINANCEIRA ||--|{ TELEFONE : tem
    INSTITUICAO_FINANCEIRA ||--|{ EMAIL : tem
    INSTITUICAO_FINANCEIRA ||--|{ ENDERECO : tem

    VEICULO }|--|| MODELO : tem
    VEICULO }|--|{ VEICULO_IMAGEM : tem
    VEICULO_IMAGEM }|--|{ IMAGEM : tem
    VEICULO }|--|{ VEICULO_ACESSORIO : equipa
    VEICULO_ACESSORIO }|--|{ ACESSORIO : equipa

    ACESSORIO }|--|{ ACESSORIO_MODELO : compatível
    ACESSORIO_MODELO }|--|{ MODELO : compatível
    ACESSORIO ||--|{ ENDERECO : tem
    MODELO ||--|| FICHA_TECNICA : possui

    CONCESSIONARIA ||--|{ VENDEDOR : tem
    CONCESSIONARIA ||--|{ TELEFONE : tem
    CONCESSIONARIA ||--|{ EMAIL : tem
    CONCESSIONARIA ||--|{ ENDERECO : tem

    VENDEDOR ||--|{ TELEFONE : tem
    VENDEDOR ||--|{ EMAIL : tem

    CLIENTE {
        int id_cliente PK
    }
    PESSOA_FISICA {
        int id_cliente PK,FK
        string nome
        date data_nascimento
        string cpf
    }
    PESSOA_JURIDICA {
        int id_cliente PK,FK
        string nome_fantasia
        string razao_social
        string cnpj
    }
    PEDIDO {
        int id_pedido PK
        int id_cliente FK
        int id_concessionaria FK
        timestamp data_registro
        string status
    }
    PEDIDO_VENDEDOR {
        int id_pedido FK
        int id_vendedor FK
    }
    HISTORICO_PEDIDO {
        int id_historico_pedido PK
        int id_pedido FK
        timestamp data_evento
        string descricao
        string status_antigo
        string status_novo
    }
    CONCESSIONARIA {
        int id_concessionaria PK
        string nome_concessionaria
    }
    CONTRATO {
        int id_contrato PK
        int id_concessionaria FK
        int id_pedido FK
        string forma_pagamento
        string status
        int numero_contrato
        date data_inicio
        date data_termino
        money valor_total
        timestamp data_assinatura
        string assinatura
    }
    HISTORICO_CONTRATO {
        int id_historico_contrato PK
        int id_contrato FK
        timestamp data_evento
        string descricao
        string status_antigo
        string status_novo
    }
    PAGAMENTO {
        int id_pagamento PK
        int id_instituicao FK
        int id_pedido FK
        string tipo_pagamento
    }
    A_VISTA {
        int id_pagamento PK, FK
        money desconto
        string status_a_vista
    }
    HISTORICO_PAGAMENTO_VISTA {
        int id_historico_pagamento PK
        int id_pagamento FK
        timestamp data_evento
        string descricao
        string status_antigo
        string status_novo
    }
    FINANCIAMENTO {
        int id_pagamento PK, FK
        int quantidade_parcela
        money valor_total_parcela
        real juros
        string garantia
        date data_inicio
        date data_conclusao
        string status_financiamento
    }
    HISTORICO_PAGAMENTO_FINANCIAMENTO {
        int id_historico_pagamento PK
        int id_pagamento FK
        timestamp data_evento
        string descricao
        string status_antigo
        string status_novo
    }
    PARCELA_INDIVIDUAL {
        int id_parcela PK
        int id_pagamento FK
        money valor_parcela
        timestamp data_pagamento
        string status
    }
    INSTITUICAO_FINANCEIRA {
        int id_instituicao PK
        string nome_fantasia
    }
    ENDERECO {
        int id_endereco PK
        string bairro
        int numero
        string complemento
        string cidade
        string rua
        string cep
        string estado
        string pais
        string tipo_endereco
        string status
        int id_entidade FK
        string tipo_entidade
    }
    TELEFONE {
        int id_telefone PK
        int telefone
        string tipo_telefone
        int id_entidade FK
        string tipo_entidade
    }
    EMAIL {
        int id_email PK
        string email
        int id_entidade FK
        string tipo_entidade
    }
    VEICULO {
        int id_veiculo PK
        int id_modelo FK
        int ano
        string cor
        money valor_mercado
        string chassi
        string descricao
    }
    IMAGEM {
        int id_imagem PK
        bytea imagem
        string descricao
        int ordem
    }
    VEICULO_IMAGEM {
        int id_veiculo FK
        int id_imagem FK
    }
    ACESSORIO {
        int id_acessorio PK
        string nome_acessorio
        string tipo_acessorio
        money valor_acessorio
    }
    VEICULO_ACESSORIO {
        int id_veiculo FK
        int id_acessorio FK
    }
    VENDEDOR {
        int id_vendedor PK
        int id_concessionaria FK
        string nome_vendedor
        string cpf_vendedor
    }
    MODELO {
        int id_modelo PK
        string versao_modelo
        string potencia_modelo
        string tipo_modelo
        string nome_modelo
    }
    ACESSORIO_MODELO {
        int id_modelo FK
        int id_acessorio FK
    }
    FICHA_TECNICA {
        int id_ficha_tecnica PK
        int id_modelo FK
        string personalizacao
        string performance
        string design
        string seguranca
        string tecnologia
        bytea pdf
    }
```
