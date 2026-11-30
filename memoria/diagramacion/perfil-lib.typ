// Perfil digital por participante (pantalla 16:9). Rostro + stats + todas las capturas.
#let ink = rgb("#1A1A15")
#let caja = rgb("#EFEDE4")
#let verde = rgb("#6FA300")
#let L(t, s: 10pt) = text(font: "Google Sans Code", size: s, weight: 500, tracking: 0.06em)[#upper(t)]

#let perfil(alias: "—", rostro: none, n_cap: 0, n_gal: none, items: ()) = {
  set page(width: 1920pt, height: 1080pt, margin: (x: 70pt, y: 60pt), fill: white)
  set text(font: "Google Sans Code", size: 15pt, fill: ink, lang: "es", hyphenate: false)
  // cabecera
  grid(columns: (auto, 1fr), gutter: 34pt, align: (left, left + horizon),
    box(width: 150pt, height: 150pt, clip: true, stroke: 1.2pt + ink, fill: caja)[
      #if rostro != none { image(rostro, width: 100%, height: 100%, fit: "cover") }
    ],
    [
      #L("rastro · expediente del participante", s: 13pt, )
      #v(8pt)
      #text(size: 60pt, weight: 600)[#alias]
      #v(10pt)
      #text(font: "Google Sans Code", size: 18pt, fill: rgb("#444"))[
        #n_cap capturas registradas con su hora y lugar#if n_gal != none [ · #n_gal fotos en tu galería]]
    ],
  )
  v(14pt)
  line(length: 100%, stroke: 2.5pt + verde)
  v(24pt)
  // grilla de todas las capturas
  let ncol = 5
  grid(columns: (1fr,) * ncol, column-gutter: 16pt, row-gutter: 16pt,
    ..items.map(((r, m)) => block[
      #box(width: 100%, height: 150pt, clip: true, stroke: 0.9pt + ink, fill: caja)[
        #if r != none { image(r, width: 100%, height: 100%, fit: "cover") }
      ]
      #v(5pt)
      #text(font: "Google Sans Code", size: 12pt, fill: rgb("#444"))[#m]
    ])
  )
}
