#import "rastro.typ": *
#import "graficos.typ": *
#set page(width: 900pt, height: auto, margin: 40pt, fill: blanco)
#set text(font: f-cuerpo, size: 20pt, fill: tintaC)

#text(font: f-display, weight: 700, size: 34pt)[§7 Proceso · diagramas nuevos]
#v(20pt)

// ── FIG · pipeline de metadatos (7.3) ──
#figura(
  titulo: "Pipeline de metadatos: del gesto a la comuna, sin retener la coordenada.",
  fuente: "Bitácora, entradas de sistema de metadatos. Elaboración propia.",
  alto: auto,
  cuerpo: pines-elipse(
    titulo: "Captura → comuna → descarte",
    sub: "decisión de privacidad, no solo de precisión",
    alto: 340pt,
    (
      pin(etiqueta: "Captura GPS", detalle: "en el instante de la foto, dentro de la app", altura: 0.45),
      pin(etiqueta: "Point-in-polygon", detalle: "comuna por límites oficiales de la RM (Nominatim)", altura: 0.68),
      pin(etiqueta: "Descarte", detalle: "la coordenada exacta se elimina tras asignar la comuna", altura: 0.95, destacado: true),
    ),
  ),
)

#v(28pt)

// ── FIG · evento en vivo (7.7) ──
#figura(
  titulo: "El evento en vivo: la máquina propone, la persona decide.",
  fuente: "Bitácora del proyecto, entradas del 16 de noviembre de 2026. Elaboración propia.",
  alto: auto,
  cuerpo: pines-elipse(
    titulo: "Reconocimiento → confirmación → proyección → impresión",
    sub: "el criterio ético de 7.5 llevado a la puesta en escena",
    alto: 340pt,
    (
      pin(etiqueta: "iPad reconoce", detalle: "comparación facial local, 128 dimensiones", altura: 0.5),
      pin(etiqueta: "Investigadora confirma", detalle: "toque manual — el trigger humano, no el automatismo", altura: 0.95, destacado: true),
      pin(etiqueta: "Identidad proyectada", detalle: "recién ahí aparece en pantalla, frente a la malla", altura: 0.62),
      pin(etiqueta: "Expediente impreso", detalle: "rostro + registro + mapa con etiqueta de comuna", altura: 0.78),
    ),
  ),
)

#v(28pt)

// ── FIG · timeline de implementación (7.5) ──
#figura(
  titulo: "Implementación (Flutter): del toolchain al bug del avatar.",
  fuente: "Bitácora del proyecto, 20 oct – 3 nov 2026. Elaboración propia.",
  alto: auto,
  cuerpo: pines-elipse(
    titulo: "Seis semanas, de cero a producción",
    sub: "20 oct – 3 nov 2026",
    alto: 320pt,
    (
      pin(etiqueta: "20–21 OCT · Toolchain", detalle: "JDK 25 vs Gradle → JDK 21. Disco al 97%", altura: 0.42),
      pin(etiqueta: "24 OCT · Tel. físico", detalle: "flutter run roto en Xcode 26", altura: 0.58),
      pin(etiqueta: "25 OCT · Depuración", detalle: "3 bugs nativos vía logs del equipo", altura: 0.74),
      pin(etiqueta: "1 NOV · Seguridad", detalle: "repos públicos + RLS permisivo", altura: 0.88, destacado: true),
      pin(etiqueta: "3 NOV · Tres frentes", detalle: "bug del avatar, BD, match del panel", altura: 1.0, destacado: true),
    ),
  ),
)
