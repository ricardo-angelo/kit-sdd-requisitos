# Revisão de verificabilidade: rascunho US-04 e US-06
Gerado pelo agente revisor-verificabilidade. Só relata; não altera os arquivos.

| Critério | EARS? | Testável sem perguntar? | Termo vago? | Conflito? | Veredito | Reescrita sugerida |
|---|---|---|---|---|---|---|
| US-04 c1: cancelar com 2h ou mais libera o ativo | sim | não: "2h antes" de quê? | não | **sim**: a US-04 atual do épico diz "liberar imediatamente" sem limite de tempo | ajustar | "Quando o solicitante cancelar com 2h ou mais antes do **início do período**, o sistema deve mudar a reserva para cancelada e liberar o período do ativo." Atualizar a US-04 do épico. |
| US-04 c2: só solicitante ou gestor cancela | sim | sim | não | não | ok | |
| US-06 c1: pedido com menos de 2h aguarda o gestor | sim | **não**: qual situação a reserva assume? | não | **sim**: o domínio não tem situação para "aguardando decisão" | ajustar | Criar a situação "cancelamento solicitado" no domínio ou registrar o pedido à parte. Decidir com o time. |
| US-06 c2: avisar o gestor rápido | sim | **não** | **sim: "rápido"** | não | ajustar | "Quando houver pedido de cancelamento aguardando decisão, o sistema deve notificar o gestor em até **N minutos** por e-mail." N a combinar. |
| US-06 c3: gestor autoriza, reserva cancelada | sim | sim | não | não | ok | |
| US-06 c4: gestor nega, reserva mantida | sim | sim | não | não | ok | |
| (falta) gestor não responde | - | - | - | - | **lacuna** | "Se o gestor não decidir até o início do período, então o sistema deve ___." Regra a definir com o PO. |

## Resumo
- 3 de 6 critérios ok. 3 precisam de ajuste. 1 lacuna de regra.
- O achado mais importante: a regra nova das 2h **contradiz** a US-04 que já estava no épico. Sem a revisão, o dev implementaria uma das duas.
