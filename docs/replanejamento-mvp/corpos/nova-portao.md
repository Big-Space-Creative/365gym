## Objetivo
Lista do que precisa estar pronto **antes do primeiro aluno real** entrar na plataforma, inclusive "só para teste". Para a LGPD não existe dado pessoal de teste: o dado de uma pessoa real é dado pessoal, e a academia tem alunos menores de idade.

O MVP - Vitrine roda só com dados fictícios. Este marco não depende dos incrementos (Presença, Evolução etc.): ele é obrigatório no momento em que a academia quiser usar dados reais, seja quando for.

Esta issue é um guarda-chuva. Seguindo a regra de que o backlog é escrito marco a marco, cada item abaixo vira uma issue própria quando o portão estiver perto. A #15 já existe.

## LGPD
- [ ] LGPD-01 — Justificativa de cada campo pessoal registrada em `docs/` (parte da #1)
- [ ] LGPD-02 — Confirmado que nenhum campo guarda dado de saúde
- [ ] LGPD-03 — Responsável legal e consentimento do menor (#15, depende da PA-02)
- [ ] LGPD-04 — Política de privacidade e termo de uso publicados, com aceite datado (os textos jurídicos não são produzidos pela equipe)
- [ ] LGPD-05 — Processo de correção e exclusão a pedido do titular definido (pode ser manual no início)
- [ ] LGPD-06 — Exclusão lógica funcionando (#1) e rotina de anonimização definida
- [ ] LGPD-07 — Escopo mínimo do log de auditoria decidido e implementado
- [ ] LGPD-08 — HTTPS obrigatório e banco de produção sem acesso público
- [ ] LGPD-09 — Controlador e encarregado nomeados (depende da PA-04)

## Produção mínima
- [ ] Provedor de deploy escolhido (PA-05)
- [ ] `DEBUG=False` e `ALLOWED_HOSTS` restrito (RNF-02)
- [ ] Backup diário com restauração testada (RNF-05)
- [ ] Log de erros com rastreio de exceções (RNF-10)
- [ ] Banco com dados reais separado do banco de demonstração; o comando de dados fictícios recusa rodar nele

## Critério de aceite
- [ ] Todos os itens marcados ou, se algum for dispensado, com o motivo e quem decidiu registrados
