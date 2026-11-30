// Instrumentos de testeo — estilo ficha. A4.
// Hoja 1: MAIA-estado + ¿dónde? + ¿qué? + EVA (participante, tras el expediente).
// Hoja 2: Pauta de observación + mapa de sorpresa (investigadora, escena 03b/05).
#set page(width: 210mm, height: 297mm, margin: 15mm, fill: white)
#set text(font: "Google Sans Code", size: 10pt, fill: rgb("#1A1A15"), lang: "es",
  hyphenate: false)
#set par(justify: false, leading: 0.6em, spacing: 0.65em)

#let ink = rgb("#1A1A15")
#let L(t, s: 8.5pt) = text(size: s, weight: 500, tracking: 0.05em)[#upper(t)]
#let punteado = box(width: 1fr, repeat[.])
#let casilla(s: 13pt) = box(width: s, height: s, stroke: 1pt + ink)
#let op(t) = grid(columns: (auto, 1fr), column-gutter: 8pt, align: (horizon, horizon),
  casilla(s: 12pt), [#t])

#let masthead(serial, etiqueta) = block(width: 100%, height: 30mm, inset: 12pt)[
  #grid(columns: (1fr, 1pt, 1fr), rows: 100%, align: (left + horizon, center, right + horizon),
    text(size: 20pt, weight: 600, tracking: 0.04em)[rastro],
    line(end: (0pt, 100%), stroke: 1pt + ink),
    align(right)[ #L(etiqueta, s: 7.5pt) #linebreak() #text(size: 24pt, weight: 500)[#serial] ],
  )
]
#let zona(cuerpo) = block(width: 100%, inset: 11pt)[#cuerpo]
#let identidad = grid(columns: (1fr, 1pt, 0.8fr), rows: 15mm,
    align: (left + horizon, center, left + horizon),
  block(inset: 11pt)[ #L("alias") #v(6pt) #punteado ],
  line(end: (0pt, 100%), stroke: 1pt + ink),
  block(inset: 11pt)[ #L("fecha") #v(6pt)
    #box(width: 26pt, repeat[.]) / #box(width: 26pt, repeat[.]) / 2026 ],
)

#let escala5 = grid(columns: (1fr,) * 6, align: center,
  ..range(6).map(i => stack(spacing: 5pt, align(center, casilla()), text(size: 11pt)[#i])))
#let item(n, texto) = block(width: 100%, inset: (x: 11pt, y: 8pt))[
  #grid(columns: (20pt, 1fr), gutter: 8pt, text(weight: 600)[#n], [#texto])
  #v(8pt)
  #block(inset: (left: 28pt, right: 28pt))[#escala5]
]

// ============================ HOJA 1 ============================
#grid(columns: 1, rows: (auto,) * 9 + (1fr,),
  stroke: 1.1pt + ink,
  masthead("M·E", "medición"),
  zona[ #L("documento", s: 7.5pt) #h(10pt) #text(size: 14pt, weight: 600)[Lo que sientes en el cuerpo ahora] ],
  zona[ Estas preguntas son sobre cómo te sientes *en este momento*, no en general. No hay
    respuestas buenas ni malas. Marca con una X. #h(8pt)
    #text(size: 9pt)[0 = nada/nunca · 5 = mucho/siempre] ],
  identidad,
  item("1", [Cuando estoy tensa(o) noto dónde se ubica la tensión en mi cuerpo.]),
  item("2", [Me doy cuenta cuando me siento incómoda(o) en mi cuerpo.]),
  item("3", [Cuando estoy cómoda(o) lo noto en partes específicas de mi cuerpo.]),
  // ¿DÓNDE? — localización
  block(width: 100%, inset: 11pt)[
    #L("¿dónde lo sentiste?", s: 8.5pt) #h(8pt) #text(size: 9pt)[marca donde haya algo]
    #v(9pt)
    #grid(columns: (1fr, 1fr, 1fr), row-gutter: 9pt, column-gutter: 10pt,
      op[Garganta / cuello], op[Pecho], op[Estómago / guata],
      op[Manos / brazos], op[Cara / cabeza], op[Hombros / espalda],
      op[En todo el cuerpo], op[En ninguna parte], op[Otro: #box(width: 1fr, repeat[.])])
  ],
  // ¿QUÉ? — emoción
  block(width: 100%, inset: 11pt)[
    #L("¿qué fue lo que sentiste?", s: 8.5pt) #h(8pt) #text(size: 9pt)[marca las que apliquen]
    #v(9pt)
    #grid(columns: (1fr, 1fr, 1fr), row-gutter: 9pt, column-gutter: 10pt,
      op[Sorpresa], op[Miedo], op[Incomodidad],
      op[Vergüenza], op[Rabia / molestia], op[Sentirse expuesta(o)],
      op[Sentirse vigilada(o)], op[Resignación], op[Nada],
      op[Otro: #box(width: 1fr, repeat[.])], [], [])
  ],
  // EVA
  block(width: 100%, inset: 13pt)[
    #L("eva", s: 7.5pt) #h(8pt) #text(weight: 600)[¿Cuánto sentiste en el cuerpo al leer el papel?]
    #text(size: 9pt)[ · marca con una X en la línea]
    #v(18pt)
    #line(length: 100%, stroke: 1pt + ink)
    #v(-9pt)
    #grid(columns: (1fr,) * 11, align: center,
      ..range(11).map(i => stack(spacing: 6pt, line(end:(0pt,9pt), stroke: 1pt+ink), text(size: 10pt)[#i])))
    #v(6pt)
    #grid(columns: (1fr, 1fr), text(size: 9pt)[0 · nada en el cuerpo],
      align(right, text(size: 9pt)[10 · muchísimo]))
  ],
)

#pagebreak()

// ===================== HOJA 2 — PAUTA + MAPA DE SORPRESA =====================
#let campos-obs(filas, pesos: none) = table(
  columns: (40mm, 1fr), inset: 10pt, align: (left + top, left + top),
  stroke: (x, y) => (left: if x == 1 { 0.9pt + ink } else { none },
    top: if y > 0 { 0.9pt + ink } else { none }),
  rows: if pesos == none { (1fr,) * filas.len() } else { pesos },
  ..filas.map(((e, c)) => (L(e), c)).flatten()
)
// fila sabía/no sabía del mapa de sorpresa
#let sorp(t) = grid(columns: (1fr, auto, auto), column-gutter: 12pt, align: (left+horizon, horizon, horizon),
  [#t], grid(columns:(auto,auto), column-gutter:6pt, casilla(s:11pt),[sabía]),
  grid(columns:(auto,auto), column-gutter:6pt, casilla(s:11pt),[no sabía]))

#grid(columns: 1, rows: (auto, auto, auto, 1fr),
  stroke: 1.1pt + ink,
  masthead("OBS", "observación"),
  zona[ #L("documento", s: 7.5pt) #h(10pt) #text(size: 14pt, weight: 600)[Pauta de observación · lectura y desengaño] ],
  grid(columns: (1fr, 1pt, 1fr), rows: 15mm, align: (left + horizon, center, left + horizon),
    block(inset: 11pt)[ #L("alias") #v(6pt) #punteado ],
    line(end: (0pt, 100%), stroke: 1pt + ink),
    block(inset: 11pt)[ #L("hora de inicio") #v(6pt) #box(width: 28pt, repeat[.]) : #box(width: 28pt, repeat[.]) ],
  ),
  block(width: 100%, height: 100%, inset: 0pt)[
    #campos-obs((
      ("¿Lee las dos hojas?", grid(columns: (auto, auto), column-gutter: 24pt, op[Sí], op[No])),
      ("Tiempo de lectura", [#box(width: 50pt, repeat[.]) min · termina #box(width: 26pt, repeat[.]) : #box(width: 26pt, repeat[.])]),
      ("Qué hace con el cuerpo", grid(columns: (1fr, 1fr), row-gutter: 8pt,
        op[Se queda quieta(o)], op[Se tensa / cambia postura],
        op[Se tapa o toca la cara], op[Se aleja físicamente])),
      ("Qué hace con el papel", grid(columns: (1fr, 1fr), row-gutter: 8pt,
        op[Lo deja en la mesa], op[Lo sostiene / aprieta], op[Lo relee], op[Lo guarda])),
      ("Mapa de sorpresa\n(en el desengaño)", [#text(size: 9pt)[Marca, por cada revelación, si lo sabía o no:]
        #v(7pt)
        #grid(row-gutter: 8pt,
          sorp[La app guardaba su ubicación],
          sorp[El rostro servía para identificarla],
          sorp[La app accedió a toda su galería],
          sorp[La encuesta previa era parte del estudio])]),
      ("Reacción visible", [#box(width: 100%, repeat[.]) #v(6pt) #box(width: 100%, repeat[.])]),
      ("Notas", [#box(width: 100%, repeat[.]) #v(6pt) #box(width: 100%, repeat[.])]),
    ), pesos: (1fr, 0.8fr, 1.1fr, 1fr, 2fr, 1.1fr, 1.2fr))
  ],
)
