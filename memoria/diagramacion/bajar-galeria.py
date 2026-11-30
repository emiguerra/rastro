#!/usr/bin/env python3
"""Baja las fotos de galería (recuerdos) de cada participante desde Supabase y
genera galeria-todos.typ (una hoja de expediente por persona). Uso interno,
datos del propio estudio. Usa curl (verificación TLS normal).
Correr:  python3 bajar-galeria.py
"""
import json, os, subprocess

U = "https://dlhjfaiichoesjjokpjc.supabase.co"
K = "sb_publishable_42O2RsaN7REFxlkfftIkHA_1hQvK7RA"
AUTH = ["-H", "apikey: " + K, "-H", "Authorization: Bearer " + K]
AQUI = os.path.dirname(os.path.abspath(__file__))
FOTOS = os.path.join(AQUI, "fotos")
os.makedirs(FOTOS, exist_ok=True)

PART = [
    ("matbutom", "Mateo"), ("amargossa", "Maite"), ("marcela", "Marcela"),
    ("fernando", "Fernando"), ("augus", "Augusto"), ("cifuvelez", "Santiago"),
    ("mon", "Monserrat"),
]

def get(path):
    out = subprocess.run(["curl", "-s", U + "/rest/v1/" + path, *AUTH],
                         capture_output=True, text=True, timeout=30).stdout
    return json.loads(out)

def firmar(ruta):
    out = subprocess.run(
        ["curl", "-s", "-X", "POST", U + "/storage/v1/object/sign/galeria/" + ruta,
         *AUTH, "-H", "Content-Type: application/json", "-d", '{"expiresIn":3600}'],
        capture_output=True, text=True, timeout=30).stdout
    return U + "/storage/v1" + json.loads(out)["signedURL"]

def bajar(url, dest):
    subprocess.run(["curl", "-s", "-f", "-o", dest, url], check=True, timeout=60)

def miles(n):
    return f"{n:,}".replace(",", ".")

bloques = []
for alias, nombre in PART:
    try:
        rows = get(f"recuerdos?select=alias,device_id,total_fotos,fotos"
                   f"&alias=eq.{alias}&order=created_at.desc&limit=1")
    except Exception as e:
        print(f"· {alias}: error ({e})"); continue
    if not rows:
        print(f"· {alias} ({nombre}): sin recuerdos — se omite"); continue
    r = rows[0]
    fotos = r.get("fotos") or []
    total = r.get("total_fotos")
    rutas = []
    for i, p in enumerate(fotos[:6]):
        dest = os.path.join(FOTOS, f"{alias}-{i}.jpg")
        try:
            bajar(firmar(p), dest)
            rutas.append(f'"fotos/{alias}-{i}.jpg"')
        except Exception as e:
            print(f"  ! {alias} foto {i}: {e}"); rutas.append("none")
    while len(rutas) < 6:
        rutas.append("none")
    tot = f', total: "{miles(total)}"' if total else ""
    bloques.append(f'#expediente(nombre: "{nombre}", alias: "{alias}"{tot},\n'
                   f'  fotos: ({", ".join(rutas)}))')
    print(f"· {alias} ({nombre}): {len([x for x in rutas if x != 'none'])} fotos ✓")

base = open(os.path.join(AQUI, "galeria-expediente.typ"), encoding="utf-8").read()
base = base.split("// ====== EJEMPLO")[0]
with open(os.path.join(AQUI, "galeria-todos.typ"), "w", encoding="utf-8") as f:
    f.write(base + "\n// === una hoja por participante (generado) ===\n")
    f.write("\n#pagebreak()\n".join(bloques) + "\n")
print(f"\nOK -> galeria-todos.typ ({len(bloques)} participantes)")
