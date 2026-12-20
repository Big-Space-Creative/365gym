# Visão do Produto — 365-Gym

Data de referência: 2026-09-20

## 1. Problema

A 365 Boxe Gym é uma academia dedicada exclusivamente ao boxe, situada no Cariri (CE). A operação diária de controle de horários, chamadas de turmas e acompanhamento dos alunos é realizada de forma manual ou descentralizada (papel e WhatsApp).

A plataforma web 365-Gym tem como objetivo digitalizar e centralizar essa rotina operacional:
- Permitir que o aluno visualize seus horários e acompanhe sua evolução técnica e física.
- Permitir que o professor registre turmas, chamadas e o desempenho de cada aluno com facilidade.
- Permitir que o administrador gerencie turmas, matrículas e relatórios gerais.

## 2. Usuários e Papéis

A plataforma atende a três papéis de usuário:

- **Aluno:** consulta horários das turmas em que está matriculado, confirma presença, acompanha seu histórico e taxa de frequência, e visualiza avaliações e observações feitas pelo professor.
- **Professor:** gerencia suas turmas, realiza a chamada das aulas (marcando presença ou falta), registra a evolução técnica e física dos alunos e insere observações individuais.
- **Administrador:** cadastra, edita e inativa alunos e professores; cadastra turmas com horários semanais, capacidades e professores responsáveis; gerencia matrículas e desmatrículas; e visualiza relatórios de frequência da academia.

## 3. Escopo do MVP

Replanejado em 2026-12-15. O produto é entregue em etapas que já podem ser
usadas: primeiro um MVP de exibição, depois incrementos sobre as mesmas telas.
O detalhamento está em `docs/processo-de-desenvolvimento.md`, seção 2.

### 3.1. MVP - Vitrine

Telas **somente leitura**, com **dados fictícios**:

- **Autenticação:** login e logout com e-mail e senha, com controle de acesso por papel.
- **Aluno:** vê a própria agenda semanal.
- **Professor:** vê as próprias turmas e os alunos de cada uma.
- **Administrador:** cadastra alunos, professores, turmas e matrículas pelo painel admin do Django.

### 3.2. Antes de dados reais

Nenhum dado real de aluno entra na plataforma, nem em teste, antes de os
requisitos de LGPD e a produção mínima (HTTPS, backup, log de erros) estarem
atendidos. Esse é o marco "Portão".

### 3.3. Incrementos até a versão completa

- **Presença:** aulas por data, chamada pelo professor e frequência do aluno.
- **Evolução:** avaliações e observações técnicas e físicas dos alunos.
- **Conta do usuário:** recuperação de senha por e-mail e edição dos próprios dados.
- **Relatórios:** frequência por turma e por período.
- **Cadastros por telas próprias:** só se o painel admin do Django não bastar.

A versão completa corresponde aos requisitos RF-01 a RF-14 de `docs/requisitos.md`.

## 4. Fora de Escopo

Ficam explicitamente fora do escopo, inclusive da versão completa:

- Controle de pagamentos, cobranças, mensalidades e financeiro (a academia continua cobrando por fora).
- Loja virtual ou comércio de produtos e equipamentos.
- Aplicativo mobile nativo (iOS / Android).
- Notificações push.

## 5. Evolução Futura

Um aplicativo mobile nativo é provável no futuro da plataforma. A arquitetura e a stack tecnológica foram definidas de modo a manter a lógica de negócio desacoplada, garantindo que o caminho para expor uma API REST ao aplicativo móvel permaneça aberto sem necessidade de reescrita da aplicação.
