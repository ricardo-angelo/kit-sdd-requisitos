# Kit SDD: de caso de uso (RUP) a histórias testáveis, com agentes de IA

Kit montado para o case técnico de Analista de Requisitos (RNP/USDE).
Mostra como migrar requisitos de um sistema legado documentado em RUP para o Scrum, usando a especificação como fonte única da verdade e agentes de IA (Claude Code) que propõem, enquanto as pessoas decidem.

**Em 1 minuto:** o agente revisor achando problemas num rascunho (56 s, sem som, com legendas). Clique na imagem para assistir.

[![Vídeo: o agente revisor achando problemas num rascunho](docs/demo/video_revisor_capa.png)](docs/demo/video_revisor.mp4)

Montado a partir da resposta real do agente, rodada em 07/12/2026.

> Exemplo ilustrativo. O sistema (gestão de ativos: máquinas e espaços), as regras e as respostas do PO são simulados.
> Feito com apoio de IA (Claude). Todo o conteúdo foi revisado por mim.

## O fluxo

```
Caso de uso (legado)
  -> agente analista-historias      rascunha histórias e critérios
  -> agente revisor-verificabilidade aponta o que não dá para testar
  -> agente rastreador-uc-us        confere se nenhum passo se perdeu
  -> APROVAÇÃO HUMANA               analista e PO decidem
  -> agente gerador-casos-teste     sugere cenários para o QA revisar
  -> lista do que fazer -> squad
```

## Onde está cada coisa

| Pasta | Conteúdo |
|---|---|
| `CLAUDE.md` | Regras que todo agente segue (não inventar, critérios em EARS, nada entra sem aprovação humana). |
| `.claude/agents/` | Os 4 agentes, cada um com uma só tarefa. |
| `docs/specs/` | A especificação: caso de uso, épico com histórias, catálogo de regras e modelo de domínio. |
| `docs/DESIGN.md` | Decisões, suposições, o que fica fora do MVP e perguntas em aberto. |
| `docs/demo/` | Um exemplo completo rodado no kit: o pedido "cancelar reserva", do rascunho à aprovação. |
| `docs/tests/` | Cenários de teste (Gherkin) gerados a partir dos critérios aprovados. |
| `prompts/` | Pedidos prontos para usar cada agente. |
| `scripts/` | Conferência automática da especificação, sem IA. |

## Comece pelo exemplo

Leia `docs/demo/README.md`. Um pedido de 4 linhas do PO tinha 1 contradição, 1 termo vago e 2 regras faltando.
Os agentes acharam isso antes do desenvolvimento; o PO respondeu e eu aprovei o texto.

## Como rodar

1. Instale o [Claude Code](https://claude.com/claude-code) e abra esta pasta.
2. Peça, um de cada vez:
   - "Use o agente analista-historias no fluxo A3 do UC01."
   - "Use o agente revisor-verificabilidade no arquivo docs/demo/ao-vivo.md."
   - "Use o agente rastreador-uc-us no fluxo A3."
   - Responda as perguntas em aberto e aprove o texto.
   - "Use o agente gerador-casos-teste nos critérios aprovados."

O resultado pode variar um pouco a cada execução. Por isso existe a revisão humana.

## Duas proteções além da IA

**Conferência automática (sem IA).** A cada mudança, o GitHub roda `scripts/conferir_spec.py`.
Ele confere a forma do épico: toda história tem origem no caso de uso, cita uma regra (RN) e tem critérios em EARS.
Se faltar algo, a mudança fica vermelha. Na primeira execução ele achou uma lacuna real: a US-05 estava sem regra. Ela ficou marcada como pendente, com a pergunta em `docs/DESIGN.md`.
Para rodar no seu computador: `python scripts/conferir_spec.py`.

**Aprovação humana como pull request.** A IA propõe numa branch e abre um pull request. Eu reviso e faço o merge.
Exemplo real: o [pull request #1](https://github.com/ricardo-angelo/kit-sdd-requisitos/pull/1), com o rascunho da US-07 Alterar reserva e 6 perguntas para o PO.

## Autor

Ricardo Angelo Gomes Souza · [LinkedIn](https://www.linkedin.com/in/ricardoangelo)
