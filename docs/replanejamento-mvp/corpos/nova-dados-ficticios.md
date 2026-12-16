## Requisito
Apoio ao MVP - Vitrine. Sem RF próprio.

## Contexto
O MVP é demonstrado com dados fictícios. Sem uma carga automática, cada dev e cada demonstração dependem de cadastro manual no admin, e cedo ou tarde alguém usa um dado real "só para testar". O repositório é público.

Depende de #8, #14, #1 e da issue de matrícula.

## Critério de aceite
- [ ] Comando de gerenciamento (por exemplo `python manage.py carregar_dados_ficticios`) cria: 1 administrador, 2 ou mais professores, cerca de 20 alunos, 3 ou mais turmas com horários semanais e matrículas
- [ ] Nomes claramente fictícios e e-mails só no domínio reservado `example.com`
- [ ] Rodar duas vezes não duplica nada
- [ ] Senha dos usuários fictícios vem de argumento ou variável de ambiente, nunca fixa no código
- [ ] O comando só roda com uma variável explícita (por exemplo `PERMITIR_DADOS_FICTICIOS=1`) e se recusa a rodar sem ela, para não poluir um banco com dados reais
- [ ] Respeita as mesmas regras de serviço do sistema (capacidade, papel), em vez de gravar direto no banco
- [ ] `docs/setup.md` explica como rodar

## Definição de pronto
- [ ] `ruff` sem erros e `pytest` passando, com teste do comando (inclusive da recusa sem a variável)
- [ ] Nenhum dado real de aluno
