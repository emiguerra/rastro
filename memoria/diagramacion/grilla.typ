// GRILLA — visualización de la retícula propuesta. Render a imagen.
// Regla base: todo deriva de una unidad u = 10pt y una línea base = 30pt.
#set page(width: 1920pt, height: 1080pt, fill: rgb("#FBFBF8"), margin: 0pt)

#let u = 10pt
#let base = 30pt
#let ML = 100pt   // margen izq/der = 10u
#let MT = 90pt    // margen sup/inf = 3 líneas base
#let NCOL = 6
#let GUT = 20pt   // gutter = 2u
#let mod = 270pt  // (1920 - 200 - 5·20) / 6
#let verde = rgb("#8FE000")
#let gris  = rgb("#C9C6BA")
#let negro = rgb("#15150F")

// --- módulos (columnas) en gris claro ---
#for i in range(NCOL) {
  let x = ML + i * (mod + GUT)
  place(top + left, dx: x, dy: MT,
    rect(width: mod, height: 900pt, fill: rgb("#EDECE5"), stroke: none))
}

// --- líneas base horizontales cada 30pt ---
#for r in range(31) {
  place(top + left, dx: ML, dy: MT + r * base,
    line(length: 1720pt, stroke: 0.5pt + gris))
}

// --- marco de caja de texto ---
#place(top + left, dx: ML, dy: MT, rect(width: 1720pt, height: 900pt, stroke: 0.8pt + gris))

// ============ MUESTRA snapeada a la grilla ============
// Titular: ocupa módulos 1–4, arranca en la línea 1
#place(top + left, dx: ML, dy: MT,
  box(width: mod*4 + GUT*3)[
    #text(font: "Syne", weight: 800, size: 60pt, fill: negro, hyphenate: false)[
      Grilla de rastro]
  ])

// Etiqueta de la grilla (arriba der)
#place(top + left, dx: ML + mod*4 + GUT*4, dy: MT,
  text(font: "IBM Plex Mono", size: 15pt, fill: verde)[6 COL · BASE 30 · u10])

// Cuerpo: 3 bloques de 2 módulos (así el texto LEE a 3 columnas)
#let cuerpo = [La grilla tiene seis módulos, pero el cuerpo de texto ocupa dos módulos cada
uno. Así el texto se lee a tres columnas cómodas, de unos 55 caracteres, y a la vez quedan
seis divisiones finas para figuras, datos y leyendas. Todo se apoya en la misma línea base
de 30 puntos, de modo que las columnas arrancan y terminan alineadas entre sí.]

#let y-cuerpo = MT + base*5
#for b in range(3) {
  let x = ML + b * (mod*2 + GUT)
  place(top + left, dx: x, dy: y-cuerpo,
    box(width: mod*2)[
      #set text(font: "IBM Plex Sans", size: 20pt, fill: negro)
      #set par(justify: true, leading: 10pt, spacing: 20pt)
      #cuerpo
    ])
}

// etiquetas de columnas de cuerpo
#for b in range(3) {
  let x = ML + b * (mod*2 + GUT)
  place(top + left, dx: x, dy: y-cuerpo - 26pt,
    text(font: "IBM Plex Mono", size: 13pt, fill: verde)[CUERPO 20/30 · 2 módulos])
}

// Figura: ocupa módulos 4–6, abajo
#let yf = MT + base*20
#place(top + left, dx: ML + mod*3 + GUT*3, dy: yf,
  box(width: mod*3 + GUT*2, height: base*8,
    fill: rgb("#15150F"))[
      #align(center + horizon)[
        #text(font: "IBM Plex Mono", size: 15pt, fill: verde)[FIGURA · 3 módulos]]
    ])

// Leyenda: módulo 1, abajo
#place(top + left, dx: ML, dy: yf,
  box(width: mod, height: base*4, fill: rgb("#EFEDE4"), inset: 12pt)[
    #text(font: "IBM Plex Mono", size: 13pt, fill: verde)[LEYENDA]
    #linebreak()
    #text(font: "IBM Plex Mono", size: 13pt, fill: negro)[1 módulo]
  ])

// --- cotas de margen (mono, gris) ---
#place(top + center, dy: MT/2 - 8pt, text(font: "IBM Plex Mono", size: 13pt, fill: gris)[MARGEN SUP · 90pt = 3 líneas base])
#place(bottom + center, dy: -MT/2 - 2pt, text(font: "IBM Plex Mono", size: 13pt, fill: gris)[1920 × 1080 · 16:9 · digital · 30 líneas base de 30pt])
