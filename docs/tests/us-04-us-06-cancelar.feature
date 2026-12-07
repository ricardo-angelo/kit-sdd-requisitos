# language: pt
# Gerado pelo agente gerador-casos-teste a partir dos critérios aprovados (docs/demo/04-aprovacao-humana.md).
# O QA revisa e é dono dos testes finais.

Funcionalidade: Cancelar reserva (US-04 e US-06)

  Contexto:
    Dado que existe o ativo "Laboratório 3" com gestor "Gestor A"
    E o solicitante "Ana" tem uma reserva confirmada do "Laboratório 3" que começa às 14h

  # US-04 c1 (positivo)
  Cenário: Cancelar com antecedência libera o ativo
    Dado que agora são 11h
    Quando "Ana" cancela a reserva
    Então a reserva fica "cancelada"
    E o período das 14h fica livre para outra reserva

  # US-04 c2 (negativo)
  Cenário: Outra pessoa não consegue cancelar
    Quando "Bruno", que não é solicitante nem gestor, tenta cancelar a reserva
    Então o sistema nega a operação
    E a reserva continua "confirmada"

  # US-06 c1 (positivo)
  Cenário: Cancelamento em cima da hora vira pedido ao gestor
    Dado que agora são 13h
    Quando "Ana" pede o cancelamento
    Então o pedido fica registrado aguardando o gestor
    E a reserva continua "confirmada"

  # US-06 c2 (positivo)
  Cenário: Gestor recebe o aviso do pedido
    Dado que "Ana" pediu o cancelamento às 13h
    Então "Gestor A" recebe um e-mail até 13h15

  # US-06 c3 (positivo)
  Cenário: Gestor autoriza o cancelamento
    Dado que existe pedido de cancelamento aguardando decisão
    Quando "Gestor A" autoriza
    Então a reserva fica "cancelada"
    E o período das 14h fica livre

  # US-06 c4 (negativo)
  Cenário: Gestor nega o cancelamento
    Dado que existe pedido de cancelamento aguardando decisão
    Quando "Gestor A" nega
    Então a reserva continua "confirmada"
    E "Ana" é avisada da decisão

  # US-06 c5 (negativo)
  Cenário: Gestor não responde a tempo
    Dado que existe pedido de cancelamento aguardando decisão
    Quando chegam as 14h sem decisão do gestor
    Então a reserva continua "confirmada"
