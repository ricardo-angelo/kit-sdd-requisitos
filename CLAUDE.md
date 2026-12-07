# Contexto do projeto (SDD): Gestão de ativos de infraestrutura (case RNP/USDE)

Projeto ilustrativo do case. Sistema legado de gestão de ativos (máquinas, espaços) em migração de RUP para Scrum.
Fonte de verdade: os arquivos Markdown em `docs/`. Código e testes derivam deles, nunca o contrário.

## Regras para qualquer agente
1. Não invente fatos, regras ou números. Se faltar informação, registre em "Perguntas em aberto" no próprio arquivo.
2. Requisitos usam frases EARS: Sempre / Quando / Enquanto / Onde / Se... então.
3. Histórias seguem INVEST e o formato "Como... quero... para...". Todo critério deve ser verificável por teste.
4. Toda história referencia o passo do caso de uso (UC) de origem e a regra de negócio (RN) que a sustenta.
5. Agentes propõem; o humano (analista de requisitos) aprova. Nada entra no backlog sem aprovação.
6. Mudanças em requisitos viram commit com motivo. Decisões ficam em `docs/DESIGN.md`.
7. Fora do escopo está sempre listado em `docs/DESIGN.md` seção "Fora do MVP".
