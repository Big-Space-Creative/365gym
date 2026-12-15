## Requisito
RF-03 — Ver a agenda semanal das turmas em que está matriculado. MVP - Vitrine.

## Contexto
Como aluno, quero ver depois do login em que dias e horários tenho aula, e com qual professor.

É uma tela **somente leitura**: o aluno só consulta. A agenda é montada a partir dos horários semanais da turma (#14), sem aulas por data. Aulas por data, feriados e cancelamentos são do Inc. 1 - Presença (#13).

A agenda do aluno e as turmas do professor saem da mesma função de domínio (`docs/documento-do-projeto.md`, seção 3.2).

Depende de #5, #3, #12, #14 e da issue de matrícula.

## Critério de aceite
- [ ] Depois do login, o aluno cai na própria agenda semanal: dia, horário, turma e professor, ordenada por dia e hora
- [ ] Só aparecem turmas ativas com matrícula ativa do aluno
- [ ] Aluno sem matrícula vê uma mensagem de estado vazio, não uma página em branco
- [ ] A URL não recebe identificador de aluno: a agenda é sempre a do usuário autenticado
- [ ] Professor e administrador não acessam esta tela (comportamento do mecanismo da #3), com teste por URL direta
- [ ] A montagem da agenda está numa função de serviço reutilizada pela tela do professor
- [ ] Número de consultas ao banco fixo, independente da quantidade de turmas (teste com `django_assert_num_queries`)
- [ ] Usável em 360 px

## Definição de pronto
- [ ] `ruff check .` e `ruff format --check .` sem erros
- [ ] `pytest` passando, cobertura do código novo >= 80%
- [ ] Regra de negócio fora da view, com teste que a exercita sem passar por HTTP (RNF-09)
- [ ] Autorização verificada na view e testada por URL direta (RNF-03)
- [ ] Testado em 360 px de largura, se houver tela (RNF-07)
- [ ] Nenhum segredo, dado real de aluno ou log de depuração commitado
