#!/usr/bin/env python3
"""Genera el expediente de CAPTURAS (las fotos que subieron a la app), una hoja por
participante, DESDE LA COPIA OFFLINE LOCAL (cero egress). Cada foto con su fecha y hora.
Correr:  python3 capturas-expediente.py
"""
import json, os, shutil, datetime

AQUI = os.path.dirname(os.path.abspath(__file__))
OFF = "/Users/emiliaguerra/Desktop/rastro-space/rastro/offline"
DEST = os.path.join(AQUI, "fotos-cap")
os.makedirs(DEST, exist_ok=True)

PART = [("matbutom", "Mateo"), ("amargossa", "Maite"), ("cifuvelez", "Santiago")]

urls = json.load(open(os.path.join(OFF, "urls.json")))
caps = json.load(open(os.path.join(OFF, "datos/capturas.json")))

def local(u):
    p = urls.get(u)
    return os.path.join(OFF, p) if p else None

def fh(iso):
    try:
        d = datetime.datetime.fromisoformat(iso)
        return d.strftime("%d.%m · %H:%M")
    except Exception:
        return ""

bloques = []
for alias, nombre in PART:
    mios = [c for c in caps if c.get("alias") == alias and not c.get("prueba")]
    mios.sort(key=lambda c: c.get("taken_at") or c.get("created_at") or "")
    items = []
    for i, c in enumerate(mios[:6]):
        src = local(c.get("back_url"))
        meta = fh(c.get("taken_at") or c.get("created_at") or "")
        if src and os.path.exists(src):
            dst = os.path.join(DEST, f"{alias}-{i}.jpg")
            shutil.copyfile(src, dst)
            items.append(f'("fotos-cap/{alias}-{i}.jpg", "{meta}")')
        else:
            items.append(f'(none, "{meta}")')
    sub = "las fotos que subiste a la app · la hora y el día que guardamos de cada una"
    bloques.append(
        f'#expediente(nombre: "{nombre}", alias: "{alias}", subtitulo: "{sub}",\n'
        f'  items: ({", ".join(items)}))')
    print(f"· {alias} ({nombre}): {len([x for x in items if 'none' not in x])} fotos")

with open(os.path.join(AQUI, "capturas-todos.typ"), "w", encoding="utf-8") as f:
    f.write('#set page(width: 210mm, height: 297mm, margin: 14mm, fill: white)\n')
    f.write('#import "expediente-lib.typ": expediente\n\n')
    f.write("\n#pagebreak()\n".join(bloques) + "\n")
print(f"\nOK -> capturas-todos.typ ({len(bloques)} hojas)")
