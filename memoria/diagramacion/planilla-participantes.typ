// Planilla de participantes — referencia para la sesión del 16/11/2026
// Generada por planilla_participantes.py · typst compile planilla-participantes.typ
#set page(paper: "a4", margin: (top: 44pt, bottom: 44pt, left: 44pt, right: 44pt), fill: white)
#set text(font: "Google Sans Code", size: 9.5pt, fill: rgb("#121210"), lang: "es", hyphenate: false)

#let ink  = rgb("#121210")
#let gris = rgb("#7a7a72")
#let verde = rgb("#5a7d00")
#let L(t, s: 8pt) = text(size: s, weight: 500, tracking: 0.08em)[#upper(t)]

#block(width: 100%, inset: (y: 10pt), stroke: (bottom: 1.2pt + ink))[
  #grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
    text(size: 22pt, weight: 600, tracking: 0.04em)[rastro],
    L("planilla de participantes · 16/11/2026", s: 8.5pt))
]
#v(6pt)
#text(size: 8pt, fill: gris)[Deducido de las capturas · casa = presencia nocturna · trabajo/estudio = día hábil. No declarado por la persona.]
#v(12pt)

#let ficha(alias, resumen, casa, trabajo, extra) = block(
  width: 100%, inset: 12pt, radius: 3pt,
  stroke: 0.8pt + ink, breakable: false,
)[
  #grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
    text(size: 15pt, weight: 600, tracking: 0.03em)[#alias],
    text(size: 8pt, fill: gris)[#resumen])
  #v(8pt)
  #line(length: 100%, stroke: 0.4pt + gris)
  #v(8pt)
  #grid(columns: (82pt, 1fr), row-gutter: 7pt, column-gutter: 8pt,
    L("vive en", s: 7.5pt), text(weight: 600)[#casa],
    L("trabaja/estudia", s: 7.5pt), text(weight: 600)[#trabajo],
    L("galería", s: 7.5pt), text(fill: gris)[#extra],
  )
]

#stack(spacing: 10pt,
  ficha(
  "matbutom",
  "15 capturas · 15 con GPS · 12 días",
  "Presidente Kennedy Lateral, Vitacura, Santiago",
  "La Florida, Santiago",
  "7287 fotos · 8 lugares",
),
  ficha(
  "amargossa",
  "10 capturas · 10 con GPS · 7 días",
  "Huechuraba, Santiago",
  "Sazié 2246, Santiago",
  "26392 fotos · 27 lugares",
),
  ficha(
  "Marcela",
  "8 capturas · 7 con GPS · 7 días",
  "Pasaje Río Cisnes, La Florida, Santiago",
  "Capitán Francisco Antonio Encina Molina, Villa Rio Cachapoal, Rancagua",
  "5436 fotos · 255 lugares",
),
  ficha(
  "Fernando",
  "13 capturas · 13 con GPS · 6 días",
  "Padre Hurtado, Provincia de Talagante",
  "Avenida General Bustamante 76, Barrio Plaza Italia, Providencia",
  "0 fotos · 0 lugares",
),
  ficha(
  "Augus",
  "8 capturas · 6 con GPS · 8 días",
  "Avenida General Bustamante 1015, Ñuñoa, Santiago",
  "Avenida Américo Vespucio Sur 952, Las Condes, Santiago",
  "12332 fotos · 598 lugares",
),
  ficha(
  "cifuvelez",
  "7 capturas · 7 con GPS · 7 días",
  "Vargas Buston 987, San Miguel, Santiago",
  "Manuel Montt 182, Santiago",
  "5883 fotos · 200 lugares",
),
  ficha(
  "Mon",
  "7 capturas · 0 con GPS · 6 días",
  "—",
  "—",
  "0 fotos · 0 lugares",
)
)
