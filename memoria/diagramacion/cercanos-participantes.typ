// Cruce casa → negocios cercanos (<160 m) — lo que es imposible no ver al salir.
// Generado por cercanos_pdf.py · typst compile cercanos-participantes.typ
#set page(paper: "a4", margin: (top: 44pt, bottom: 44pt, left: 44pt, right: 44pt), fill: white)
#set text(font: "Google Sans Code", size: 9.5pt, fill: rgb("#121210"), lang: "es", hyphenate: false)

#let ink  = rgb("#121210")
#let gris = rgb("#7a7a72")
#let verde = rgb("#5a7d00")
#let L(t, s: 8pt) = text(size: s, weight: 500, tracking: 0.08em)[#upper(t)]

#block(width: 100%, inset: (y: 10pt), stroke: (bottom: 1.2pt + ink))[
  #grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
    text(size: 22pt, weight: 600, tracking: 0.04em)[rastro],
    L("lo que ves al salir de casa · 16/11/2026", s: 8.5pt))
]
#v(6pt)
#text(size: 8pt, fill: gris)[Negocios reales a menos de 160 m de la casa inferida. Imposible no verlos cada vez que sales.]
#v(12pt)

#let ficha(alias, dir, lugares) = block(
  width: 100%, inset: 12pt, radius: 3pt, stroke: 0.8pt + ink, breakable: false,
)[
  #grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
    text(size: 15pt, weight: 600, tracking: 0.03em)[#alias],
    text(size: 8pt, fill: gris)[#dir])
  #v(8pt)
  #line(length: 100%, stroke: 0.4pt + gris)
  #v(8pt)
  #if lugares.len() == 0 [
    #text(fill: gris)[Sin negocios registrados en el radio — zona residencial.]
  ] else [
    #grid(columns: (46pt, 96pt, 1fr), row-gutter: 6pt, column-gutter: 8pt,
      ..lugares.map(l => (
        text(fill: verde, weight: 600)[#l.at(0)],
        L(l.at(1), s: 7.5pt),
        text(weight: 600)[#l.at(2)],
      )).flatten()
    )
  ]
]

#stack(spacing: 10pt,
  ficha("matbutom", "Presidente Kennedy Lateral, Vitacura", (
    ("141 m", "peluquería", "Rizos Centre de Bellesa"),
    )),
  ficha("amargossa", "Huechuraba, Santiago", (
    )),
  ficha("Marcela", "Pasaje Río Cisnes, La Florida", (
    )),
  ficha("Fernando", "Padre Hurtado, Talagante", (
    )),
  ficha("Augus", "Avenida General Bustamante 1015, Ñuñoa", (
    ("34 m", "chemist", "Maicao"),
    ("38 m", "comida rápida", "Los Egipcios II"),
    ("54 m", "yes", "Outlet"),
    ("68 m", "clothes", "Monarch"),
    ("70 m", "supermercado", "Santa Isabel"),
    ("93 m", "storage rental", "Bodegas Akikb"),
    ("111 m", "comida rápida", "Subway"),
    ("125 m", "clothes", "Daily Basics"),
    )),
  ficha("cifuvelez", "—", ()),
  ficha("Mon", "—", ())
)
