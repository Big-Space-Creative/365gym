# Processo de Desenvolvimento — 365-Gym

- Tech Lead: João Filho
- Equipe Responsável: Equipe 01
- Vigente desde: 20 / 09 / 2026
- Atualizado em: 15 / 12 / 2026

Este documento define como o trabalho é quebrado, acompanhado e considerado
pronto. O conteúdo técnico do projeto está em `docs/documento-do-projeto.md`.

## 1. Ferramenta escolhida

**GitHub Issues + GitHub Projects (kanban) + Milestones**, no repositório
`Big-Space-Creative/365gym` e no quadro **365-Gym** da mesma organização
(projeto nº 8).

Por quê, em vez de Jira, Trello ou planilha: o trabalho já vive no GitHub, e a
issue fecha sozinha quando o pull request que a referencia é mesclado. Isso
elimina o ritual de atualizar o quadro à mão, que é onde todo acompanhamento
morre em equipe pequena. Cada commit, PR, revisão e decisão fica ligada ao
requisito que originou o trabalho, sem ferramenta intermediária.

Três camadas, cada uma respondendo a uma pergunta diferente:

| Camada | Responde | Granularidade |
| :--- | :--- | :--- |
| **Milestone** | Em que etapa do produto estamos | Semanas |
| **Project (kanban)** | O que está em andamento agora | Dias |
| **Issue** | Qual é a próxima unidade de trabalho | Horas a 2 dias |

**O repositório é público**, por contrato de desenvolvimento de código aberto
com a academia. Consequência prática: nada que esteja em issue, PR, commit,
print ou log pode conter dado real de aluno. Dados de teste são sempre fictícios.

## 2. Marcos (milestones)

**Replanejado em 15 / 12 / 2026.** O plano anterior era uma cascata de nove
marcos (M0 a M8): a primeira tela de uso só aparecia no M3. Ele foi trocado por
um **MVP de exibição** entregue o quanto antes, seguido de **incrementos** que
acrescentam funcionalidade às telas que já existem. As issues antigas foram
reaproveitadas, não descartadas: a maior parte delas é pré-requisito de qualquer
tela. O recorte de cada issue está em `docs/replanejamento-mvp/README.md`.

### 2.1. MVP - Vitrine (dados fictícios)

Os três papéis entram com e-mail e senha e veem telas **somente leitura**:

- o **aluno** vê a própria agenda semanal (RF-03);
- o **professor** vê as próprias turmas e os alunos de cada uma (RF-06);
- o **administrador** cadastra pessoas, turmas e matrículas pelo **Django admin**
  (RF-10, RF-11, RF-12), sem telas próprias.

Tudo roda com **dados fictícios**, carregados por um comando de gerenciamento.
O que fica de fora de propósito: aulas por data, chamada, recuperação de senha
por e-mail, edição dos próprios dados e relatórios.

O que **não** foi cortado, apesar da pressa: login por e-mail no user model
(#8), autorização por papel na view (#3) e a LGPD de modelagem da #1. Os dados
reais vão entrar nessas mesmas tabelas, e corrigir isso depois custa migração de
dados.

### 2.2. Portão - Antes de dados reais

O MVP vai receber alunos reais com o tempo, primeiro em teste. Para a LGPD,
**dado de uma pessoa real é dado pessoal mesmo em teste**, e a academia tem
alunos menores. Por isso, nenhum dado real entra antes deste marco estar
concluído: LGPD-01 a LGPD-09, deploy com HTTPS, `DEBUG=False`, backup com
restauração testada e log de erros.

O Portão **não depende dos incrementos**. Ele vira prioridade no momento em que a
academia quiser usar dados reais, e esse prazo é uma das perguntas da #18.

### 2.3. Incrementos

Cada incremento acrescenta comportamento às telas do MVP. A ordem abaixo é a
recomendada, não obrigatória, com exceção de Relatórios, que depende de Presença.

| Marco | Entrega | Requisitos |
| :--- | :--- | :--- |
| **Inc. 1 - Presença** | Aulas por data (ADR #13), chamada na tela de turmas do professor, histórico e frequência na tela do aluno | RF-07, RF-04 |
| **Inc. 2 - Evolução** | Avaliações e observações — **bloqueado pela PA-01** | RF-08, RF-09, RF-05 |
| **Inc. 3 - Conta do usuário** | Recuperação de senha por e-mail, edição dos próprios dados, provedor de e-mail real | RF-01 (recuperação), RF-02 |
| **Inc. 4 - Relatórios** | Frequência por turma e período. Depende do Inc. 1 | RF-13 |
| **Inc. 5 - Cadastros por telas próprias** | Só se o Django admin não bastar para a academia | RF-10, RF-11, RF-12 |

### 2.4. Regras que continuam valendo

- **Os requisitos de LGPD que afetam modelagem** (LGPD-01, LGPD-02, LGPD-06)
  entram quando a tabela nasce, não depois.
- **O backlog continua sendo escrito marco a marco.** O MVP e o Portão já têm
  issues; os incrementos ganham issues quando estiverem perto de começar.
- **Os marcos foram renomeados, não recriados**, para preservar o histórico. A
  correspondência é: M0 → MVP; M1 → Inc. 1; M2 → Inc. 2; M3 → Inc. 3;
  M4 → Inc. 4; M5 → Inc. 5; M6 → Portão. O M7 e o M8 ficaram vazios e foram
  removidos (o conteúdo deles está no Portão e no Inc. 3).

## 3. Rótulos (labels)

Três famílias. Toda issue recebe um `tipo` e uma `área`. A prioridade não é
rótulo: é o campo **Priority** do quadro (seção 4).

**tipo** — `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `perf`, `ci`
(os mesmos tipos do commit convencional, para não manter dois vocabulários)

**área** — `area:auth`, `area:turmas`, `area:presenca`, `area:avaliacao`,
`area:relatorios`, `area:lgpd`, `area:infra`, `area:ui`

**situação** — `bloqueado` (com o motivo no corpo da issue),
`aguarda-cliente` (depende de PA-01 a PA-05 ou de premissa não confirmada),
`boa-primeira-tarefa`

A label `aguarda-cliente` é a mais importante do conjunto: ela é a lista de
perguntas que precisam ser feitas na próxima conversa com a academia.

## 4. Quadro kanban

Colunas (campo **Status**), com a regra de entrada de cada uma:

| Coluna | Entra quando |
| :--- | :--- |
| **Backlog** | A issue existe e tem requisito associado |
| **Ready** | Critério de aceite escrito e nenhuma dependência aberta |
| **In progress** | Alguém assumiu e criou a branch. **Máximo 2 issues por pessoa** |
| **In review** | PR aberto, CI verde |
| **Done** | PR mesclado na branch principal |

O limite de 2 issues em progresso por pessoa existe para impedir cinco frentes
abertas e nenhuma entregue, que é o modo de falha mais comum em equipe pequena.

Outros campos do quadro:

- **Priority** — `P0` (trava outra pessoa ou está quebrado em produção), `P1`
  (MVP - Vitrine ou Portão), `P2` (incrementos)
- **Size** — `XS`, `S`, `M`, `L`, `XL`, preenchido por quem vai fazer a issue ao
  puxá-la para Ready. `L` e `XL` significam quebrar em issues menores
- **Milestone** — o marco, campo nativo do GitHub; use-o para agrupar o quadro
  por etapa
- **Assignees** — um responsável por issue

## 5. Anatomia de uma issue

```markdown
## Requisito
RF-07 — Fazer a chamada de uma aula, marcando presença ou falta

## Contexto
Como professor, quero marcar presença ou falta de cada aluno de uma aula,
para acompanhar a frequência da turma.

## Critério de aceite
- [ ] Professor vê a lista de alunos matriculados na turma na data da aula
- [ ] Enviar a mesma chamada duas vezes deixa o banco no mesmo estado
- [ ] Professor de outra turma recebe 403 ao acessar esta chamada por URL direta
- [ ] A tela é usável em 360 px de largura

## Definição de pronto
- [ ] `ruff check .` e `ruff format --check .` sem erros
- [ ] `pytest` passando, cobertura do trecho novo >= 80%
- [ ] Regra de negócio em função de serviço, com teste que a chama sem HTTP
- [ ] Verificação de papel na view, não só no template
- [ ] Nenhum segredo, nenhum `print` ou log de depuração

## Dependências
Depende de #13 (decisão de modelagem das aulas, Inc. 1)
```

O critério de aceite é escrito **antes** de começar. Issue sem critério de aceite
não sai do Backlog — é ali que se descobre que o requisito não estava entendido.

## 6. Branches, commits e PR

- Branch a partir de `main`: `feat/rf-07-chamada`, `fix/rf-04-taxa-frequencia`
- Commits no formato convencional: `feat: registrar presença na chamada da aula`
- PR sempre referencia a issue com `Closes #NN`, para o fechamento automático
- **Todo PR recebe ao menos 1 aprovação de outro dev**, inclusive os do Tech Lead
- `main` protegida desde 16 / 10 / 2026: push direto bloqueado e PR com 1
  aprovação obrigatória, inclusive para administradores
- Só squash merge: cada issue vira um commit na `main`, e o título do PR vira a
  mensagem do commit, então segue o formato convencional (`feat: ...`). A branch
  é apagada depois do merge
- O check de CI entra como obrigatório quando a CI existir (issue #6) e o `ruff`
  estiver limpo na `main`. Sem exceção — é o RNF-08

## 7. Definição de pronto

Uma issue só vai para Done quando **todos** forem verdade:

- [ ] Todos os critérios de aceite da issue marcados
- [ ] `ruff` sem erros e `pytest` passando
- [ ] Cobertura de testes do código novo >= 80%
- [ ] Autorização por papel verificada na view e testada (RNF-03)
- [ ] Nenhum segredo fora de variável de ambiente (RNF-04)
- [ ] Testado em 360 px de largura, se houver tela (RNF-07)
- [ ] Nenhum dado pessoal novo coletado sem justificativa registrada (LGPD-01)
- [ ] Nenhum dado real de aluno em código, teste, fixture, print ou log

## 8. Divisão do trabalho entre os devs

Três devs, divididos por **fatia vertical**, não por camada. Neste projeto o
front é renderizado pelo Django com HTMX, então tela e view andam juntas: cada
issue entrega model, regra de negócio, view, template e teste, e tem um dono.

| Dev | Fatia | Issues hoje |
| :--- | :--- | :--- |
| **João** (Tech Lead) | Fundação e núcleo de segurança | #8, #10, #11, #3, #1 |
| **Enzo** | Entrada e interface | #6, #12, #5, agenda do aluno |
| **Davi** | Domínio de turmas | #14, matrícula, turmas do professor |

Sugestão para as issues novas do MVP, a confirmar na revisão do quadro. A #13,
a #2 e a #4 saíram do MVP e voltam para alguém quando o incremento começar.

Regras para três pessoas trabalharem em paralelo sem se atropelar:

- **Um app Django, um dono por vez.** O conflito mais chato é migração: dois devs
  criam `0002_...` no mesmo app e o histórico quebra. A divisão por área (`area:*`)
  segue a divisão por app
- **Arquivos compartilhados são pontos quentes:** `settings.py`, o `urls.py` raiz
  e o `base.html`. Mudança neles é pequena, sai em PR próprio e é revisada rápido
- **Respeitar as dependências:** o Davi só inicia o modelo de Turma (#14) depois
  da resposta da academia sobre turmas com horário fixo semanal (#18). A #13 não
  bloqueia mais a #14. Ninguém pega issue `aguarda-cliente`
- **O Tech Lead também desenvolve.** Por isso a revisão de PR é obrigatória em
  todas as direções: os PRs dele também são aprovados por outro dev

## 9. Ritmo

O ritmo é o que a semana permite, não um sprint fixo que gera dívida de culpa
quando não fecha. O que é fixo:

- **Uma revisão de quadro por semana:** o que saiu de In progress, o que travou,
  o que virou `aguarda-cliente`
- **Nada fica em In progress por mais de uma semana** sem ser quebrado em issues
  menores ou movido de volta com o motivo escrito
- **Perguntas ao cliente são acumuladas e enviadas em lote**, a partir das issues
  com `aguarda-cliente` — evita cinco mensagens soltas no WhatsApp da academia

## 10. Operação no dia a dia

Criar a issue e pô-la no quadro (substitua `N` pelo número da issue criada):

```bash
gh issue create --repo Big-Space-Creative/365gym \
  --title "..." --body-file corpo.md \
  --milestone "MVP - Vitrine (dados fictícios)" --label feat --label area:turmas

gh project item-add 8 --owner Big-Space-Creative \
  --url https://github.com/Big-Space-Creative/365gym/issues/N
```

Depois, no quadro, preencha **Status**, **Priority** e **Size**.

**Atenção no Windows:** texto acentuado ou com aspas duplas passado direto na
linha de comando já corrompeu issues deste projeto. Prefira a interface web ou
`--body-file` com um arquivo salvo em UTF-8.

## 11. Backlog atual

Retrato de 15 / 12 / 2026, depois do replanejamento. A fonte da verdade é o
quadro; esta tabela serve para leitura sem sair do repositório. As issues novas
ainda não têm número: ver `docs/replanejamento-mvp/`.

A numeração **não segue a ordem de execução**: as issues mudaram de número quando
o repositório foi transferido para a organização.

### MVP - Vitrine (dados fictícios)

| # | Issue | Dono | Prioridade |
| :-- | :--- | :--- | :--- |
| 9 | Esqueleto do projeto Django com configuração por ambiente — **feita** | João | — |
| 18 | Confirmar premissas e perguntas abertas com a academia — `aguarda-cliente` | João | P0 |
| 8 | Custom user model com papel e login por e-mail | João | P0 |
| 6 | CI no GitHub Actions, proteção da `main` e modelos de PR e issue | Enzo | P0 |
| 10 | Convenções de código e ADR de arquitetura (enxuta) | João | P0 |
| 3 | Mecanismo reutilizável de autorização por papel (RNF-03) | João | P1 |
| 12 | Layout base responsivo e navegação por papel | Enzo | P1 |
| 5 | Login e logout por e-mail e senha (RF-01) | Enzo | P1 |
| 1 | Perfis de Aluno e Professor com exclusão lógica (RF-10, LGPD) | João | P1 |
| 16 | Cadastro de alunos e professores pelo Django admin (RF-10) | — | P1 |
| 14 | Turma com professor, capacidade e horários semanais (RF-11) | Davi | P1 |
| nova | Matrícula de alunos em turmas pelo Django admin (RF-12) | — | P1 |
| nova | Agenda semanal do aluno, somente leitura (RF-03) | — | P1 |
| nova | Turmas do professor com lista de alunos, somente leitura (RF-06) | — | P1 |
| nova | Comando de carga de dados fictícios para a demonstração | — | P1 |
| 11 | Definir e aplicar a licença open source (PA-03) | João | P2 |

### Portão - Antes de dados reais

| # | Issue | Prioridade |
| :-- | :--- | :--- |
| nova | Portão: checklist obrigatório antes do primeiro aluno real — `aguarda-cliente` | P1 |
| 15 | Responsável legal e consentimento de menor (LGPD-03) — `aguarda-cliente` | P1 |

### Incrementos

| # | Marco | Issue | Prioridade |
| :-- | :-- | :--- | :--- |
| 13 | Inc. 1 | Decisão de modelagem: aulas materializadas ou calculadas | P2 |
| 2 | Inc. 3 | Edição dos próprios dados e troca de senha (RF-02) | P2 |
| 4 | Inc. 3 | Recuperação de senha por e-mail (RF-01) | P2 |
| 17 | Inc. 3 | Provedor de e-mail real em produção (PA-05) — `aguarda-cliente` | P2 |

A issue #7 (configuração por ambiente) foi absorvida pela #9 e está fechada.

### Ordem de execução do MVP

1. **Já:** a #18 com a academia (a premissa de turmas com horário fixo é a
   única que bloqueia o MVP) e a #8 (João). A #6, a #10 e a #11 em paralelo.
2. **Depois da #8:** a #3 (João), a #12 (Enzo), a #1 (João) e a #14 (Davi, se a
   #18 confirmar a premissa de turmas).
3. **Depois da #12 e da #3:** a #5 (login).
4. **Depois da #1 e da #14:** a #16 e a matrícula.
5. **Depois da matrícula:** o comando de dados fictícios e, em paralelo, as duas
   telas de exibição (agenda do aluno e turmas do professor).
6. **MVP pronto:** login dos três papéis, telas de exibição e Django admin
   rodando com dados fictícios.
