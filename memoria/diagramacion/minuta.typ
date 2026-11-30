// Minuta / call sheet para la actriz — horarios + personas. A4 horizontal.
#set page(width: 297mm, height: 210mm, margin: 14mm, fill: white)
#set text(font: "Google Sans Code", size: 10.5pt, fill: rgb("#1A1A15"), lang: "es",
  hyphenate: false)
#let ink = rgb("#1A1A15")
#let gris = rgb("#8C8A7C")
#let L(t, s: 8.5pt) = text(size: s, weight: 500, tracking: 0.05em)[#upper(t)]

#let masthead = block(width: 100%, height: 24mm, inset: 11pt)[
  #grid(columns: (1fr, 1pt, 1fr), rows: 100%, align: (left+horizon, center, right+horizon),
    text(size: 20pt, weight: 600, tracking: 0.04em)[rastro],
    line(end: (0pt, 100%), stroke: 1pt + ink),
    align(right)[ #L("sesión de testeo", s: 7.5pt) #linebreak()
      #text(size: 20pt, weight: 500)[LUN · 16.11.2026] ])
]

#let col = (28mm, 58mm, 48mm, 40mm, 1fr)
#let encab = ("Hora", "Nombre", "Alias (app)", "Pronombre", "Confirmó").map(L)
#let fila(hora, nombre, alias, pron, conf, tenue: false) = {
  let c = if tenue { gris } else { ink }
  (text(weight: 600, fill: c)[#hora], text(fill: c)[#nombre], text(fill: c)[#alias],
   text(fill: c)[#pron], text(fill: c)[#conf])
}

#grid(columns: 1, rows: (auto, auto, auto), stroke: 1.1pt + ink,
  masthead,
  block(inset: 10pt)[ #L("documento", s: 7.5pt) #h(10pt)
    #text(size: 13pt, weight: 600)[Minuta de la sesión · orden de participantes] ],
  table(columns: col, inset: 9pt, align: (left+horizon,) * 5,
    stroke: 0.9pt + ink,
    ..encab,
    ..fila("13:30", "Mateo", "matbutom", "él", "sí"),
    ..fila("14:05", "Maite", "amargossa", "ella", "sí"),
    ..fila("14:40", "Marcela", "marcela", "ella", "sí"),
    ..fila("15:15", "Fernando", "fernando", "él", "por confirmar"),
    ..fila("15:50", "Augusto", "augus", "él", "sí"),
    ..fila("16:25", "Santiago", "cifuvelez", "él", "sí"),
    ..fila("17:00", "Monserrat", "mon", "ella", "por confirmar"),
  ),
)

#v(8pt)
#grid(columns: (1fr, 1fr), gutter: 14pt,
  block(stroke: 1.1pt + ink, inset: 11pt, width: 100%)[
    #L("tiempos") #v(6pt)
    #set par(leading: 0.6em)
    25 min por persona · 10 min de intervalo entre cada una.#linebreak()
    Montaje 11:00–13:00 · primera entrada 13:30 · última salida 17:25.
  ],
  block(stroke: 1.1pt + ink, inset: 11pt, width: 100%)[
    #L("recordatorios para la actriz") #v(6pt)
    #set par(leading: 0.6em)
    · El *patrón de lugares se lee en vivo* del expediente, no viene escrito.#linebreak()
    · Las fotos de la galería *se muestran en la pantalla* de la biometría, no impresas.#linebreak()
    · A cada persona se la trata por su *alias* y su *pronombre*.#linebreak()
    · Fernando y Monserrat *aún no confirman*: revisar antes de la sesión.
  ],
)
