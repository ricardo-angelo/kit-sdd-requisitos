"""Confere a forma da especificação aprovada (docs/specs/epico-*.md).

Não usa IA. Roda a cada mudança no GitHub e localmente:
    python scripts/conferir_spec.py

Regras conferidas (vêm do CLAUDE.md):
  1. Toda história tem a origem no caso de uso: "(origem: UC...".
  2. Toda história cita uma regra de negócio (RN-xx) ou declara "RN: a definir".
  3. Todo critério começa com uma palavra do EARS: Quando, Se, Onde, Sempre, Enquanto.

Falha (código 1) se alguma regra for quebrada. "RN: a definir" passa, mas
aparece como pendência, para não esconder a lacuna.
"""
import glob
import re
import sys

EARS = ("Quando", "Se ", "Onde", "Sempre", "Enquanto")

erros, pendencias, historias, criterios = [], [], 0, 0

for arq in sorted(glob.glob("docs/specs/epico-*.md")):
    atual = None
    for n, linha in enumerate(open(arq, encoding="utf-8"), 1):
        linha = linha.rstrip("\n")
        m = re.match(r"## (US-\d+)", linha)
        if m:
            atual = m.group(1)
            historias += 1
            if "(origem: UC" not in linha:
                erros.append(f"{arq}:{n} {atual} sem origem no caso de uso")
            if "RN: a definir" in linha:
                pendencias.append(f"{arq}:{n} {atual} ainda sem regra de negócio (a definir)")
            elif not re.search(r"RN-\d+", linha):
                erros.append(f"{arq}:{n} {atual} sem regra de negócio (RN-xx)")
            continue
        if atual and linha.startswith("- "):
            criterios += 1
            if not linha[2:].startswith(EARS):
                erros.append(f"{arq}:{n} {atual} critério fora do EARS: {linha[2:60]}...")

print(f"{historias} histórias e {criterios} critérios conferidos.")
for p in pendencias:
    print("PENDENTE:", p)
for e in erros:
    print("ERRO:", e)
if historias == 0:
    print("ERRO: nenhuma história encontrada em docs/specs/epico-*.md")
    sys.exit(1)
sys.exit(1 if erros else 0)
