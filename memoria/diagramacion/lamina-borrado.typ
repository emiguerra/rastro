// Lámina de borrado — se muestra en el iPad (pantalla completa). Links tocables.
// Render: typst compile lamina-borrado.typ lamina-borrado.pdf --font-path fonts
#set page(width: 1024pt, height: 768pt, margin: 48pt, fill: white)
#set text(font: "Google Sans Code", size: 15pt, fill: rgb("#1A1A15"), lang: "es",
  hyphenate: false)
#let ink = rgb("#1A1A15")
#let L(t, s: 11pt) = text(size: s, weight: 500, tracking: 0.08em)[#upper(t)]

#grid(columns: 1, rows: (auto, 1fr), stroke: 1.2pt + ink,
  // cabecera
  block(width: 100%, inset: 20pt)[
    #grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
      text(size: 30pt, weight: 600, tracking: 0.04em)[rastro],
      L("borrar tus datos", s: 12pt))
  ],
  // cuerpo: QR a la izquierda, instrucciones a la derecha
  block(width: 100%, height: 100%, inset: 30pt)[
    #grid(columns: (auto, 1fr), column-gutter: 42pt, align: (center + horizon, left + horizon),
      // QR
      block[
        #box(stroke: 1.2pt + ink, inset: 14pt)[#image("qr-eliminar-datos.png", width: 230pt)]
        #v(10pt)
        #align(center)[#L("escanéalo con tu teléfono", s: 10pt)]
      ],
      // texto
      block[
        #text(size: 26pt, weight: 600)[Puedes borrar todo lo tuyo cuando quieras.]
        #v(16pt)
        #text(size: 16pt)[Se borran tus fotos, el escaneo de tu rostro, tus ubicaciones y tu
        perfil. Es inmediato y no se puede deshacer.]
        #v(22pt)
        #L("tu código", s: 10pt)
        #v(6pt)
        #box(stroke: 1.5pt + ink, inset: (x: 16pt, y: 10pt))[
          #text(size: 30pt, weight: 600, tracking: 0.08em)[RSTR-6D10]]
        #v(8pt)
        #text(size: 14pt)[Necesitas tu *alias* y este código. Sin el código, nadie más puede
        borrar tus datos.]
        #v(22pt)
        #L("toca para abrir", s: 10pt)
        #v(8pt)
        #link("https://rastrapp.github.io/rastrapp/eliminar-datos/")[
          #box(width: 100%, stroke: 1.2pt + ink, inset: (x: 14pt, y: 11pt))[
            #grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
              text(size: 15pt, weight: 600)[Borrar mis datos],
              text(size: 12pt)[rastrapp.github.io/rastrapp/eliminar-datos →])]]
        #v(8pt)
        #link("https://rastrapp.github.io/rastrapp/privacidad/")[
          #box(width: 100%, stroke: 1.2pt + ink, inset: (x: 14pt, y: 11pt))[
            #grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
              text(size: 15pt, weight: 600)[Política de privacidad],
              text(size: 12pt)[rastrapp.github.io/rastrapp/privacidad →])]]
      ],
    )
  ],
)
