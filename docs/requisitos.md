# Requisitos — 365-Gym

Data de referência: 2026-09-20

## 1. Premissas não confirmadas

Aviso: As premissas abaixo foram assumidas e ainda não confirmadas pelo dono do projeto. Se alguma premissa for negada, os requisitos funcionais correspondentes mudam e devem ser reescritos antes do desenvolvimento.

- [ ] Controle de mensalidade e pagamento fica FORA do MVP (a academia continua cobrando por fora)
- [ ] Check-in de presença é feito pelo professor na chamada, não pelo aluno no portão
- [ ] O cadastro de alunos é feito pelo administrador; não há auto-cadastro público
- [ ] A plataforma não armazena dados de saúde (lesões, condições médicas, atestados) no MVP
- [ ] Um aluno pertence a uma ou mais turmas com horário fixo semanal

## 2. Requisitos funcionais

| ID | Papel | Requisito |
| --- | --- | --- |
| RF-01 | Todos | Autenticar com e-mail e senha, com recuperação de senha por e-mail |
| RF-02 | Todos | Editar os próprios dados de contato e trocar a senha |
| RF-03 | Aluno | Ver a agenda semanal das turmas em que está matriculado |
| RF-04 | Aluno | Ver o próprio histórico de presenças e a taxa de frequência |
| RF-05 | Aluno | Ver as avaliações e observações lançadas pelo professor |
| RF-06 | Professor | Ver suas turmas e a lista de alunos de cada uma |
| RF-07 | Professor | Fazer a chamada de uma aula, marcando presença ou falta |
| RF-08 | Professor | Registrar avaliação de evolução de um aluno em uma data |
| RF-09 | Professor | Escrever observações por aluno, visíveis ao próprio aluno |
| RF-10 | Admin | Cadastrar, editar e inativar alunos e professores |
| RF-11 | Admin | Cadastrar turmas com horário semanal, professor e capacidade |
| RF-12 | Admin | Matricular e desmatricular alunos em turmas |
| RF-13 | Admin | Ver relatório de frequência por turma e por período |
| RF-14 | Todos | Acessar a plataforma pelo celular com layout responsivo |

## 3. Requisitos não funcionais

| ID | Categoria | Requisito |
| --- | --- | --- |
| RNF-01 | Segurança | Senhas armazenadas com o hasher padrão do Django; nunca em texto claro ou hash próprio |
| RNF-02 | Segurança | Proteção CSRF ativa em todos os formulários; `DEBUG=False` e `ALLOWED_HOSTS` restrito em produção |
| RNF-03 | Segurança | Autorização por papel em toda view: aluno só acessa os próprios dados |
| RNF-04 | Segurança | Segredos apenas em variáveis de ambiente; `.env` no `.gitignore` |
| RNF-05 | Disponibilidade | Backup diário automático do banco em produção, com restauração testada |
| RNF-06 | Desempenho | Páginas principais respondem em até 2 s em conexão 4G comum |
| RNF-07 | Usabilidade | Interface em português do Brasil, responsiva, usável em telas a partir de 360 px |
| RNF-08 | Manutenção | `ruff` sem erros e testes passando antes de qualquer merge na branch principal |
| RNF-09 | Evolução | A lógica de negócio fica em camada reutilizável, para expor API REST ao app mobile depois sem reescrita |
| RNF-10 | Observabilidade | Log de erros em produção com rastreio de exceções |

## 4. LGPD

| ID | Requisito |
| --- | --- |
| LGPD-01 | Coletar o mínimo necessário: nome, contato, data de nascimento e dados de treino; nada além disso sem justificativa registrada |
| LGPD-02 | Não armazenar dados de saúde no MVP; se for necessário depois, tratar como dado sensível com regra própria |
| LGPD-03 | Para aluno menor de 18 anos, registrar responsável legal e consentimento dele |
| LGPD-04 | Publicar política de privacidade e termo de uso, com aceite registrado com data |
| LGPD-05 | Permitir que o titular solicite correção e exclusão dos seus dados, com processo definido |
| LGPD-06 | Exclusão de aluno é lógica por padrão, com rotina de anonimização definida para exclusão definitiva |
| LGPD-07 | Registrar quem acessou ou alterou dados sensíveis de alunos (log de auditoria) |
| LGPD-08 | Tráfego sempre em HTTPS; banco de produção não acessível publicamente |
| LGPD-09 | Nomear o controlador dos dados (a academia) e o encarregado nos documentos públicos |

## 5. Fase de cada requisito

Replanejamento de 2026-12-15 (ver `docs/processo-de-desenvolvimento.md`, seção 2).
Os IDs não mudam; só muda quando cada requisito é entregue.

| Fase | Requisitos |
| --- | --- |
| MVP - Vitrine (dados fictícios) | RF-01 (só login e logout), RF-03, RF-06, RF-10, RF-11 e RF-12 pelo Django admin, RF-14; RNF-01, RNF-03, RNF-04, RNF-07, RNF-08, RNF-09; LGPD-01, LGPD-02 e LGPD-06 na modelagem |
| Portão - Antes de dados reais | LGPD-01 a LGPD-09 completos; RNF-02, RNF-05, RNF-10 |
| Inc. 1 - Presença | RF-07, RF-04 |
| Inc. 2 - Evolução | RF-08, RF-09, RF-05 |
| Inc. 3 - Conta do usuário | RF-01 (recuperação de senha), RF-02 |
| Inc. 4 - Relatórios | RF-13; RNF-06 vale desde o MVP e é medido aqui no pior caso |
| Inc. 5 - Cadastros por telas próprias | RF-10, RF-11, RF-12 por telas próprias, se o admin não bastar |

## 6. Perguntas abertas

- **PA-01:** Conteúdo exato da avaliação de evolução do RF-08 (campos e métricas a serem registrados).
- **PA-02:** Idade mínima dos alunos e como a academia coleta hoje o consentimento dos responsáveis para alunos menores de 18 anos.
- **PA-03:** Licença definitiva do projeto a ser formalizada com a academia.
- **PA-04:** Identificação de quem é o encarregado de dados (DPO) nos termos do LGPD-09.
- **PA-05:** Onde será realizado o deploy em produção (Render, Railway ou Fly.io) e qual provedor de e-mail transacional atenderá o RF-01.
- **PA-07:** A partir de quando a academia quer usar dados reais de alunos, mesmo em teste. Define o prazo do marco Portão.
