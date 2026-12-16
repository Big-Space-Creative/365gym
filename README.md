# 365-Gym

Plataforma web da 365 Boxe Gym: agenda de turmas, controle de presença e
acompanhamento da evolução dos alunos.

## Status

Em desenvolvimento do **MVP - Vitrine**: login por papel e telas somente leitura
(agenda do aluno, turmas do professor), cadastros pelo Django admin e dados
fictícios. Nenhum dado real de aluno entra antes do marco "Portão". Plano em
`docs/processo-de-desenvolvimento.md`, seção 2.

## Stack

- Python 3.12+ / Django 5.x
- Templates do Django + HTMX
- PostgreSQL (produção) / SQLite (desenvolvimento)
- ruff, pytest-django

Decisão registrada em `docs/adr/0001-stack.md`.

## Documentação

- `docs/visao.md` — o que é o produto e para quem
- `docs/requisitos.md` — requisitos funcionais, não funcionais e LGPD
- `docs/setup.md` — como preparar o ambiente
- `docs/adr/` — decisões de arquitetura

## Como rodar

Ver `docs/setup.md`.

## Licença

Todos os direitos reservados. Licença definitiva a confirmar com a academia.
