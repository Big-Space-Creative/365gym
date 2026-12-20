#!/usr/bin/env bash
# Aplica no GitHub a reorganização do backlog para o MVP - Vitrine.
# Descrita em docs/processo-de-desenvolvimento.md (seção 2) e em README.md desta pasta.
#
# Requisitos: gh autenticado com permissão de escrita em Issues no repositório.
# Uso, da raiz do repositório:  bash docs/replanejamento-mvp/aplicar.sh
# Pode ser rodado de novo: issue já criada (mesmo título) não é duplicada.
set -euo pipefail

REPO="repos/Big-Space-Creative/365gym"
DIR="$(cd "$(dirname "$0")" && pwd)"
C="$DIR/corpos"
DATA="2026-12-15"

# Os marcos são identificados pelo título atual, não pelo número, para não
# renomear o marco errado se alguém tiver mexido neles antes.
milestone_number() {
  gh api "$REPO/milestones?state=all&per_page=100" --jq ".[] | select(.title==\"$1\") | .number"
}

rename_milestone() { # titulo_atual titulo_novo descricao
  local n
  n="$(milestone_number "$1")"
  if [ -z "$n" ]; then
    n="$(milestone_number "$2")"
    [ -n "$n" ] && { echo "marco já renomeado: $2"; return; }
    echo "ERRO: marco '$1' não encontrado" >&2; exit 1
  fi
  gh api -X PATCH "$REPO/milestones/$n" -f title="$2" -f description="$3" --jq '"marco \(.number): \(.title)"'
}

echo "== Marcos"
rename_milestone "M0 - Fundação" "MVP - Vitrine (dados fictícios)" \
  "Login por papel e telas somente leitura (agenda do aluno, turmas do professor), com cadastros pelo Django admin e dados fictícios. RF-01 (login), RF-03, RF-06, RF-10, RF-11, RF-12, RF-14."
rename_milestone "M1 - Autenticação e papéis" "Inc. 1 - Presença" \
  "Aulas por data (ADR #13), chamada do professor e histórico de frequência do aluno, sobre as telas do MVP. RF-07, RF-04."
rename_milestone "M2 - Cadastros do administrador" "Inc. 2 - Evolução" \
  "Avaliações e observações do professor, visíveis ao aluno. Bloqueado pela PA-01. RF-08, RF-09, RF-05."
rename_milestone "M3 - Agenda" "Inc. 3 - Conta do usuário" \
  "Recuperação de senha por e-mail, edição dos próprios dados e provedor de e-mail real. RF-01 (recuperação), RF-02."
rename_milestone "M4 - Presença" "Inc. 4 - Relatórios" \
  "Relatório de frequência por turma e período. Depende do Inc. 1. RF-13."
rename_milestone "M5 - Evolução" "Inc. 5 - Cadastros por telas próprias" \
  "Só se o Django admin não bastar para a academia: telas próprias de cadastro de pessoas, turmas e matrículas."
rename_milestone "M6 - Relatórios" "Portão - Antes de dados reais" \
  "Obrigatório antes do primeiro aluno real, inclusive em teste: LGPD-01 a LGPD-09 e produção mínima (RNF-02, RNF-05, RNF-10, PA-05). Independe dos incrementos."

MVP="$(milestone_number "MVP - Vitrine (dados fictícios)")"
PRES="$(milestone_number "Inc. 1 - Presença")"
CONTA="$(milestone_number "Inc. 3 - Conta do usuário")"
PORTAO="$(milestone_number "Portão - Antes de dados reais")"

echo "== Issues existentes: marco"
move() { gh api -X PATCH "$REPO/issues/$1" -F milestone="$2" --jq '"#\(.number) -> \(.milestone.title)"'; }
for i in 8 6 10 11 18 5 3 12 1 14 16; do move "$i" "$MVP"; done
move 13 "$PRES"
for i in 2 4 17; do move "$i" "$CONTA"; done
move 15 "$PORTAO"

echo "== Issues existentes: corpo"
# Reescritas completas
for i in 14 16 18; do
  gh api -X PATCH "$REPO/issues/$i" -F body=@"$C/$i.md" --jq '"#\(.number) corpo reescrito"'
done

# Nota de replanejamento no topo, sem apagar o texto original.
# Não repete a nota se o script for rodado de novo.
prepend() { # numero texto
  local body
  body="$(gh api "$REPO/issues/$1" --jq '.body')"
  if grep -q "Replanejamento ($DATA)" <<<"$body"; then echo "#$1 já tem a nota"; return; fi
  printf '> **Replanejamento (%s):** %s\n\n%s\n' "$DATA" "$2" "$body" > "$DIR/.tmp-body.md"
  gh api -X PATCH "$REPO/issues/$1" -F body=@"$DIR/.tmp-body.md" --jq '"#\(.number) nota adicionada"'
  rm -f "$DIR/.tmp-body.md"
}

prepend 8  "continua no **MVP - Vitrine** e é a prioridade 1: é a decisão mais difícil de desfazer, e fica mais cara depois que houver dados."
prepend 6  "continua no **MVP - Vitrine**."
prepend 11 "continua no **MVP - Vitrine**, mas não bloqueia nenhuma outra issue."
prepend 10 "continua no **MVP - Vitrine**, em versão enxuta (uma ou duas páginas). Precisa estar aceita antes da primeira tela de exibição, não antes da #8."
prepend 5  "movida para o **MVP - Vitrine**. Sem login não há tela por papel. Depois do login, o aluno cai na própria agenda e o professor nas próprias turmas."
prepend 12 "movida para o **MVP - Vitrine**."
prepend 3  "movida para o **MVP - Vitrine**. Mesmo com telas só de leitura, o aluno não pode ver a agenda de outro aluno nem o professor a turma de outro professor (RNF-03). A ADR pode ser curta. Como a Turma passa a existir no MVP, a regra do professor é testada na issue de turmas do professor."
prepend 1  "movida para o **MVP - Vitrine**. O MVP usa dados fictícios, mas os dados reais vão entrar nestas mesmas tabelas, então a LGPD de modelagem (LGPD-01, LGPD-02, LGPD-06) continua aqui: fazer agora é mais barato do que migrar depois. Antes de começar, decidir e registrar se é preciso perfil separado ou se o \`User\` com papel basta para o MVP."
prepend 13 "movida para o **Inc. 1 - Presença**. No MVP a grade semanal é exibida direto dos horários da turma (#14), sem aulas por data, então esta ADR **não bloqueia mais a #14**. Ela passa a partir do modelo de Turma já existente e deve descrever a migração dele. O critério \"nenhum modelo de Turma antes da ADR\" vale agora para os modelos de aula por data e de chamada."
prepend 15 "movida para o **Portão - Antes de dados reais**. O MVP usa só dados fictícios; esta issue é obrigatória antes do primeiro aluno real, inclusive em teste."
prepend 2  "movida para o **Inc. 3 - Conta do usuário**. No MVP, os dados são cadastrados e corrigidos pelo administrador no Django admin."
prepend 4  "movida para o **Inc. 3 - Conta do usuário**. No MVP, a senha é definida e redefinida pelo administrador no Django admin."
prepend 17 "movida para o **Inc. 3 - Conta do usuário**. O marco M8 - Produção deixou de existir: deploy, HTTPS, backup e log de erros estão no Portão."

echo "== Issues novas"
create() { # titulo arquivo marco labels...
  local title="$1" file="$2" ms="$3"; shift 3
  local existing
  existing="$(gh api "$REPO/issues?state=all&per_page=100" --jq ".[] | select(.title==\"$title\") | .number")"
  if [ -n "$existing" ]; then echo "já existe: #$existing $title"; return; fi
  local args=()
  for l in "$@"; do args+=(-f "labels[]=$l"); done
  gh api "$REPO/issues" -f title="$title" -F body=@"$C/$file" -F milestone="$ms" "${args[@]}" \
    --jq '"#\(.number) \(.title)"'
}
create "Matrícula de alunos em turmas pelo Django admin (RF-12)" nova-matricula.md "$MVP" feat area:turmas
create "Agenda semanal do aluno, somente leitura (RF-03)" nova-agenda-aluno.md "$MVP" feat area:turmas area:ui
create "Turmas do professor com lista de alunos, somente leitura (RF-06)" nova-turmas-professor.md "$MVP" feat area:turmas area:ui
create "Comando de carga de dados fictícios para a demonstração" nova-dados-ficticios.md "$MVP" chore area:infra
create "Portão: checklist obrigatório antes do primeiro aluno real" nova-portao.md "$PORTAO" chore area:lgpd aguarda-cliente

echo "== Marcos que ficaram vazios"
for t in "M7 - LGPD" "M8 - Produção"; do
  n="$(milestone_number "$t")"
  [ -z "$n" ] && { echo "já removido: $t"; continue; }
  abertas="$(gh api "$REPO/milestones/$n" --jq '.open_issues + .closed_issues')"
  if [ "$abertas" = "0" ]; then
    gh api -X DELETE "$REPO/milestones/$n" && echo "removido: $t"
  else
    echo "MANTIDO: $t ainda tem $abertas issue(s); verifique à mão" >&2
  fi
done

echo
echo "Pronto. Falta à mão, no quadro do Project 8: Priority das issues novas (P1) e"
echo "P2 para #2, #4, #13 e #17, que saíram do MVP."
