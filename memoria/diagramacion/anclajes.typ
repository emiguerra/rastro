// REGLA 2 — anclaje de figuras e imágenes (floats sobre la grilla).
#import "rastro.typ": *
#show: conf

#let relleno = [La extracción real ocurre sin testigos. Una obra que la reproduce en
condiciones de laboratorio no reproduce el fenómeno: reproduce su maqueta. Que durante esa
semana nadie observe a nadie es la condición que hace que el dato valga. El teléfono es el
wearable universal, y lo que la instalación controlaba, la app lo deja suelto a propósito. ]

#let banda(txt, color: cajaC, borde: lineaC, fg: tenueC, filas: 8) = box(
  width: 100%, height: filas * base, fill: color, stroke: 0.8pt + borde,
)[#align(center + horizon)[#c-etiqueta(txt, color: fg)]]

#let pie(t) = {
  text(font: f-mono, weight: 500, size: T.figcap, fill: verdeT)[FIGURA 01]
  h(10pt)
  text(font: f-cuerpo, style: "italic", size: T.figcap)[#t]
}

// ===== PLANTILLA A — figura anclada ABAJO, texto fluye arriba =====
#columns(3, gutter: GUT)[
  #h3[A · figura en banda inferior]
  #p-cuerpo[#relleno #relleno #relleno #relleno]
  #place(bottom, scope: "parent", float: true)[
    #banda("figura · banda inferior · 6 módulos")
    #v(9pt) #pie[Estructura de doble lectura del dispositivo.]
  ]
]

// ===== PLANTILLA C — figura anclada ARRIBA, texto fluye abajo =====
#pagebreak()
#columns(3, gutter: GUT)[
  #place(top, scope: "parent", float: true)[
    #banda("diagrama · banda superior · 6 módulos", color: negro, borde: negro, fg: verde, filas: 9)
    #v(9pt) #pie[Gradiente de desinstalación.]
  ]
  #h3[C · figura en banda superior]
  #p-cuerpo[#relleno #relleno #relleno #relleno]
]

// ===== PLANTILLA B — imagen lateral (3 módulos) + texto (3 módulos) =====
#pagebreak()
#grid(columns: (w(3), GUT, w(3)), align: top,
  // imagen izquierda
  {
    box(width: w(3), height: 24 * base, fill: negro)[
      #align(center + horizon)[#c-etiqueta("imagen · 3 módulos", color: verde)]
    ]
    v(9pt)
    pie[La aplicación camuflada.]
  },
  [],
  // texto derecha
  {
    text(font: f-display, weight: 800, size: T.h1, hyphenate: false)[La semana]
    v(base)
    set par(justify: true, leading: 11pt, spacing: base)
    set text(font: f-cuerpo, size: T.cuerpo)
    [#relleno #relleno #relleno]
  },
)
