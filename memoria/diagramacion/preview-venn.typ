#import "rastro.typ": *
// Paleta estudio.html (modo oscuro)
#let e-negro = rgb("#0b0b0b")
#let e-verde = rgb("#c8f31d")
#let e-blanco = rgb("#f2f2ee")
#let e-tenue = rgb("#8a8a85")
#let e-mono = "Space Mono"

#set page(width: 560pt, height: 620pt, margin: 0pt, fill: e-negro)

#let R = 130pt
#let dash = (paint: e-verde, thickness: 1.2pt, dash: "dashed")
#let lab(a, b) = align(center, text(font: e-mono, weight: 400, size: 12pt, fill: e-blanco, tracking: 0.08em)[#upper(a)\ #upper(b)])

#block(width: 560pt, height: 620pt)[
  // tres círculos punteados verdes (firma de estudio.html)
  #place(top + left, dx: 280pt - R, dy: 230pt - R, circle(radius: R, stroke: dash))
  #place(top + left, dx: 210pt - R, dy: 350pt - R, circle(radius: R, stroke: dash))
  #place(top + left, dx: 350pt - R, dy: 350pt - R, circle(radius: R, stroke: dash))

  // centro: rastro en verde
  #place(top + left, dx: 280pt - 55pt, dy: 310pt - 13pt,
    box(width: 110pt, align(center, text(font: e-mono, weight: 700, size: 18pt, fill: e-verde)[rastro])))

  // etiquetas + guías
  #place(top + left, dx: 280pt - 95pt, dy: 42pt, box(width: 190pt, lab("Vigilancia digital", "y capitalismo de datos")))
  #place(top + left, dx: 280pt, dy: 84pt, line(start: (0pt,0pt), end: (0pt, 68pt), stroke: 0.6pt + e-tenue))

  #place(top + left, dx: 34pt, dy: 502pt, box(width: 180pt, lab("Diseño crítico", "y phygital")))
  #place(top + left, dx: 150pt, dy: 470pt, line(start: (0pt,0pt), end: (46pt, -58pt), stroke: 0.6pt + e-tenue))

  #place(top + left, dx: 352pt, dy: 502pt, box(width: 190pt, lab("Postfenomenología", "y reducción sentida")))
  #place(top + left, dx: 410pt, dy: 470pt, line(start: (0pt,0pt), end: (-46pt, -58pt), stroke: 0.6pt + e-tenue))
]
