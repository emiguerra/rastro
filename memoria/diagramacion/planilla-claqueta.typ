// Planilla de claqueta — referencia para la sesión del 16/11/2026
// typst compile planilla-claqueta.typ planilla-claqueta.pdf --font-path fonts
#set page(paper: "a4", margin: (top: 48pt, bottom: 48pt, left: 48pt, right: 48pt), fill: white)
#set text(font: "Google Sans Code", size: 10pt, fill: rgb("#121210"), lang: "es", hyphenate: false)

#let ink  = rgb("#121210")
#let gris = rgb("#888880")
#let L(t, s: 9pt) = text(size: s, weight: 500, tracking: 0.08em)[#upper(t)]

// ── cabecera ──────────────────────────────────────────────────────────────────
#block(width: 100%, inset: (y: 10pt), stroke: (bottom: 1.2pt + ink))[
  #grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
    text(size: 22pt, weight: 600, tracking: 0.04em)[rastro],
    L("planilla de claqueta · 16/11/2026", s: 9pt))
]

#v(14pt)

// ── datos fijos ───────────────────────────────────────────────────────────────
#L("datos fijos (iguales para todos los participantes)", s: 8pt)
#v(8pt)

#let celda(lab, val) = {
  grid(columns: (90pt, 1fr),
    block(inset: (x: 10pt, y: 8pt), stroke: (right: 0.8pt + ink, bottom: 0.8pt + ink, top: 0.8pt + ink, left: 0.8pt + ink))[
      #L(lab, s: 7.5pt)
    ],
    block(width: 100%, inset: (x: 10pt, y: 8pt), stroke: (right: 0.8pt + ink, bottom: 0.8pt + ink, top: 0.8pt + ink))[
      #text(size: 10pt, weight: 600)[#val]
    ]
  )
}

#grid(columns: (1fr, 1fr), column-gutter: 10pt, row-gutter: 0pt,
  celda("prod.no",    "01"),
  celda("roll",       "A"),
  celda("date",       "16/11/2026"),
  celda("sound",      "MOS"),
  celda("prod co",    "rastro · UDP"),
  celda("director",   "Emilia Guerra"),
  celda("camera man", "——"),
  celda("take",       "01  →  02 si hay retoma"),
)

#v(28pt)

// ── escena por participante ───────────────────────────────────────────────────
#L("escena — varía por participante", s: 8pt)
#v(8pt)

#let participantes = (
  ("01", "matbutom"),
  ("02", "amargossa"),
  ("03", "Marcela"),
  ("04", "Fernando"),
  ("05", "Augus"),
  ("06", "cifuvelez"),
  ("07", "Mon"),
)

#table(
  columns: (40pt, 1fr, 1fr),
  stroke: 0.8pt + ink,
  inset: (x: 10pt, y: 9pt),
  // encabezado
  table.header(
    [#L("N°", s: 7.5pt)],
    [#L("scene (alias)", s: 7.5pt)],
    [#L("observaciones", s: 7.5pt)],
  ),
  // filas
  ..participantes.map(p => (
    text(size: 10pt, weight: 600)[#p.at(0)],
    text(size: 10pt, weight: 600)[#p.at(1)],
    text(size: 9pt, fill: gris)[——],
  )).flatten()
)

#v(28pt)

// ── nota operacional ──────────────────────────────────────────────────────────
#block(width: 100%, inset: (x: 12pt, y: 10pt), stroke: 0.8pt + ink)[
  #L("orden de operación", s: 7.5pt)
  #v(6pt)
  #text(size: 9pt)[
    1. Participante entra · saludo y presentación. \
    2. Firma consentimiento y consentimiento audiovisual. \
    3. Se inicia grabación. \
    4. *Claqueta frente a cámara* con los datos de esta fila. \
    5. Desarrollo de la escena. \
    6. Al cierre: *foto final del participante sosteniendo la claqueta*.
  ]
]

#v(16pt)
#align(right)[#text(size: 8pt, fill: gris)[rastro · sesión de revelación · uso interno]]
