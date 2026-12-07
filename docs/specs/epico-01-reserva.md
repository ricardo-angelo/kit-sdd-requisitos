# Épico 1: Reserva e uso de ativos

## US-01 Consultar disponibilidade  (origem: UC01 passos 1-2; RN-02)
Como solicitante, quero ver quais máquinas e espaços estão livres em um período, para escolher sem precisar ligar para ninguém.
- Quando o solicitante informa tipo, data e horário válidos, o sistema deve listar apenas ativos livres no período.
- Se o ativo estiver em indisponibilidade no período, então o sistema não deve listá-lo.
- Se a data final for anterior à inicial, então o sistema deve exibir mensagem de período inválido.

## US-02 Reservar ativo disponível  (origem: UC01 passos 3-6 e A1; RN-01, RN-04)
Como solicitante, quero reservar um ativo disponível, para garantir o uso quando precisar.
- Quando o solicitante confirma e o ativo está livre, o sistema deve registrar a reserva como confirmada.
- Sempre que registrar uma reserva, o sistema deve guardar solicitante, ativo, período e finalidade.
- Se a finalidade não for informada, então o sistema deve impedir a confirmação e indicar o campo.
- Se o ativo foi reservado por outro usuário no período, então o sistema deve informar o conflito sem perder os dados digitados e sugerir até 3 horários ou ativos equivalentes livres. (fluxo A1)

## US-03 Reserva com aprovação  (origem: UC01 A2; RN-03)
Como gestor do ativo, quero aprovar ou recusar reservas de ativos que exigem aprovação, para controlar o uso dos ativos críticos.
- Onde o ativo exigir aprovação, o sistema deve registrar a reserva como pendente.
- Quando o gestor aprovar, o sistema deve mudar a reserva para confirmada e notificar o solicitante.
- Quando o gestor recusar, o sistema deve cancelar a reserva e exigir um motivo.

## US-04 Cancelar reserva  (origem: UC01 A3.1-A3.2; RN-05, RN-06) [revisada na demonstração]
Como solicitante, quero cancelar uma reserva confirmada, para liberar o ativo quando o plano mudar.
- Quando o solicitante cancelar com 2h ou mais antes do início do período, o sistema deve mudar a reserva para cancelada e liberar o período do ativo.
- Se quem pede o cancelamento não for o solicitante nem o gestor do ativo, então o sistema deve negar a operação.
(Alterar reserva virou história separada, ainda sem fluxo no UC01.)

## US-05 Confirmação e lembretes  (origem: UC01 passo 7; RN: a definir)
Como solicitante, quero receber confirmação e lembrete da reserva, para não perder o horário.
- Quando a reserva for confirmada, o sistema deve enviar e-mail de confirmação.
- Quando faltarem 24 horas para o início, o sistema deve enviar lembrete (prazo a validar).

## US-06 Autorizar cancelamento em cima da hora  (origem: UC01 A3.3-A3.4; RN-05, RN-06) [criada na demonstração]
Como gestor do ativo, quero autorizar ou negar cancelamentos com menos de 2h de antecedência, para evitar que o ativo fique parado sem aviso.
- Quando o solicitante pedir o cancelamento com menos de 2h do início, o sistema deve registrar o pedido e manter a reserva confirmada até a decisão do gestor.
- Quando houver pedido aguardando decisão, o sistema deve enviar e-mail ao gestor em até 15 minutos.
- Quando o gestor autorizar, o sistema deve mudar a reserva para cancelada e liberar o período do ativo.
- Quando o gestor negar, o sistema deve manter a reserva confirmada e avisar o solicitante.
- Se o gestor não decidir até o início do período, então o sistema deve manter a reserva confirmada.
