# Rastreio UC01 A3 -> história -> regra -> domínio
Gerado pelo agente rastreador-uc-us.

| Passo do UC | História | Regra | Entidade | Situação |
|---|---|---|---|---|
| A3.1 Solicitante pede o cancelamento | US-04, US-06 | RN-05 | Reserva, Usuario | ok |
| A3.2 Até 2h antes, cancela e libera | US-04 c1 | **nenhuma** | Reserva | lacuna: a regra das 2h não está no catálogo |
| A3.3 Menos de 2h, precisa do gestor | US-06 c1, c3, c4 | **nenhuma** | Reserva | lacuna: regra fora do catálogo; situação da reserva não existe no domínio |
| A3.4 Avisa o gestor | US-06 c2 | nenhuma | Notificacao | lacuna: o tipo "cancelamento" não está em Notificacao.tipo |

## Lacunas encontradas
1. Criar RN-06 no catálogo: "Cancelamento com menos de 2h do início exige autorização do gestor do ativo." (a validar)
2. Domínio: incluir a situação do pedido de cancelamento e o tipo de notificação "cancelamento".
3. Nenhum passo do A3 ficou sem história.
