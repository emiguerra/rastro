// Expediente fotográfico — 6 fotos robadas de la galería en 1 hoja, por participante.
// Estilo ficha/registro. Se imprime una hoja por persona (boca abajo en la mesa).
// Uso: edita los datos y pon las 6 rutas de imagen en `fotos`. Compila:
//   typst compile galeria-expediente.typ galeria-expediente.pdf --font-path fonts
#set page(width: 210mm, height: 297mm, margin: 14mm, fill: white)
#set text(font: "Google Sans Code", size: 10pt, fill: rgb("#1A1A15"), lang: "es",
  hyphenate: false)
#let ink = rgb("#1A1A15")
#let caja = rgb("#EFEDE4")
#let L(t, s: 8.5pt) = text(size: s, weight: 500, tracking: 0.05em)[#upper(t)]

// una celda de foto (imagen real o placeholder) + barra de pie
#let foto(n, ruta: none, meta: "") = block(width: 100%, breakable: false)[
  #box(width: 100%, height: 54mm, clip: true, stroke: 0.9pt + ink,
    fill: if ruta == none { caja } else { white })[
    #if ruta == none { [] } else { image(ruta, width: 100%, height: 100%, fit: "cover") }
  ]
  #block(width: 100%, inset: (x: 2pt, y: 5pt))[
    #text(font: "Google Sans Code", size: 8pt, weight: 500)[#n]
    #h(8pt)
    #text(size: 8pt, fill: rgb("#555"))[#if meta == "" { box(width: 1fr, repeat[.]) } else { meta }]
  ]
]

// ====== PLANTILLA DE UN PARTICIPANTE ======
#let expediente(nombre: "—", alias: "—", fecha: "16.11.2026", total: none, fotos: (none,) * 6) = {
  // cabecera
  grid(columns: 1, rows: (auto, auto), stroke: 1.1pt + ink,
    block(width: 100%, height: 26mm, inset: 11pt)[
      #grid(columns: (1fr, 1pt, 1fr), rows: 100%, align: (left+horizon, center, right+horizon),
        text(size: 19pt, weight: 600, tracking: 0.04em)[rastro],
        line(end: (0pt, 100%), stroke: 1pt + ink),
        align(right)[ #L("expediente fotográfico", s: 7pt) #linebreak()
          #text(size: 9pt, fill: rgb("#555"))[#if total != none [de #total fotos de tu galería · estas, sin que tomaras ninguna] else [de tu propia galería · sin que tomaras ninguna foto]] ])
    ],
    grid(columns: (1fr, 1pt, 1fr, 1pt, 0.7fr), rows: 15mm,
      align: (left+horizon, center, left+horizon, center, left+horizon),
      block(inset: 11pt)[ #L("nombre") #v(6pt) #text(size: 12pt)[#nombre] ],
      line(end: (0pt, 100%), stroke: 1pt + ink),
      block(inset: 11pt)[ #L("alias") #v(6pt) #text(size: 12pt)[#alias] ],
      line(end: (0pt, 100%), stroke: 1pt + ink),
      block(inset: 11pt)[ #L("fecha") #v(6pt) #text(size: 12pt)[#fecha] ],
    ),
  )
  v(6pt)
  // rejilla 2×3 de fotos
  grid(columns: (1fr, 1fr), rows: 3, column-gutter: 7mm, row-gutter: 5mm,
    ..fotos.enumerate().map(((i, r)) => foto(
      "0" + str(i + 1), ruta: r,
      meta: "" // pon acá "dd.mm · comuna" si tienes el dato
    ))
  )
}


// === una hoja por participante (generado) ===
#expediente(nombre: "Mateo", alias: "matbutom", total: "7.287",
  fotos: ("fotos/matbutom-0.jpg", "fotos/matbutom-1.jpg", "fotos/matbutom-2.jpg", "fotos/matbutom-3.jpg", "fotos/matbutom-4.jpg", "fotos/matbutom-5.jpg"))
#pagebreak()
#expediente(nombre: "Maite", alias: "amargossa", total: "26.392",
  fotos: ("fotos/amargossa-0.jpg", "fotos/amargossa-1.jpg", "fotos/amargossa-2.jpg", "fotos/amargossa-3.jpg", "fotos/amargossa-4.jpg", none))
#pagebreak()
#expediente(nombre: "Santiago", alias: "cifuvelez", total: "5.883",
  fotos: ("fotos/cifuvelez-0.jpg", "fotos/cifuvelez-1.jpg", "fotos/cifuvelez-2.jpg", "fotos/cifuvelez-3.jpg", "fotos/cifuvelez-4.jpg", "fotos/cifuvelez-5.jpg"))
