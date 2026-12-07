# Rascunho: US-07 Alterar reserva
Feito pela IA (Claude) seguindo o agente `analista-historias`.
Situação: RASCUNHO. Nada aprovado. Quem aprova é o analista de requisitos, no pull request; depois o PO prioriza.

Contexto: a US-04 original juntava "alterar ou cancelar". Ao separar (ver `rascunho-us-04-cancelar.md`), cancelar ganhou fluxo (A3) e alterar ficou sem fluxo no UC01.

## US-07 Alterar reserva  (origem: a definir, o UC01 não tem fluxo de alteração; RN-01, RN-05)
Como solicitante, quero alterar o período ou o ativo de uma reserva confirmada, para ajustar quando o plano mudar sem perder a reserva.
- Quando o solicitante alterar o período e o ativo estiver livre no novo período, o sistema deve atualizar a reserva e mantê-la confirmada. (a validar)
- Se o novo período conflitar com outra reserva confirmada, então o sistema deve manter a reserva original e informar o conflito. (RN-01)
- Se quem pede a alteração não for o solicitante nem o gestor do ativo, então o sistema deve negar a operação. (RN-05 fala de cancelar; a validar se vale para alterar)

## Perguntas em aberto
1. O UC01 não tem fluxo de alteração. Registro como fluxo A4?
2. Trocar o ativo é uma alteração ou um cancelamento seguido de nova reserva?
3. Se o novo ativo exigir aprovação, a reserva volta para pendente?
4. Existe prazo mínimo para alterar, como as 2h do cancelamento (RN-06)?
5. A RN-05 (só solicitante ou gestor) vale também para alterar?
6. Quem é avisado da alteração: só o solicitante ou também o gestor do ativo?
