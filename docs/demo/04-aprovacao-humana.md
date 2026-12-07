# Aprovação humana (papel do analista de requisitos)
Nesta etapa nenhum agente decide. O analista leva as perguntas ao PO, fecha a regra e revisa o texto.
**Respostas SIMULADAS para a demonstração.** Num projeto real, vêm da conversa com o PO.

| Pergunta | Resposta (simulada) |
|---|---|
| As 2h contam a partir de quando? | Do início do período reservado. |
| "Avisar rápido" é quanto? | E-mail ao gestor em até 15 minutos. |
| Situação da reserva enquanto o gestor decide? | Continua confirmada; o pedido fica registrado à parte. |
| Gestor não responde até o início? | A reserva continua confirmada. |
| O gestor respeita as 2h? | Não. O gestor cancela a qualquer momento. |

## Decisão
- US-04 e US-06 aprovadas com as reescritas do revisor e as respostas acima.
- RN-06 entra no catálogo. Domínio ganha o tipo de notificação "cancelamento".
- Próximo passo: o PO decide em que sprint entram.

## Critérios aprovados
**US-04**
- c1: Quando o solicitante cancelar com 2h ou mais antes do início do período, o sistema deve mudar a reserva para cancelada e liberar o período do ativo.
- c2: Se quem pede o cancelamento não for o solicitante nem o gestor do ativo, então o sistema deve negar a operação.

**US-06**
- c1: Quando o solicitante pedir o cancelamento com menos de 2h do início, o sistema deve registrar o pedido e manter a reserva confirmada até a decisão do gestor.
- c2: Quando houver pedido aguardando decisão, o sistema deve enviar e-mail ao gestor em até 15 minutos.
- c3: Quando o gestor autorizar, o sistema deve mudar a reserva para cancelada e liberar o período do ativo.
- c4: Quando o gestor negar, o sistema deve manter a reserva confirmada e avisar o solicitante.
- c5: Se o gestor não decidir até o início do período, então o sistema deve manter a reserva confirmada.
