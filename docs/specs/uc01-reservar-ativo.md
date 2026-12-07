# UC01 Reservar ativo (modelo original, RUP)
Ator: Solicitante. Ator secundário: Gestor do ativo. Pré: autenticado. Pós: reserva registrada e solicitante notificado.

## Fluxo principal
1. Solicitante informa tipo de ativo, data e horário.
2. Sistema lista ativos disponíveis no período.
3. Solicitante escolhe um ativo.
4. Sistema exibe resumo e regras de uso.
5. Solicitante informa finalidade e confirma.
6. Sistema valida regras e registra a reserva como confirmada.
7. Sistema envia confirmação.

## A1 Conflito de horário (passo 6)
A1.1 Sistema informa o conflito. A1.2 Sugere horários/ativos equivalentes. A1.3 Volta ao passo 2.

## A2 Ativo sob aprovação (passo 6)
A2.1 Registra reserva como pendente. A2.2 Notifica o gestor. A2.3 Termina com confirmação posterior.

## A3 Cancelar reserva (após o passo 7)
Anotação da conversa com o PO (exemplo da demonstração, regra a validar):
A3.1 Solicitante pede o cancelamento de uma reserva confirmada.
A3.2 Até 2h antes do início, o sistema cancela e libera o ativo.
A3.3 Com menos de 2h, o cancelamento precisa da autorização do gestor do ativo.
A3.4 O sistema avisa o gestor rápido.
