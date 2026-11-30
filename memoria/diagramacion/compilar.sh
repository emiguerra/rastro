#!/bin/zsh
# Compila la memoria y arma el visualizador (memoria.html).
# OJO: ya NO corre limpiar.py. El texto vigente vive en limpias/ (secciones/ quedó
# atrás) y limpiar.py lo sobrescribiría. Ver editor/ROAST.md, riesgo 1.
cd "$(dirname "$0")"
# reglas.json siempre válido (Typst no puede capturar un JSON roto)
python3 -c "import json,sys; json.load(open('editor/reglas.json'))" 2>/dev/null || echo '{}' > editor/reglas.json
echo "· PDF…"
typst compile memoria.typ memoria-full.pdf --font-path fonts --root .. || exit 1
echo "· páginas PNG…"
rm -f pag-*.png
typst compile memoria.typ "pag-{p}.png" --font-path fonts --root .. --ppi 80 || exit 1
echo "· galería…"
python3 galeria.py
echo "OK · abre memoria.html"
