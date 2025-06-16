# PRD - Plataforma Toyota

# *Introdução & objetivo*

Este projeto visa o desenvolvimento de uma plataforma interativa para o acompanhamento de pedidos de veículos Toyota. A aplicação será acessível em três modos: **Visitante**, **Cliente** e **Colaborador**, cada um com funcionalidades específicas e adaptadas às necessidades dos usuários.

O objetivo é criar uma experiência digital completa que permita o acompanhamento de pedidos de veículos desde a solicitação até a entrega, promovendo transparência, interatividade e facilidade de uso. A proposta se diferencia por oferecer um acompanhamento detalhado, gamificação da jornada e suporte tanto automatizado quanto humano.

# *Por que* implementar isto?

- **Visão e propósito:** Melhorar a experiência do cliente Toyota com um ambiente digital moderno, intuitivo e interativo.
- **Valor para o usuário:** Redução de incertezas quanto ao status do pedido e melhora na comunicação entre cliente e marca.
- **Oportunidade de mercado:** A digitalização da jornada de compra é uma tendência crescente e esperada pelos consumidores.
- **Oportunidade de monetização:** Inclusão de funcionalidades premium (ex: visualização 3D, gamificação, consultorias exclusivas, etc.).

---

# ***Público alvo***

| Perfil de usuário     | Descrição, necessidades e interesses.                                                                |
|-----------------------|------------------------------------------------------------------------------------------------------|
| Visitante             | Interessado em adquirir um veículo. Deseja explorar opções, fazer simulações para iniciar um pedido. |
| Cliente               | Usuário que já iniciou ou finalizou a compra. Quer acompanhar o status e detalhes do pedido.         |
| Colaborador (Interno) | Funcionário Toyota responsável pela gestão e análise dos pedidos e dados de satisfação.              |

# *Personas*

1. **Marcela, 35 anos, Empresário:** Interessado em um novo veículo para sua frota. Valoriza agilidade no processo e informações claras.
2. **Natália, 28 anos, Professora:** Primeira compra de carro com a Toyota. Quer entender todas as etapas e se sentir segura com a escolha.
3. **Rodrigo, 42 anos, Colaborador:** Utiliza a plataforma para monitorar e melhorar a jornada do cliente via feedback.

---

# *Requisitos Funcionais*

1. **F1: Modo Visitante com simulação e pedido inicial.** Permite ao usuário explorar o processo sem login. **P1**
2. **F2: Acompanhamento completo do pedido com etapas visuais animadas.** Desde aprovação até entrega. **P1**
3. **F3: Login diferenciado para cliente e colaborador.** Ambientes distintos conforme o perfil. **P1**
4. **F4: Assinatura digital de contrato e envio de documentos.** Para agilidade e segurança. **P2**
5. **F5: Integração com sistemas internos para atualização de status.** Automatização do acompanhamento. **P2**
6. **F6: Área de pesquisas de satisfação e análise de dados.** Exclusiva para colaboradores. **P2**

### *Casos de uso*

> **Caso de uso 1:** Marcela acessa a plataforma como visitante, acessa o aplicativo com funções limitadas.  
>
> **Caso de uso 2:** Natália realiza login como cliente, consulta documentos, e acompanha o status do seu pedido. 
>
> **Caso de uso 3:** Rodrigo entra como colaborador, visualiza os pedidos, analisa dados de satisfação e identifica pontos de melhoria.

---

# *Requisitos Não Funcionais*

1. **NF1:** Plataforma responsiva e otimizada para mobile. **P1**
2. **NF2:** Sistema seguro para transmissão e armazenamento de dados. **P1**
3. **NF3:** Interface intuitiva e amigável para usuários de todos os perfis. **P2**
4. **NF4:** Atualização de status em tempo real, com mínima latência. **P2**

### 📊 Métricas

| Medida                        | Estado atual | Esperado            | Resultados         |
|------------------------------|--------------|---------------------|--------------------|
| Tempo médio de acesso        | N/D          | < 3 segundos         |                    |
| Satisfação do usuário (NPS)  | N/D          | > 75                |                    |
| Tempo médio para conclusão   | N/D          | < 5 minutos          |                    |

---

# *Fora de escopo*

<aside>

🚫 Funcionalidades relacionadas a manutenção de veículos, agendamento de serviços ou suporte técnico.  
🚫 Processos financeiros, como financiamento, geração de boletos e notas fiscais.  
🚫 Venda de peças, acessórios ou serviços não relacionados ao acompanhamento de pedidos.  
🚫 Suporte a veículos seminovos ou usados.  
🚫 Integração com plataformas externas não pertencentes ao ecossistema Toyota.  
🚫 Implementação da versão visitante e colaborador da plataforma.  
🚫 Módulo de notificações automáticas.  
🚫 Processamento das avaliações realizadas na plataforma.  
🚫 Visualização de mais de uma compra sem precisar fazer log out.  
🚫 Área para conversação direta com vendedores.  
🚫 Veículos em versão 3D.  
🚫 Visualização dos horários disponíveis na concessionária escolhida.  
🚫 Acompanhamento do transporte do veículo.  

</aside>

# *User Experience*

<aside>

🖍️ A plataforma terá uma interface moderna, responsiva e intuitiva, com foco em:  
- Experiência fluida em dispositivos móveis e desktop.  
- Acompanhamento visual por meio de linha do tempo interativa.  
- Design acessível, com contraste adequado, tamanhos de fonte legíveis e suporte para leitores de tela.  
- Gamificação leve na jornada, como badges, progresso e marcos atingidos.  
- Feedback constante através de notificações e mensagens claras sobre o status do pedido.  
- Navegação simples e reduzida quantidade de cliques para as principais ações.

</aside>

# *Dependências*

<aside>

⚠️ Integração com sistemas internos da Toyota para rastreamento e status de produção/logística;  
⚠️ Plataforma de autenticação para login de clientes e colaboradores;  
⚠️ Serviços de assinatura eletrônica.

</aside>

# *Plano de lançamento*

1. *Regras para lançamento interno:*
    - [ ] Validação com times de produto, tecnologia e atendimento
    - [ ] Divulgação interna para times de venda e suporte
2. *Regras para lançamento externo:*
    - [ ] Campanha de divulgação digital
    - [ ] Onboarding assistido para primeiros clientes

# 💌 *Plano de comunicação*

- Envio de e-mail marketing para base de clientes Toyota  
- Notificações no app Toyota One  
- Apresentação em reuniões comerciais internas  
- Divulgação em redes sociais e site oficial Toyota
