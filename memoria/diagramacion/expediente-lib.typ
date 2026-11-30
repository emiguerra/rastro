// Template general de expediente fotográfico (ficha/registro). 6 fotos + pie por foto.
#let ink = rgb("#1A1A15")
#let caja = rgb("#EFEDE4")
#let L(t, s: 8.5pt) = text(font: "Google Sans Code", size: s, weight: 500, tracking: 0.05em)[#upper(t)]

#let foto(ruta, meta) = block(width: 100%, breakable: false)[
  #box(width: 100%, height: 54mm, clip: true, stroke: 0.9pt + ink,
    fill: if ruta == none { caja } else { white })[
    #if ruta != none { image(ruta, width: 100%, height: 100%, fit: "cover") }
  ]
  #block(width: 100%, inset: (x: 1pt, y: 5pt))[
    #text(font: "Google Sans Code", size: 8.5pt, fill: rgb("#444"))[
      #if meta == "" { box(width: 1fr, repeat[.]) } else { meta }]
  ]
]

#let expediente(nombre: "—", alias: "—", fecha: "16.11.2026", subtitulo: "", items: ()) = {
  set text(font: "Google Sans Code", size: 10pt, fill: ink, lang: "es", hyphenate: false)
  // pad a 6
  let it = items + ((none, ""),) * calc.max(0, 6 - items.len())
  grid(columns: 1, rows: (auto, auto), stroke: 1.1pt + ink,
    block(width: 100%, height: 26mm, inset: 11pt)[
      #grid(columns: (1fr, 1pt, 1.1fr), rows: 100%, align: (left+horizon, center, right+horizon),
        text(size: 19pt, weight: 600, tracking: 0.04em)[rastro],
        line(end: (0pt, 100%), stroke: 1pt + ink),
        align(right)[ #L("expediente fotográfico", s: 7pt) #linebreak()
          #text(size: 9pt, fill: rgb("#555"))[#subtitulo] ])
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
  grid(columns: (1fr, 1fr), rows: 3, column-gutter: 7mm, row-gutter: 5mm,
    ..it.slice(0, 6).map(((r, m)) => foto(r, m)))
}
