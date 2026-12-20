## Requisito
RF-06 — Ver suas turmas e a lista de alunos de cada uma. MVP - Vitrine.

## Contexto
Como professor, quero ver as turmas pelas quais sou responsável, com os horários e os alunos matriculados.

É uma tela **somente leitura**. A chamada (RF-07) é do Inc. 1 - Presença e vai ser construída em cima desta tela.

Depende de #5, #3, #12, #14 e da issue de matrícula.

## Critério de aceite
- [ ] Depois do login, o professor cai na lista das turmas ativas em que é o responsável, com os horários semanais
- [ ] O detalhe de uma turma lista os alunos com matrícula ativa, mostrando só o nome (LGPD-01: o professor não precisa ver contato nem data de nascimento para esta tela)
- [ ] Professor que abre por URL direta a turma de outro professor recebe 403, com teste
- [ ] Aluno não acessa estas telas, com teste por URL direta
- [ ] Horários vêm da mesma função de domínio usada na agenda do aluno
- [ ] Número de consultas ao banco fixo, independente da quantidade de alunos (teste com `django_assert_num_queries`)
- [ ] Usável em 360 px

## Definição de pronto
- [ ] `ruff check .` e `ruff format --check .` sem erros
- [ ] `pytest` passando, cobertura do código novo >= 80%
- [ ] Regra de negócio fora da view, com teste que a exercita sem passar por HTTP (RNF-09)
- [ ] Autorização verificada na view e testada por URL direta (RNF-03)
- [ ] Testado em 360 px de largura, se houver tela (RNF-07)
- [ ] Nenhum segredo, dado real de aluno ou log de depuração commitado
