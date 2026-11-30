#!/usr/bin/env python3
"""Limpia secciones/*.md para el visualizador: deja solo el texto final.
Quita: notas de Origen, pendientes ⚠️, referencias cruzadas (ver §…), enlaces
internos y emojis de estado. NO toca los archivos originales; escribe en limpias/.
"""
import os, re, glob

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(os.path.dirname(HERE), "secciones")
OUT = os.path.join(HERE, "limpias")
os.makedirs(OUT, exist_ok=True)

def limpiar(md):
    md = re.sub(r"[✅❌↻]", "", md)                      # emojis de estado
    # quita bloques editoriales enteros (Origen / pendientes)
    bloques = re.split(r"\n\s*\n", md)
    bloques = [b for b in bloques if "⚠️" not in b and "Origen:" not in b]
    md = "\n\n".join(bloques)
    # enlaces markdown: "ver [txt](dest)" fuera; "[txt](dest)" -> txt
    md = re.sub(r"\bver\s+\[[^\]]+\]\([^)]+\)", "", md, flags=re.I)
    md = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", md)
    # referencias cruzadas entre paréntesis
    md = re.sub(r"\s*\((?:ver\s+)?[^()]*§[^()]*\)", "", md)
    md = re.sub(r"\s*\(ver[^()]*\)", "", md)
    # "Ver §X." suelto
    md = re.sub(r"\bVer\s+§[^.\n]*\.\s*", "", md)
    # §refs sueltas que quedan dentro de frases → se quitan con cuidado
    md = re.sub(r"\s*\(§[^)]*\)", "", md)
    md = re.sub(r"\s*§\s*[0-9][0-9A-Za-z.]*", "", md)
    # limpiezas finales
    md = re.sub(r"\s*\(\s*\)", "", md)            # paréntesis vacíos (y su espacio)
    md = re.sub(r"«\s+", "«", md)
    md = re.sub(r"[ \t]{2,}", " ", md)
    md = re.sub(r" +([.,;:)\]»?!])", r"\1", md)   # espacio antes de puntuación (al final)
    md = re.sub(r"\n{3,}", "\n\n", md)
    return md.strip() + "\n"

n = 0
for ruta in glob.glob(os.path.join(SRC, "*.md")):
    with open(ruta, encoding="utf-8") as f:
        md = f.read()
    with open(os.path.join(OUT, os.path.basename(ruta)), "w", encoding="utf-8") as f:
        f.write(limpiar(md))
    n += 1
print(f"OK · {n} secciones limpiadas -> {OUT}")
