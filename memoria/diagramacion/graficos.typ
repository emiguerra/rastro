// graficos.typ — gráficos nativos en la identidad de rastro (sin dependencias).
// Importa la paleta/tipografía del sistema editorial.
#import "rastro.typ": *

// ── Barra horizontal con pista 0..max y marca de umbral opcional ──
#let barra-h(etiqueta, valor, maxv, suf: "", umbral: none, resaltar: auto, etw: 64pt) = {
  let on = if resaltar == auto { umbral != none and valor >= umbral } else { resaltar }
  grid(
    columns: (etw, 1fr, 52pt),
    column-gutter: 12pt,
    align: (right + horizon, left + horizon, left + horizon),
    text(font: f-mono, size: 13pt, fill: tenueC)[#etiqueta],
    box(width: 100%, height: 20pt, fill: cajaC, radius: 2pt)[
      #box(width: valor / maxv * 100%, height: 20pt,
           fill: if on { verde } else { negro }, radius: 2pt)
      #if umbral != none {
        place(top + left, dx: umbral / maxv * 100%,
          line(start: (0pt, -3pt), end: (0pt, 23pt), stroke: 1.5pt + verdeT))
      }
    ],
    text(font: f-mono, weight: 600, size: 13pt)[#valor#suf],
  )
}

#let grafico-barras(titulo: "", datos, maxv: 10, suf: "", umbral: none, nota-umbral: none, etw: 64pt) = {
  block(width: 100%, inset: (y: 4pt))[
    #if titulo != "" [#text(font: f-mono, weight: 500, size: 13pt, fill: verdeT, tracking: 0.04em)[#upper(titulo)] #v(8pt)]
    #stack(spacing: 9pt, ..datos.map(d => barra-h(d.at(0), d.at(1), maxv, suf: suf, umbral: umbral, resaltar: d.at(2, default: auto), etw: etw)))
    #if umbral != none and nota-umbral != none [
      #v(7pt)
      #text(font: f-mono, size: 11pt, fill: verdeT)[│ ] #text(font: f-cuerpo, size: 12pt, fill: tenueC, style: "italic")[#nota-umbral]
    ]
  ]
}

// ── Matriz de celdas (p.ej. mapa de sorpresa: sabía / no sabía / s-d) ──
#let celda(estado) = {
  // "no" = no sabía (relleno, el dato del shock) · "si" = sabía (contorno) · "sd" = sin dato
  let f = if estado == "no" { negro } else if estado == "si" { blanco } else { cajaC }
  let s = if estado == "si" { 1pt + negro } else { none }
  let lbl = if estado == "no" { "no sabía" } else if estado == "si" { "sabía" } else { "·" }
  let col = if estado == "no" { verde } else { tenueC }
  box(width: 100%, height: 30pt, radius: 2pt, fill: f, stroke: s,
    align(center + horizon, text(font: f-mono, size: 11pt, fill: col)[#lbl]))
}

#let matriz-sorpresa(cols, filas) = {
  // cols: (nombre, ...)  filas: ((etiqueta, (estado, estado, ...)), ...)
  let ncol = cols.len()
  grid(
    columns: (70pt,) + (1fr,) * ncol,
    column-gutter: 6pt, row-gutter: 6pt,
    // cabecera
    [], ..cols.map(c => align(center, text(font: f-mono, weight: 500, size: 12pt, fill: verdeT)[#c])),
    // filas
    ..filas.map(f => (
      align(right + horizon, text(font: f-mono, size: 13pt, fill: tenueC)[#f.at(0)]),
      ..f.at(1).map(e => celda(e)),
    )).flatten()
  )
}

// ── Cadena de nodos con línea líder (circulo/cuadro + etiqueta afuera) ──
// Reemplaza el flujo de cajas anterior: el texto vive fuera de la figura, en
// espacio libre, conectado por una línea guía — como en vennAmbitos().
// paso: (titulo, desc, forma: "circulo"|"relleno"|"cuadro", arriba: bool, critico: bool)
#let nodo-cadena(titulo, desc, forma: "circulo", arriba: true, critico: false, numero: none) = (
  titulo: titulo, desc: desc, forma: forma, arriba: arriba, critico: critico, numero: numero
)

#let nodo-glifo(nd) = {
  let num = if nd.numero != none [#text(font: f-mono, size: 8pt, weight: 600)[#nd.numero]] else []
  if nd.forma == "cuadro" {
    box(width: 15pt, height: 15pt,
      fill: if nd.critico { verde } else { negro },
      stroke: 1pt + (if nd.critico { verde } else { negro }),
      align(center + horizon, text(fill: blanco)[#num]))
  } else if nd.forma == "relleno" {
    box(width: 15pt, height: 15pt, radius: 7.5pt, fill: verde,
      align(center + horizon, text(fill: negro)[#num]))
  } else {
    box(width: 15pt, height: 15pt, radius: 7.5pt, fill: blanco, stroke: 1.3pt + tenueC,
      align(center + horizon, text(fill: verdeT)[#num]))
  }
}

#let cadena-nodos(titulo: "", sub: "", nodos, alto: 230pt) = {
  let n = nodos.len()
  let lw = 100pt // ancho de la zona de etiqueta
  let maxh = 54pt // tope de alto para 2 líneas de título + 2 de descripción
  block(width: 100%, inset: (y: 4pt))[
    #if titulo != "" [
      #text(font: f-mono, weight: 500, size: 13pt, fill: verdeT, tracking: 0.04em)[#upper(titulo)]
      #if sub != "" [ #text(font: f-cuerpo, size: 10.5pt, fill: tenueC, style: "italic")[ — #sub]]
      #v(10pt)
    ]
    #box(width: 100%, height: alto, {
      let y0 = alto * 0.5
      let r = 7.5pt
      let ly = 26pt
      // línea base — todo se ancla con top+left y coordenadas absolutas
      place(top + left, dx: 2%, dy: y0, line(start: (0pt, 0pt), end: (96%, 0pt), stroke: 0.8pt + lineaC))
      for (i, nd) in nodos.enumerate() {
        let x = 2% + (i / (n - 1)) * 96%
        let dir = if nd.arriba { -1 } else { 1 }
        // flecha al siguiente, a mitad de camino
        if i < n - 1 {
          place(top + left, dx: x + (0.48 / (n - 1)) * 96%, dy: y0 - 6pt,
            text(font: f-mono, size: 13pt, fill: tenueC)[→])
        }
        // línea líder, del borde del nodo hacia la etiqueta
        place(top + left, dx: x, dy: y0 + dir * r,
          line(start: (0pt, 0pt), end: (0pt, dir * (ly - r - 4pt)), stroke: 0.6pt + lineaC))
        // etiqueta: si va arriba, arranca a (ly + maxh) del eje y crece hacia
        // abajo dentro de ese margen — su borde inferior nunca llega al nodo,
        // sea cual sea el largo real del texto (sin depender de alinear
        // contra un alto fijo, que en Typst no contiene el overflow).
        place(top + left, dx: x - lw / 2, dy: if nd.arriba { y0 - ly - maxh } else { y0 + ly },
          box(width: lw, {
            align(center, text(font: f-display, weight: 600, size: 10.5pt,
              fill: if nd.critico { verdeT } else { tintaC })[#nd.titulo])
            v(2pt)
            align(center, text(font: f-cuerpo, size: 8.6pt, fill: tenueC)[#nd.desc])
          }))
        // nodo (al final, para que quede sobre la línea líder)
        place(top + left, dx: x - 7.5pt, dy: y0 - 7.5pt, nodo-glifo(nd))
      }
    })
  ]
}

// ── Pines sobre plataforma elíptica (referencia: Set Point) ──
// Cada paso es un pin vertical de altura variable que nace del borde de una
// plataforma elíptica; la etiqueta va rotada 90° arriba del pin, marcada con
// un cuadrado. Los pasos destacados quedan en negro/verde y en negrita; el
// resto en gris tenue — así el ojo lee la secuencia sin necesidad de cajas.
// item: (etiqueta: str, detalle: str, altura: 0..1, destacado: bool)
#let pin(etiqueta: "", detalle: "", altura: 0.6, destacado: false) = (
  etiqueta: etiqueta, detalle: detalle, altura: altura, destacado: destacado
)

#let pines-elipse(titulo: "", sub: "", items, alto: 320pt) = {
  let n = items.len()
  block(width: 100%, inset: (y: 4pt))[
    #if titulo != "" [
      #text(font: f-mono, weight: 500, size: 13pt, fill: verdeT, tracking: 0.04em)[#upper(titulo)]
      #if sub != "" [ #text(font: f-cuerpo, size: 10.5pt, fill: tenueC, style: "italic")[ — #sub]]
      #v(10pt)
    ]
    #box(width: 100%, height: alto, {
      let ew = 88%
      let eh = alto * 0.07
      let ex0 = (100% - ew) / 2
      let labw = 92pt
      let topMargin = labw + 24pt // espacio para la etiqueta rotada más alta
      let maxPinH = alto * 0.34
      let baseY = topMargin + maxPinH
      // plataforma: dos elipses concéntricas
      place(top + left, dx: ex0, dy: baseY - eh / 2, ellipse(width: ew, height: eh, stroke: 0.8pt + lineaC))
      place(top + left, dx: ex0 + ew * 0.1, dy: baseY + eh * 1.05, ellipse(width: ew * 0.8, height: eh * 0.7, stroke: 0.8pt + lineaC))
      for (i, it) in items.enumerate() {
        let x = ex0 + (i / (n - 1)) * ew
        let h = maxPinH * it.altura
        let col = if it.destacado { verdeT } else { lineaC }
        // pin vertical, desde el borde de la plataforma hacia arriba
        place(top + left, dx: x, dy: baseY - h,
          line(start: (0pt, 0pt), end: (0pt, h), stroke: 0.7pt + col))
        // etiqueta, rotada 90°, apoyada sobre el pin
        place(top + left, dx: x + 6pt, dy: baseY - h - 4pt - labw,
          rotate(-90deg, origin: bottom + left,
            box(width: labw, stack(spacing: 3pt,
              text(font: f-mono, size: 8.5pt,
                weight: if it.destacado { 700 } else { 400 },
                fill: if it.destacado { tintaC } else { tenueC }, tracking: 0.07em)[#upper(it.etiqueta)],
              ..(if it.detalle != "" {
                (text(font: f-cuerpo, size: 7.3pt, fill: tenueC, style: "italic")[#it.detalle],)
              } else { () })
            ))))
      }
    })
  ]
}

// ── Línea de tiempo horizontal con clúster de sub-hitos (3 nov, etc.) ──
// hito: (fecha, titulo, desc: array de líneas, arriba: bool, critico: bool)
#let linea-tiempo(titulo: "", sub: "", hitos, alto: 300pt) = {
  let n = hitos.len()
  let lw = 108pt
  let maxh = 66pt // tope de alto para título + hasta 3 líneas de sub-hitos
  block(width: 100%, inset: (y: 4pt))[
    #if titulo != "" [
      #text(font: f-mono, weight: 500, size: 13pt, fill: verdeT, tracking: 0.04em)[#upper(titulo)]
      #if sub != "" [ #text(font: f-cuerpo, size: 10.5pt, fill: tenueC, style: "italic")[ — #sub]]
      #v(10pt)
    ]
    #box(width: 100%, height: alto, {
      let y0 = alto * 0.5
      place(top + left, dx: 2%, dy: y0, line(start: (0pt, 0pt), end: (96%, 0pt), stroke: 0.8pt + lineaC))
      for (i, h) in hitos.enumerate() {
        let x = 2% + (i / (n - 1)) * 96%
        let dir = if h.arriba { -1 } else { 1 }
        let r = if h.critico { 5.5pt } else { 4pt }
        place(top + left, dx: x - r, dy: y0 - r,
          circle(radius: r, fill: if h.critico { verde } else { blanco }, stroke: 1.2pt + (if h.critico { verde } else { tenueC })))
        place(top + left, dx: x - 30pt, dy: y0 - 22pt,
          box(width: 60pt, align(center,
            text(font: f-mono, size: 8pt, fill: tenueC, tracking: 0.03em)[#upper(h.fecha)])))
        place(top + left, dx: x, dy: y0 + dir * r,
          line(start: (0pt, 0pt), end: (0pt, dir * (42pt - r)), stroke: 0.6pt + lineaC))
        // misma lógica que cadena-nodos: arriba arranca alto y crece hacia
        // abajo dentro de un margen que nunca llega a tocar el eje.
        place(top + left, dx: x - lw / 2, dy: if h.arriba { y0 - 42pt - maxh } else { y0 + 42pt },
          box(width: lw, {
            align(center, text(font: f-display, weight: 600, size: 10pt,
              fill: if h.critico { verdeT } else { tintaC })[#h.titulo])
            v(2pt)
            align(center, stack(spacing: 1.5pt, ..h.desc.map(l => text(font: f-cuerpo, size: 7.8pt, fill: tenueC)[#l])))
          }))
      }
    })
  ]
}
