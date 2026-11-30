// Calibración del ritmo vertical. Líneas base cada 30pt; el texto debe caer en ellas.
#import "rastro.typ": *
#set page(width: 900pt, height: 960pt, fill: white, margin: (x: 60pt, y: 60pt))

// líneas base de referencia
#for r in range(30) {
  place(top + left, dy: r * 30pt,
    line(start: (0pt, 0pt), length: 780pt, stroke: 0.5pt + rgb("#C9C6BA")))
}

// ---- CUERPO: objetivo avance = 30pt ----
#set text(font: f-cuerpo, size: 20pt, fill: negro)
#set par(leading: 10pt, spacing: 30pt, justify: true, first-line-indent: 0pt)

La extracción real ocurre sin testigos. Una obra que la reproduce en condiciones de
laboratorio no reproduce el fenómeno: reproduce su maqueta. Que durante esa semana nadie
observe a nadie es la condición que hace que el dato valga.

El teléfono es el wearable universal, y lo que la instalación controlaba, la app lo deja
suelto a propósito. La extracción real ocurre sin testigos.
