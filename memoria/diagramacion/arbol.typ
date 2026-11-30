// ===========================================================================
// arbol.typ — ÁRBOL DE PROBLEMAS (§3) como lámina legible
// Reemplaza figs-diagramas/arbol.svg: mismo contenido, texto a tamaño de lectura.
// ===========================================================================
#import "rastro.typ": *
#import "identidad.typ": rotulo, dato, en, pie-lamina, pagina-lamina, X0, ANCHO

#let caja(x, y, w, h, etiqueta, texto, destacado: false) = en(x, y, w, h)[
  #box(width: w, height: h, fill: if destacado { rgb("#1b1f0a") } else { cajaO },
       stroke: if destacado { 2pt + lima } else { 1pt + lineaO }, inset: (x: 22pt, y: 18pt))[
    #set par(justify: false, leading: 9pt)
    #text(font: f-mono, weight: 600, size: 13pt, fill: if destacado { lima } else { tenueO }, tracking: 0.12em)[#upper(etiqueta)]
    #v(10pt)
    #text(font: f-mono, weight: 500, size: if destacado { 21pt } else { 19pt }, fill: tintaO, tracking: 0.02em)[#upper(texto)]
  ]
]
#let linea(p0, p1) = place(top + left, line(start: p0, end: p1, stroke: 1.4pt + tenueO))

// Datos tomados de §3 (limpias/03-fundamentacion-problematica.md, «Árbol de problemas»).
// En lima, solo el problema central y el Nivel 2: el punto de intervención que declara el texto.
#let caja2(x, y, w, h, etiqueta, items, autores: none, destacado: false, tam: 17pt) = en(x, y, w, h)[
  #box(width: w, height: h, fill: if destacado { rgb("#1b1f0a") } else { cajaO },
       stroke: if destacado { 2pt + lima } else { 1pt + lineaO }, inset: (x: 22pt, y: 18pt))[
    #set par(justify: false, leading: 8pt)
    #text(font: f-mono, weight: 600, size: 13pt, fill: if destacado { lima } else { tenueO }, tracking: 0.12em)[#upper(etiqueta)]
    #v(12pt)
    #for (k, it) in items.enumerate() {
      if k > 0 { v(10pt) }
      text(font: f-mono, weight: 500, size: tam, fill: tintaO, tracking: 0.02em)[#upper(it)]
    }
    #if autores != none {
      place(bottom + left, text(font: f-mono, weight: 400, size: 13pt, fill: tenueO, tracking: 0.04em)[#autores])
    }
  ]
]

#let lamina-arbol() = pagina-lamina(osc: true, {
  let x0 = X0 + 200pt
  let ancho = ANCHO - 200pt
  let g = 40pt
  let w = (ancho - 2 * g) / 3
  let xs = range(3).map(i => x0 + i * (w + g))
  let cx = x0 + ancho / 2
  let (ye, he) = (150pt, 120pt)
  let (yp, hp) = (330pt, 150pt)
  let (yc, hc) = (560pt, 250pt)
  // título
  en(X0, 52pt, ANCHO, 30pt)[#text(font: f-mono, weight: 500, size: 22pt, fill: tintaO, tracking: 0.03em)[ÁRBOL DE PROBLEMAS]]
  en(X0, 88pt, ANCHO, 24pt)[#text(font: f-mono, weight: 400, size: 13pt, fill: tenueO, tracking: 0.05em)[CAUSAS, PROBLEMA Y EFECTOS SEGÚN LA SECCIÓN 3 · EN LIMA, DONDE INTERVIENE #text(style: "italic", weight: 700)[rastro]]]
  // rótulos de nivel
  for (y, t, c) in ((ye + 48pt, "Efectos", tenueO), (yp + 62pt, "Problema", lima), (yc + 110pt, "Causas", tenueO)) {
    en(X0, y, 180pt, 30pt)[#text(font: f-mono, weight: 700, size: 15pt, fill: c, tracking: 0.12em)[#upper(t)]]
  }
  // conectores
  for x in xs { linea((x + w / 2, ye + he), (x + w / 2, ye + he + 30pt)); linea((x + w / 2, yc - 30pt), (x + w / 2, yc)) }
  linea((xs.at(0) + w / 2, ye + he + 30pt), (xs.at(2) + w / 2, ye + he + 30pt))
  linea((xs.at(0) + w / 2, yc - 30pt), (xs.at(2) + w / 2, yc - 30pt))
  linea((cx, ye + he + 30pt), (cx, yp))
  linea((cx, yp + hp), (cx, yc - 30pt))
  // efectos
  let efectos = ("Resignación informada: el usuario sabe pero no actúa",
                 "Entrega involuntaria y naturalizada de datos personales",
                 "Vulnerabilidad ante sesgos que persiste aun después de medidos")
  for (i, t) in efectos.enumerate() { caja2(xs.at(i), ye, w, he, "Efecto", (t,), tam: 16pt) }
  // problema central
  let wc = 1160pt
  caja2(cx - wc / 2, yp, wc, hp, "Problema central",
    ("La extracción de datos y el error algorítmico no generan ningún estímulo que el cuerpo pueda registrar como propio",),
    destacado: true, tam: 20pt)
  // causas por nivel
  caja2(xs.at(0), yc, w, hc, "Nivel 1 · estructural",
    ("Infraestructuras diseñadas para operar sin ser percibidas", "Opacidad algorítmica"),
    autores: "Zuboff · Greenfield · Bridle")
  caja2(xs.at(1), yc, w, hc, "Nivel 2 · experiencial",
    ("Atención reconfigurada por las mismas tecnologías", "Información en formatos que no comprometen al cuerpo"),
    autores: "Stiegler · Bilal y Lydersen", destacado: true)
  caja2(xs.at(2), yc, w, hc, "Nivel 3 · contextual",
    ("Regulación tardía en Chile (Ley 21.719)", "Sin regulación del sesgo algorítmico"),
    autores: "Groves et al.")
  // marca del punto de intervención, sobre el Nivel 2
  en(xs.at(1), yc - 26pt - 18pt, w, 20pt)[#align(center)[#text(font: f-mono, weight: 600, size: 13pt, fill: lima, tracking: 0.1em)[▼ PUNTO DE INTERVENCIÓN DE #text(style: "italic", weight: 800)[rastro]]]]
  // mensaje
  en(X0 + 200pt, 850pt, ancho, 30pt)[#text(font: f-mono, weight: 600, size: 16pt, fill: lima, tracking: 0.05em)[NO SE PUEDE CAMBIAR LA OPACIDAD DEL SISTEMA; SÍ LA EXPERIENCIA DE QUIEN LO USA.]]
  pie-lamina("Árbol de problemas", "Elaboración propia a partir de la sección 3.", osc: true)
})
