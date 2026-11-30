#!/usr/bin/env python3
"""Pestaña «secciones reescritas» del Doc (JSON de la API) → v2/texto/*.md, con las marcas de figura.
Uso: python3 -I convertir.py <doc.json>"""
import json, sys, re, pathlib
aqui = pathlib.Path(__file__).resolve().parent
d = json.load(open(sys.argv[1]))['content']
def walk(ts):
    for t in ts:
        yield t; yield from walk(t.get('childTabs', []))
tab = [t for t in walk(d['tabs']) if t['tabProperties']['tabId'] == 't.hwzccbd31vh4'][0]['documentTab']
listas = tab.get('lists', {})

def runs(elems):
    out = ''
    for r in elems:
        tr = r.get('textRun')
        if not tr: continue
        t = tr['content'].replace('\n', '').replace('\u000b', ' ')
        if not t: continue
        st = tr.get('textStyle', {})
        core = t.strip()
        if core and (st.get('bold') or st.get('italic')):
            lead, trail = t[:len(t) - len(t.lstrip())], t[len(t.rstrip()):]
            mk = '**' if st.get('bold') else '*'
            if st.get('bold') and st.get('italic'): mk = '***'
            t = f'{lead}{mk}{core}{mk}{trail}'
        out += t
    return re.sub(r'\*\*\s*\*\*', '', out).strip()

# capítulos: título en el Doc → (archivo, título para la portadilla y el índice)
CAPS = [
  (r'^Resumen$', '00-resumen.md', None),
  (r'^1\. Introducción', '01-introduccion.md', '1. Introducción'),
  (r'^2\. Marco teórico', '02-marco-teorico.md', '2. Marco teórico'),
  (r'^El expediente y el cuerpo en Chile$', '02b-expediente-chile.md', 'El expediente y el cuerpo en Chile'),
  (r'^3\. Fundamentación', '03-fundamentacion-problematica.md', '3. Fundamentación y problemática'),
  (r'^4\. Formulación', '04-formulacion-proyecto.md', '4. Formulación del proyecto'),
  (r'^5\. Objetivos', '05-objetivos.md', '5. Objetivos del proyecto'),
  (r'^6\. Área', '06-area-intervencion.md', '6. Área de intervención'),
  (r'^7\. Proceso', '07-proceso-diseno.md', '7. Proceso de diseño'),
  (r'^8\. Gestión', '08-gestion-estrategica.md', '8. Gestión estratégica'),
  (r'^9\. Estado del arte', '09-estado-del-arte.md', '9. Estado del arte'),
  (r'^10\. Evaluación', '10-evaluacion.md', '10. Evaluación'),
  (r'^11\. Referencias', '11-referencias.md', '11. Referencias bibliográficas'),
]
# [Figura: x] que ya están en el texto → marca (None = sale: el diagrama no va o lo absorbe otro)
MARCAS = {
  'ejes': None, 'clearview': None, 'arquitecturas': None, 'app-bereal': None, 'app-arquitectura': None,
  'app-distribucion': None,                                   # lo absorbe embudo-muestra (6.4)
  'identidad': 'fig:identidad',                               # lámina diseñada en Typst (identidad.typ)
  'foto-expedientes': 'fig:foto-expedientes', 'foto-panel': 'fig:foto-panel',
  'foto-escaner': 'fig:foto-escaner', 'foto-impresion': 'fig:foto-impresion',
  'app-esquemas': 'fig:app-esquemas', 'app-pantallas': 'fig:app-pantallas', 'app-icono': 'fig:app-icono',
  'panel-pestañas': 'grilla:panel-pestanas', 'mapa de actores': 'grilla:mapa-actores', 'línea de tiempo': 'grilla:linea-tiempo',
}
for i in ['arbol', 'encuesta', 'anatomia', 'app-onboarding', 'app-captura', 'app-recuerdos', 'app-sistema', 'red', 'timeline']:
    MARCAS[i] = 'grilla:' + i
# diagramas sin marca en el texto: van antes del párrafo (o después del título) que los explica
INSERTAR_ANTES = [
  ('Leídos en orden, los cinco casos', 'sintesis-casos'),
  ('Este primer ámbito examina', 'autores-ambito1'),
  ('Koenecke et al. (2020) responden', 'error-voz+error-rostro'),
  ('La Algorithmic Justice League muestra', 'auditoria-ajl'),
  ('El primer ámbito estableció dos fallas', 'ambito2'),
  ('Don Ihde (1990), filósofo', 'ihde'),
  ('Raúl Zurita describe Chile', 'linea-expediente'),
  ('En Estados Unidos, donde la percepción', 'politica-lectura'),
  ('Mientras la ley espera', 'cifras-chile'),
  ('**Hipótesis.**', 'hipotesis'),
  ('El usuario se define a partir', 'embudo-muestra'),
  ('La primera forma de la aplicación', 'versiones'),
  ('De la maqueta a la aplicación cambiaron', 'tres-cambios'),
  ('Quien recibía a cada participante', 'guion'),
  ('El análisis de los referentes revela', 'brecha'),
  ('**Aplicados al run real', 'decision'),
  ('**El cuerpo reaccionó en la mayoría', 'eva'),
  ('**El rostro fue la entrega', 'no-sabian'),
  ('**La conducta posterior no se puede atribuir', 'ultima-senal'),
]
usados = set()
archivos = {}          # archivo → líneas
actual = None
def emitir(s): archivos[actual][1].append(s)

for el in tab['body']['content']:
    if 'table' in el:
        filas = [[' '.join(runs(p['paragraph']['elements']) for p in c['content'] if 'paragraph' in p).replace('|', '/')
                  for c in r['tableCells']] for r in el['table']['tableRows']]
        n = len(filas[0])
        t = ['| ' + ' | '.join(filas[0]) + ' |', '|' + '---|' * n] + ['| ' + ' | '.join(f) + ' |' for f in filas[1:]]
        emitir('\n'.join(t)); continue
    if 'paragraph' not in el: continue
    p = el['paragraph']
    st = p['paragraphStyle'].get('namedStyleType', 'NORMAL_TEXT')
    txt = runs(p['elements'])
    plano = re.sub(r'[*]', '', txt).strip()
    if not plano: continue
    if st.startswith('HEADING'):
        cap = next((c for c in CAPS if re.match(c[0], plano)), None)
        if cap:
            actual = cap[1]; archivos[actual] = (cap[2], [])
            if cap[2]: emitir('# ' + cap[2])
            if cap[1] == '00-resumen.md': emitir('## Resumen')
            continue
        if plano in ('Abstract',) and actual == '00-resumen.md': emitir('## Abstract'); continue
        emitir(('## ' if st == 'HEADING_2' else '### ') + plano)
        continue
    m = re.fullmatch(r'\[Figura: ([^\]]+)\]', plano)
    if m:
        k = m.group(1).strip()
        if k not in MARCAS: print('SIN MAPEO:', k); continue
        if MARCAS[k]: emitir(f'<!-- {MARCAS[k]} -->'); usados.add(MARCAS[k])
        continue
    for ini, idd in INSERTAR_ANTES:
        if txt.startswith(ini) and idd not in usados:
            emitir(f'<!-- grilla:{idd} -->'); usados.add(idd)
    if 'bullet' in p:
        lid = p['bullet']['listId']; nivel = p['bullet'].get('nestingLevel', 0)
        g = listas.get(lid, {}).get('listProperties', {}).get('nestingLevels', [{}])[nivel]
        ordenada = g.get('glyphType') in ('DECIMAL', 'ZERO_DECIMAL', 'ALPHA', 'UPPER_ALPHA', 'ROMAN', 'UPPER_ROMAN')
        emitir(('1. ' if ordenada else '- ') + txt); continue
    if re.match(r'^\*?Tabla \d+\.', txt) and not txt.startswith('*'): txt = '*' + txt + '*'
    emitir(txt)

out = aqui / 'texto'; out.mkdir(exist_ok=True)
for f, (tit, lineas) in archivos.items():
    # listas: sin línea en blanco entre ítems
    s = ''
    for i, l in enumerate(lineas):
        prev = lineas[i - 1] if i else ''
        es_item = re.match(r'^(- |1\. )', l); prev_item = re.match(r'^(- |1\. )', prev)
        s += ('\n' if es_item and prev_item else '\n\n' if i else '') + l
    (out / f).write_text(s.strip() + '\n', encoding='utf-8')
faltan = [i for _, i in INSERTAR_ANTES if i not in usados]
print(len(archivos), 'archivos ·', len(usados), 'marcas ·', 'no ubicadas:', faltan)
