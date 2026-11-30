#import "rastro.typ": *
#import "graficos.typ": *
#set page(width: 820pt, height: auto, margin: 40pt, fill: blanco)
#set text(font: f-cuerpo, size: 20pt, fill: tintaC)

#text(font: f-display, weight: 700, size: 34pt)[Gráficos · prueba]
#v(20pt)

// ── FIG · EVA del evento ──
#figura(
  titulo: "Cuánto se sintió en el cuerpo al leer el expediente (EVA 0–10), por participante.",
  fuente: "Hojas de medición del 16 nov 2026. Elaboración propia.",
  alto: auto,
  cuerpo: grafico-barras(
    (
      ("P1", 8, true), ("P2", 8, true), ("P3", 7, true),
      ("P4", 6), ("P5", 2),
    ),
    maxv: 10, umbral: 7,
    nota-umbral: [Umbral del giro corporal fijado de antemano (7/10). Lo supera la mayoría: 3 de 5.],
  ),
)

#v(24pt)

// ── FIG · mapa de sorpresa ──
#figura(
  titulo: "Mapa de sorpresa: qué sabía cada participante que la aplicación hacía.",
  fuente: "Pauta de observación del desengaño, 16 nov 2026. Elaboración propia.",
  alto: auto,
  cuerpo: matriz-sorpresa(
    ("Ubicación", "Rostro-ID", "Galería", "Encuesta previa"),
    (
      ("P1", ("no", "no", "no", "si")),
      ("P2", ("no", "no", "no", "si")),
      ("P3", ("si", "sd", "si", "sd")),
      ("P4", ("no", "no", "no", "si")),
      ("P5", ("si", "no", "si", "no")),
    ),
  ),
)

#v(24pt)

// ── FIG · encuesta N=49 ──
#figura(
  titulo: "Resignación informada en la muestra propia (N=49).",
  fuente: "Encuesta propia, 2026. Elaboración propia.",
  alto: auto,
  cuerpo: grafico-barras(
    (
      ("Sabe que lo recopilan (4–5/5)", 67),
      ("Acepta términos sin leer", 61),
      ("Resignación como emoción", 47),
      ("Converge en parálisis", 77, true),
    ),
    maxv: 100, suf: "%", etw: 185pt,
  ),
)
