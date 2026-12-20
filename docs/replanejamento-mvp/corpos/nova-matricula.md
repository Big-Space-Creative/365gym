## Requisito
RF-12 — Matricular e desmatricular alunos em turmas. MVP - Vitrine.

## Contexto
No MVP a matrícula é feita pelo administrador no Django admin (decisão da #16), sem tela própria. É ela que liga o aluno à turma e alimenta as telas de exibição do aluno e do professor.

A matrícula já nasce com datas, mesmo que o MVP ainda não calcule frequência: o cálculo do Inc. 1 - Presença só fica correto para aluno que entra ou sai no meio do período se a matrícula tiver data (ver `docs/documento-do-projeto.md`, seção 3.3). Acrescentar isso depois, com dados já cadastrados, custa uma migração de dados.

Depende de #8, #14 e #1.

## Critério de aceite
- [ ] Matrícula liga um usuário com papel aluno a uma turma, com data de início
- [ ] Desmatricular registra a data de fim, sem apagar o registro
- [ ] Um aluno pode ter matrícula ativa em mais de uma turma, mas não duas matrículas ativas na mesma turma
- [ ] Matrícula acima da capacidade da turma é recusada com mensagem clara. A regra mora numa função de serviço, testada sem HTTP, e o admin a respeita
- [ ] Administrador matricula pelo Django admin (por exemplo, inline na turma); aluno e professor não acessam o admin

## Definição de pronto
- [ ] `ruff check .` e `ruff format --check .` sem erros
- [ ] `pytest` passando, cobertura do código novo >= 80%
- [ ] Regra de negócio fora da view, com teste que a exercita sem passar por HTTP (RNF-09)
- [ ] Autorização verificada na view e testada por URL direta (RNF-03)
- [ ] Testado em 360 px de largura, se houver tela (RNF-07)
- [ ] Nenhum segredo, dado real de aluno ou log de depuração commitado
