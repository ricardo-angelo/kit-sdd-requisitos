# Demonstração: cancelar reserva com o kit SDD
Exemplo ilustrativo. As respostas do PO são simuladas. Feito com apoio de IA (Claude).

## Ponto de partida
O PO pediu: "quero cancelar reserva; até 2h antes libera; depois disso o gestor autoriza; avisa o gestor rápido".
Registrei isso como fluxo A3 em `docs/specs/uc01-reservar-ativo.md`.

## O que cada etapa produziu
| Etapa | Quem | Arquivo | O que achou |
|---|---|---|---|
| 1. Histórias | agente analista-historias | `docs/specs/rascunho-us-04-cancelar.md` | 2 histórias e 5 perguntas em aberto |
| 2. Revisão | agente revisor-verificabilidade | `docs/demo/02-revisao-verificabilidade.md` | "rápido" é vago; a regra das 2h contradiz a US-04 antiga; falta regra se o gestor não responder |
| 3. Rastreio | agente rastreador-uc-us | `docs/demo/03-rastreio.md` | regra fora do catálogo; domínio sem situação para o pedido |
| 4. Aprovação | eu (analista) com o PO | `docs/demo/04-aprovacao-humana.md` | o PO respondeu as perguntas e eu aprovei o texto |
| 5. Testes | agente gerador-casos-teste | `docs/tests/us-04-us-06-cancelar.feature` | 7 cenários para o QA revisar |
| 6. Especificação | eu | `epico-01-reserva.md`, `regras-negocio.md`, `dominio.md` | US-04 revisada, US-06 nova, RN-06, domínio atualizado |

## Mensagem
Uma anotação de 4 linhas tinha 1 contradição, 1 termo vago e 2 regras faltando.
A IA achou antes do dev. Quem decidiu foram as pessoas: o PO respondeu e eu aprovei.

## Como rodar ao vivo no Claude Code
Abra a pasta `sdd-kit` no Claude Code e peça, um de cada vez:
1. "Use o agente analista-historias no fluxo A3 do UC01."
2. "Use o agente revisor-verificabilidade no rascunho da US-04."
3. "Use o agente rastreador-uc-us no fluxo A3."
4. (você responde as perguntas e aprova)
5. "Use o agente gerador-casos-teste nos critérios aprovados."
O resultado ao vivo pode variar um pouco do que está salvo aqui.
