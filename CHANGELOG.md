# Histórico de versões

Cada mudança na especificação vira um commit com o motivo (regra 6 do `CLAUDE.md`).
Este arquivo resume o que cada versão trouxe.

## v1.1 — dezembro de 2026
- Conferência automática da especificação, sem IA (`scripts/conferir_spec.py`), rodando no GitHub a cada mudança.
- A conferência achou a US-05 sem regra de negócio: marcada "RN: a definir" e a pergunta foi para `docs/DESIGN.md`.
- Rascunho da US-07 Alterar reserva proposto pela IA no pull request #1, revisado e aprovado por mim. As 6 perguntas em aberto vão para o PO antes de a história entrar no épico.

## v1.0 — dezembro de 2026
Versão enviada junto com o case técnico (RNP/USDE).

- 4 agentes, cada um com uma só tarefa: analista de histórias, revisor de verificabilidade, rastreador e gerador de testes.
- Regras comuns a todos os agentes em `CLAUDE.md`: não inventar, critérios em EARS, nada entra sem aprovação humana.
- Especificação do épico 1 (Reserva): caso de uso UC01, histórias US-01 a US-06, catálogo de regras RN-01 a RN-06 e modelo de domínio.
- Decisões, suposições e o que fica fora do MVP em `docs/DESIGN.md`.
- Demonstração completa do pedido "cancelar reserva": rascunho, revisão, rastreio, aprovação humana e 7 cenários de teste.
