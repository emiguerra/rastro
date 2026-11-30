#!/usr/bin/env python3
"""Pasa ../../diagramas-rastro.json a diagramas-datos.js, para que index.html funcione con doble clic
(un archivo local no puede leer un JSON con fetch). Correr cada vez que cambie el JSON:
    python3 importar.py
"""
import json, pathlib
aqui = pathlib.Path(__file__).resolve().parent
origen = aqui.parent.parent / 'diagramas-rastro.json'
datos = json.loads(origen.read_text(encoding='utf-8'))
salida = aqui / 'diagramas-datos.js'
salida.write_text('// Generado por importar.py desde diagramas-rastro.json. No editar a mano.\n'
                  'window.DIAGRAMAS_DATOS = ' + json.dumps(datos, ensure_ascii=False, indent=1) + ';\n', encoding='utf-8')
print(f"{len(datos['diagramas'])} diagramas → {salida.name}")
