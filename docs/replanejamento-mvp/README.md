# Replanejamento para o MVP - Vitrine

Data: 2026-12-15. Contexto e regras novas em `docs/processo-de-desenvolvimento.md`, seção 2.

Esta pasta guarda a reorganização do backlog no GitHub: o recorte de cada issue,
os corpos novos e um script que aplica tudo. Pode ser apagada depois que o
script rodar e o quadro estiver conferido.

## Por que existe um script

A integração do Claude neste repositório não tem permissão de escrita em Issues,
então a reorganização não pôde ser feita direto no GitHub. O script faz a mesma
coisa com o `gh` de quem o rodar.

```bash
# da raiz do repositório, com gh autenticado e permissão de escrita em Issues
bash docs/replanejamento-mvp/aplicar.sh
```

No Windows, rode pelo Git Bash. Os corpos são lidos de arquivo (`-F body=@...`),
o que evita o problema de acentuação descrito na seção 10 do processo.

O script pode ser rodado de novo sem duplicar nada: ele procura os marcos pelo
título, não repete a nota de replanejamento e não cria uma issue que já exista
com o mesmo título.

## O que ele faz

### Marcos (renomeados, não recriados)

| Antes | Depois |
| --- | --- |
| M0 - Fundação | MVP - Vitrine (dados fictícios) |
| M1 - Autenticação e papéis | Inc. 1 - Presença |
| M2 - Cadastros do administrador | Inc. 2 - Evolução |
| M3 - Agenda | Inc. 3 - Conta do usuário |
| M4 - Presença | Inc. 4 - Relatórios |
| M5 - Evolução | Inc. 5 - Cadastros por telas próprias |
| M6 - Relatórios | Portão - Antes de dados reais |
| M7 - LGPD, M8 - Produção | removidos, se estiverem vazios depois das mudanças |

### Issues existentes

| # | Marco novo | Mudança |
| --- | --- | --- |
| 8 | MVP | Nota: prioridade 1 |
| 6, 11 | MVP | Nota; a #11 não bloqueia nada |
| 10 | MVP | Nota: versão enxuta |
| 5, 12 | MVP (vinham do M1) | Nota |
| 3 | MVP (vinha do M1) | Nota: ADR curta; regra do professor testada na tela de turmas |
| 1 | MVP (vinha do M2) | Nota: LGPD de modelagem continua; decidir se perfil separado é necessário |
| 14 | MVP (vinha do M2) | **Corpo reescrito:** não depende mais da #13; cadastro pelo admin |
| 16 | MVP (vinha do M2) | **Corpo reescrito:** decisão tomada, Django admin no MVP; regra entre papel e `is_staff` |
| 18 | MVP | **Corpo reescrito:** perguntas agrupadas pelo que bloqueiam (MVP, Portão, incrementos); nova PA-07 |
| 13 | Inc. 1 - Presença | Nota: sai do caminho crítico e parte do modelo de Turma da #14 |
| 15 | Portão | Nota |
| 2, 4, 17 | Inc. 3 - Conta do usuário | Nota: no MVP o admin define e redefine a senha |

### Issues novas

| Título | Marco | Corpo |
| --- | --- | --- |
| Matrícula de alunos em turmas pelo Django admin (RF-12) | MVP | `corpos/nova-matricula.md` |
| Agenda semanal do aluno, somente leitura (RF-03) | MVP | `corpos/nova-agenda-aluno.md` |
| Turmas do professor com lista de alunos, somente leitura (RF-06) | MVP | `corpos/nova-turmas-professor.md` |
| Comando de carga de dados fictícios para a demonstração | MVP | `corpos/nova-dados-ficticios.md` |
| Portão: checklist obrigatório antes do primeiro aluno real | Portão | `corpos/nova-portao.md` |

## Depois de rodar

1. No quadro (Project 8): colocar as issues novas no quadro e preencher a
   Priority (P1 para as do MVP e do Portão, P2 para #2, #4, #13 e #17).
2. Trocar "nova" pelos números reais na seção 11 de
   `docs/processo-de-desenvolvimento.md`.
3. Apagar esta pasta.
