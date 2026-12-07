# Rascunho: histórias do fluxo A3 (cancelar reserva)
Gerado pelo agente analista-historias a partir de UC01 A3 e do catálogo de regras.
Situação: RASCUNHO. Nada aprovado. Quem aprova é o analista de requisitos, depois o PO prioriza.

## US-04 Cancelar reserva  (origem: UC01 A3.1, A3.2; RN-05)
Como solicitante, quero cancelar uma reserva confirmada, para liberar o ativo quando o plano mudar.
- Quando o solicitante cancelar uma reserva confirmada com 2h ou mais de antecedência do início, o sistema deve mudar a reserva para cancelada e liberar o período do ativo. (2h: a validar)
- Se quem pede o cancelamento não for o solicitante nem o gestor do ativo, então o sistema deve negar a operação. (RN-05)

## US-06 Autorizar cancelamento em cima da hora  (origem: UC01 A3.3, A3.4; RN-05)
Como gestor do ativo, quero autorizar ou negar cancelamentos com menos de 2h de antecedência, para evitar que o ativo fique parado sem aviso.
- Quando o solicitante pedir o cancelamento com menos de 2h de antecedência, o sistema deve registrar o pedido e aguardar a decisão do gestor.
- Quando houver pedido de cancelamento aguardando decisão, o sistema deve avisar o gestor rápido. (prazo a validar)
- Quando o gestor autorizar, o sistema deve mudar a reserva para cancelada e liberar o período do ativo.
- Quando o gestor negar, o sistema deve manter a reserva confirmada e avisar o solicitante.

## Separação sugerida
A US-04 original juntava "alterar ou cancelar". Pelo INVEST (pequena e independente), separei:
cancelar fica aqui; alterar vira outra história, ainda sem fluxo no UC01.

## Perguntas em aberto
1. As 2h contam a partir do início do período reservado? (anotação diz só "2h antes")
2. O que é "avisar rápido"? Qual prazo e por qual canal?
3. Em que situação fica a reserva enquanto o gestor não decide? O domínio só tem pendente, confirmada e cancelada.
4. E se o gestor não responder até o início da reserva?
5. O gestor do ativo também precisa respeitar as 2h quando ele mesmo cancela?
