#!/usr/bin/env python3
"""Genera perfiles-todos.typ: un perfil digital (pantalla) por participante, con TODAS
sus capturas, desde la copia offline local (cero egress). Correr: python3 perfil.py
"""
import json, os, shutil, datetime

AQUI = os.path.dirname(os.path.abspath(__file__))
OFF = "/Users/emiliaguerra/Desktop/rastro-space/rastro/offline"
DEST = os.path.join(AQUI, "fotos-cap")
os.makedirs(DEST, exist_ok=True)

PART = [("matbutom", "Mateo"), ("amargossa", "Maite"), ("Marcela", "Marcela"),
        ("Fernando", "Fernando"), ("Augus", "Augusto"), ("cifuvelez", "Santiago"),
        ("Mon", "Monserrat")]

urls = json.load(open(os.path.join(OFF, "urls.json")))
caps = json.load(open(os.path.join(OFF, "datos/capturas.json")))
perf = json.load(open(os.path.join(OFF, "datos/perfiles.json")))
rec = json.load(open(os.path.join(OFF, "datos/recuerdos.json"))) if os.path.exists(os.path.join(OFF, "datos/recuerdos.json")) else []

def local(u):
    p = urls.get(u)
    return os.path.join(OFF, p) if p else None

def fh(iso):
    try:
        return datetime.datetime.fromisoformat(iso).strftime("%d.%m · %H:%M")
    except Exception:
        return ""

def miles(n):
    try: return f"{int(n):,}".replace(",", ".")
    except: return None

bloques = []
for alias, nombre in PART:
    mios = [c for c in caps if c.get("alias") == alias and not c.get("prueba")]
    mios.sort(key=lambda c: c.get("taken_at") or c.get("created_at") or "")
    items = []
    for i, c in enumerate(mios):
        src = local(c.get("back_url"))
        meta = fh(c.get("taken_at") or c.get("created_at") or "")
        if src and os.path.exists(src):
            dst = os.path.join(DEST, f"{alias}-{i}.jpg")
            shutil.copyfile(src, dst)
            items.append(f'("fotos-cap/{alias}-{i}.jpg", "{meta}")')
        else:
            items.append(f'(none, "{meta}")')
    # rostro
    pr = next((p for p in perf if p.get("alias") == alias), None)
    rostro = "none"
    if pr and pr.get("rostro_url"):
        rs = local(pr["rostro_url"])
        if rs and os.path.exists(rs):
            rd = os.path.join(DEST, f"{alias}-rostro.jpg"); shutil.copyfile(rs, rd)
            rostro = f'"fotos-cap/{alias}-rostro.jpg"'
    # galería total
    rr = next((r for r in rec if r.get("alias") == alias), None)
    ngal = f'"{miles(rr.get("total_fotos"))}"' if rr and rr.get("total_fotos") else "none"
    bloques.append(
        f'#perfil(alias: "{alias}", rostro: {rostro}, n_cap: {len(mios)}, n_gal: {ngal},\n'
        f'  items: ({", ".join(items)}))')
    print(f"· {alias} ({nombre}): {len(mios)} capturas")

with open(os.path.join(AQUI, "perfiles-todos.typ"), "w", encoding="utf-8") as f:
    f.write('#import "perfil-lib.typ": perfil\n\n')
    f.write("\n".join(bloques) + "\n")
print(f"\nOK -> perfiles-todos.typ ({len(bloques)} perfiles)")
