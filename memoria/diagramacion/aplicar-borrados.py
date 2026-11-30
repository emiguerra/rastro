#!/usr/bin/env python3
"""Ejecuta en Supabase los borrados que quedaron en cola offline, cuando hay red.
Lee offline/borrados-pendientes.json y llama a la función Edge eliminar-datos por cada
uno. Los que se completan salen de la cola; los que fallan quedan para reintentar.
Uso:  python3 aplicar-borrados.py
"""
import json, os, subprocess

U = "https://dlhjfaiichoesjjokpjc.supabase.co"
K = "sb_publishable_42O2RsaN7REFxlkfftIkHA_1hQvK7RA"
CODIGO = "RSTR-6D10"   # por si la función ya exige código; si no, lo ignora
OFF = "/Users/emiliaguerra/Desktop/rastro-space/rastro/offline"
COLA = os.path.join(OFF, "borrados-pendientes.json")

if not os.path.exists(COLA):
    print("No hay cola de borrados pendientes."); raise SystemExit
pend = json.load(open(COLA))
if not pend:
    print("Cola vacía: nada que borrar."); raise SystemExit

quedan = []
for item in pend:
    alias = item["alias"]
    body = json.dumps({"alias": alias, "codigo": CODIGO})
    out = subprocess.run(
        ["curl", "-s", "-X", "POST", U + "/functions/v1/eliminar-datos",
         "-H", "apikey: " + K, "-H", "Authorization: Bearer " + K,
         "-H", "Content-Type: application/json", "-d", body],
        capture_output=True, text=True, timeout=40).stdout
    try:
        j = json.loads(out)
    except Exception:
        j = {"error": "respuesta no-JSON: " + out[:120]}
    if j.get("ok"):
        print(f"✓ {alias}: borrado en servidor ({j.get('capturas_borradas','?')} capturas)")
    else:
        print(f"✗ {alias}: {j.get('error', out[:120])}  → queda en cola")
        quedan.append(item)

json.dump(quedan, open(COLA, "w"), ensure_ascii=False, indent=1)
print(f"\nCola: {len(quedan)} pendiente/s.")
