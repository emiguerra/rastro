#!/usr/bin/env python3
"""Borrado OFFLINE inmediato: elimina a un participante de la copia local (sin servidor)
y lo deja en la cola para el borrado real en Supabase cuando haya red.
Uso:   python3 borrar-offline.py <alias> [--dry]
El borrado en el servidor se hace después con aplicar-borrados.py.
"""
import json, os, sys, datetime

OFF = "/Users/emiliaguerra/Desktop/rastro-space/rastro/offline"
DATOS = os.path.join(OFF, "datos")
TABLAS = ["capturas", "perfiles", "estado", "recuerdos", "amistades"]

def cargar(t):
    p = os.path.join(DATOS, t + ".json")
    return json.load(open(p)) if os.path.exists(p) else None

def guardar(t, filas):
    json.dump(filas, open(os.path.join(DATOS, t + ".json"), "w"), ensure_ascii=False)

def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    dry = "--dry" in sys.argv
    if not args:
        print("uso: python3 borrar-offline.py <alias> [--dry]"); return
    alias = args[0]
    urls = json.load(open(os.path.join(OFF, "urls.json")))
    perf = cargar("perfiles") or []
    yo = [p for p in perf if p.get("alias") == alias]
    if not yo:
        print(f"✗ no existe el alias «{alias}» en la copia local"); return
    devs = {p["device_id"] for p in yo}
    caps = cargar("capturas") or []
    recs = cargar("recuerdos") or []

    # juntar archivos a borrar (resueltos a ruta local)
    archivos = set()
    def addurl(u):
        if u and u in urls:
            archivos.add(os.path.join(OFF, urls[u]))
    for c in caps:
        if c.get("device_id") in devs:
            addurl(c.get("back_url")); addurl(c.get("front_url"))
    for p in yo:
        addurl(p.get("rostro_url")); addurl(p.get("avatar_url"))
    for r in recs:
        if r.get("device_id") in devs:
            for g in (r.get("fotos") or []):
                archivos.add(os.path.join(OFF, "galeria", g))
    # expedientes html por alias que arma preparar_offline
    for cand in (os.path.join(OFF, f"{alias}.html"),
                 os.path.join(OFF, "expedientes", f"{alias}.html")):
        if os.path.exists(cand): archivos.add(cand)

    existentes = [a for a in archivos if os.path.exists(a)]
    print(f"Alias: {alias} · device(s): {', '.join(devs)}")
    print(f"Archivos a borrar: {len(existentes)}")
    quita = {t: len([f for f in (cargar(t) or [])
                     if f.get('device_id') in devs or f.get('alias') == alias
                     or f.get('de') in devs or f.get('a') in devs]) for t in TABLAS}
    print("Filas a quitar:", {t: n for t, n in quita.items() if n})

    if dry:
        print("\n(--dry: no se borró nada)"); return

    # 1) borrar archivos
    for f in existentes:
        try: os.remove(f)
        except Exception as e: print("  ! no se pudo borrar", f, e)
    # 2) quitar filas de cada tabla
    for t in TABLAS:
        filas = cargar(t)
        if filas is None: continue
        filas = [f for f in filas if not (f.get("device_id") in devs
                 or f.get("alias") == alias or f.get("de") in devs or f.get("a") in devs)]
        guardar(t, filas)
    # 3) cola de pendientes para el servidor
    cola = os.path.join(OFF, "borrados-pendientes.json")
    pend = json.load(open(cola)) if os.path.exists(cola) else []
    pend.append({"alias": alias, "device_id": list(devs)[0],
                 "cuando": datetime.datetime.now().isoformat(timespec="seconds")})
    json.dump(pend, open(cola, "w"), ensure_ascii=False, indent=1)
    print(f"\n✓ borrado local listo. En cola para el servidor ({len(pend)} pendiente/s).")
    print("  Cuando haya red:  python3 aplicar-borrados.py")

main()
