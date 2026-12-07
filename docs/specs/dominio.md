# Modelo de domínio (v1)
Entidades: Usuario, Ativo (generalização: Maquina, Espaco), Reserva, Indisponibilidade, Notificacao.
- Usuario 1 --- 0..* Reserva
- Ativo 1 --- 0..* Reserva
- Ativo 1 --- 0..* Indisponibilidade
- Reserva 1 --- 0..* Notificacao
Reserva.situacao: pendente | confirmada | cancelada.
PedidoCancelamento (demonstração): Reserva 1 --- 0..1 PedidoCancelamento; decisao: aguardando | autorizado | negado.
Notificacao.tipo: confirmacao | lembrete | cancelamento.
