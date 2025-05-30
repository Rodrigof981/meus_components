```mermaid
---
id: 4dc129a2-13ca-4d35-8a4e-f8701cc780ef
---
erDiagram
    CLIENTE ||--|| PESSOA_FISICA : é
    CLIENTE ||--|| PESSOA_JURIDICA : é
    CLIENTE ||--o{ PEDIDO : tem
    CLIENTE ||..|| PAGAMENTO : depende
    CLIENTE ||..|{ TELEFONE_CLIENTE : tem
    CLIENTE ||..|{ EMAIL_CLIENTE : tem
    CLIENTE ||..|{ ENDERECO_CLIENTE : tem

    PEDIDO }|..|{ VENDEDOR : tem
    PEDIDO ||--|| VEICULO : tem
    PEDIDO ||--|| CONTRATO : tem
    PEDIDO }|--|| CONCESSIONARIA : tem
    PEDIDO ||--|| PAGAMENTO : tem

    PAGAMENTO ||--|| FINANCIAMENTO : é
    PAGAMENTO ||--|| A_VISTA : é
    A_VISTA || -- || INSTITUICAO_FINANCEIRA : depende
    FINANCIAMENTO || -- || INSTITUICAO_FINANCEIRA : depende

    INSTITUICAO_FINANCEIRA ||..|{ TELEFONE_INSTITUICAO : tem
    INSTITUICAO_FINANCEIRA ||..|{ EMAIL_INSTITUICAO : tem
    INSTITUICAO_FINANCEIRA ||..|{ ENDERECO_INSTITUICAO : tem

    ENDERECO ||--|| ENDERECO_CLIENTE : é
    ENDERECO ||--|| ENDERECO_ACESSORIO : é
    ENDERECO ||--|| ENDERECO_CONCESSIONARIA : é
    ENDERECO ||--|| ENDERECO_INSTITUICAO : é

    TELEFONE ||--|| TELEFONE_CLIENTE : é
    TELEFONE ||--|| TELEFONE_VENDEDOR : é
    TELEFONE ||--|| TELEFONE_CONCESSIONARIA : é
    TELEFONE ||--|| TELEFONE_INSTITUICAO : é

    EMAIL ||--|| EMAIL_CLIENTE : é
    EMAIL ||--|| EMAIL_VENDEDOR : é
    EMAIL ||--|| EMAIL_CONCESSIONARIA : é
    EMAIL ||--|| EMAIL_INSTITUICAO : é

    VEICULO }|--|| MODELO : tem
    VEICULO }|..|{ ACESSORIO : equipa

    ACESSORIO }|..|{ MODELO : compatível
    ACESSORIO ||..|{ ENDERECO_ACESSORIO : tem

    MODELO ||--|| FICHA_TECNICA : possui

    CONCESSIONARIA ||..|{ VENDEDOR : tem
    CONCESSIONARIA ||..|{ TELEFONE_CONCESSIONARIA : tem
    CONCESSIONARIA ||..|{ EMAIL_CONCESSIONARIA : tem
    CONCESSIONARIA ||..|{ ENDERECO_CONCESSIONARIA : tem

    VENDEDOR ||..|{ TELEFONE_VENDEDOR : tem
    VENDEDOR ||..|{ EMAIL_VENDEDOR : tem

    CLIENTE {
        int id_cliente PK
    }

    PESSOA_FISICA {
        int id PK
        string nome
        date data_nascimento
        string cpf
    }

    PESSOA_JURIDICA {
        int id PK
        string nome_fantasia
        string razao_social
        string cnpj
    }

    PEDIDO {
        int id_pedido PK
        int id_vendedor FK
        int id_cliente FK
        int id_concessionaria FK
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
        date data_assinatura
        string assinatura
    }

    PAGAMENTO {
        int id_pagamento PK
        int id_instituicao FK
        int id_pedido FK
        int id_cliente FK
        string tipo_pagamento
    }

    A_VISTA {
        int id PK
        money desconto
        string status_a_vista
    }

    FINANCIAMENTO {
        int id PK
        int quantidade_parcelas
        money valor_parcela
        real juros
        string status_financiamento
        date parcela_inicial
        date parcela_final
        string garantia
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
        int cep
        string estado
        string pais
        string tipo_endereco
    }

    ENDERECO_ACESSORIO {
        int id_enco PK
        int id_acessorio FK
    }

    ENDERECO_CONCESSIONARIA {
        int id_encs PK
        int id_concessionaria FK
    }

    ENDERECO_CLIENTE {
        int id_encl PK
        int id_cliente FK
    }

    ENDERECO_INSTITUICAO {
        int id_enin PK
        int id_instituicao FK
    }

    TELEFONE {
        int id_telefone PK
        string telefone
        string tipo_telefone
    }

    TELEFONE_VENDEDOR {
        int id_tv PK
        int id_vendedor FK
    }

    TELEFONE_CONCESSIONARIA {
        int id_tco PK
        int id_concessionaria FK
    }

    TELEFONE_CLIENTE {
        int id_tcl PK
        int id_cliente FK
    }

    TELEFONE_INSTITUICAO {
        int id_tin PK
        int id_instituicao FK
    }

    EMAIL {
        int id_email PK
        string email
    }

    EMAIL_VENDEDOR {
        int id_eve PK
        int id_vendedor FK
    }

    EMAIL_CONCESSIONARIA {
        int id_eco PK
        int id_concessionaria FK
    }

    EMAIL_CLIENTE {
        int id_ecl PK
        int id_cliente FK
    }

    EMAIL_INSTITUICAO {
        int id_ein PK
        int id_instituicao FK
    }

    VEICULO {
        int id_veiculo PK
        int ano
        string cor
        real valor_mercado
        string chassi
        bytea img1
        bytea img2
        string descricao
    }

    ACESSORIO {
        int id_acessorio PK
        string nome_acessorio
        string tipo_acessorio
        real valor_acessorio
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

    FICHA_TECNICA {
        int id_ficha_tecnica PK
        int id_modelo FK
        string personalizacao
        string performance
        string design
        string seguranca
        string tecnologia
        bytea pdf
    }
```
