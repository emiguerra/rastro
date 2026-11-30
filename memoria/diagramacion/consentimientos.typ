// Consentimientos — estilo DOCKET (ticket de tintorería, ref. Song for the Mute).
// Cabecera con marca + número · tabla solo para los campos · firma separada.
// Todo negro sobre papel, Google Sans Code. A4.
#set page(width: 210mm, height: 297mm, margin: 15mm, fill: white)
#set text(font: "Google Sans Code", size: 10pt, fill: rgb("#1A1A15"), lang: "es",
  hyphenate: false)
#set par(justify: false, leading: 0.62em, spacing: 0.7em)

#let ink = rgb("#1A1A15")
#let L(t, s: 8.5pt) = text(size: s, weight: 500, tracking: 0.05em)[#upper(t)]
#let check = box(width: 12pt, height: 12pt, stroke: 1pt + ink)
#let punteado = box(width: 1fr, repeat[.])

// --- MASTHEAD: marca espaciada | regla vertical | número grande ---
#let masthead(serial, etiqueta) = block(width: 100%, height: 34mm, inset: 12pt)[
  #grid(columns: (1fr, 1pt, 1fr), rows: 100%, align: (left + horizon, center, right + horizon),
    text(size: 20pt, weight: 600, tracking: 0.04em)[rastro],
    line(start: (0pt, 0pt), end: (0pt, 100%), stroke: 1pt + ink),
    [
      #align(right)[
        #L(etiqueta, s: 7.5pt) #linebreak()
        #text(size: 30pt, weight: 500)[#serial]
      ]
    ],
  )
]

// --- zona TÍTULO (fuera de la tabla) ---
#let titulo-z(t) = block(width: 100%, inset: (x: 12pt, y: 9pt))[
  #L("documento", s: 7.5pt) #h(10pt) #text(size: 13pt, weight: 600)[#t]
]

// --- zona IDENTIDAD: alias | fecha (datos separados del contenido) ---
#let identidad = block(width: 100%, inset: 0pt)[
  #grid(columns: (1fr, 1pt, 0.8fr), rows: 18mm, align: (left + horizon, center, left + horizon),
    block(inset: 12pt)[ #L("alias") #v(8pt) #punteado ],
    line(end: (0pt, 100%), stroke: 1pt + ink),
    block(inset: 12pt)[ #L("fecha") #v(8pt)
      #box(width: 30pt, repeat[.]) / #box(width: 30pt, repeat[.]) / 2026 ],
  )
]

// --- tabla de CAMPOS (solo especificaciones) ---
#let campos(filas) = table(
  columns: (34mm, 1fr), inset: 11pt, align: (left + top, left + top),
  stroke: (x, y) => (
    left: if x == 1 { 0.9pt + ink } else { none },
    top: if y > 0 { 0.9pt + ink } else { none },
  ),
  rows: (1fr,) * (filas.len()),
  ..filas.map(((et, c)) => (L(et), c)).flatten()
)

// --- zona FIRMA (separada) + sello ---
#let firma-z = block(width: 100%, inset: 12pt)[
  #grid(columns: (1fr, auto), align: (left + bottom, right + bottom),
    [ #L("firma") #v(10pt) #box(width: 80%, repeat[.]) ],
    text(size: 9pt, tracking: 0.04em)[rastro · 2026],
  )
]

#let resp(a, b) = grid(row-gutter: 11pt,
  grid(columns: (auto, 1fr), column-gutter: 10pt, align: (horizon, horizon), check, [#a]),
  grid(columns: (auto, 1fr), column-gutter: 10pt, align: (horizon, horizon), check, [#b]))

// --- ensamble del docket: marco externo + zonas + tabla que llena ---
#let docket(serial, etiqueta, titulo, filas) = grid(
  columns: 1, rows: (auto, auto, auto, 1fr, auto),
  stroke: 1.1pt + ink,
  masthead(serial, etiqueta),
  titulo-z(titulo),
  identidad,
  block(width: 100%, height: 100%, inset: 0pt)[#campos(filas)],
  firma-z,
)

// ======================= DOC 1 =======================
#docket("01", "folio", "Consentimiento informado de participación", (
  ("Estudio", [Es una investigación de diseño sobre cómo las personas se relacionan con su
    archivo personal de fotos. Participaste usando una aplicación de fotos durante una
    semana y hoy cerramos esa etapa.]),
  ("La sesión de hoy", [Dura alrededor de veinticinco minutos. Vas a ver el archivo que se
    armó con tu participación y conversamos sobre eso.]),
  ("Es voluntaria", [Puedes dejar de participar en cualquier momento, sin dar explicaciones
    y sin ninguna consecuencia. Si prefieres parar, se para.]),
  ("Una nota honesta", [Por razones de método, hay detalles del estudio que no se pueden
    explicar antes de empezar. Se te explican completos al terminar la sesión de hoy, antes
    de que te vayas. Nada queda oculto después de eso.]),
  ("Tus datos", [Tu identidad queda bajo el alias que elegiste. No se pidió tu correo ni tu
    número. Puedes pedir que se borre todo tu material cuando quieras.]),
  ("Acepto", [He leído esto, se me explicó lo que no entendí y acepto participar en la
    sesión de hoy.]),
))

#pagebreak()

// ======================= DOC 2 =======================
#docket("02", "folio", "Autorización de grabación", (
  ("Qué autorizas", [Que la sesión de hoy se grabe en video y audio.]),
  ("Para qué", [Es un respaldo interno del equipo de investigación, para revisar con calma
    lo conversado y no depender de la memoria.]),
  ("Quién la ve", [Solo el equipo de investigación. No se publica, no se sube a ninguna
    parte y no se muestra fuera de ese uso interno.]),
  ("No es para mostrarla", [Si más adelante se quisiera usar parte del material en una pieza
    pública, se te pide una autorización distinta y aparte, al final de la sesión.]),
  ("Puedes decir que no", [La sesión se hace igual, sin grabar, y no cambia nada de tu
    participación. Puedes pedir que se elimine la grabación cuando quieras.]),
  ("Respuesta", resp(
    [Sí, autorizo la grabación como respaldo interno.],
    [No autorizo la grabación.])),
))

#pagebreak()

// ======================= DOC 3 (tras el desengaño) =======================
#docket("03", "expediente", "Autorización de uso de material audiovisual", (
  ("Lo que ahora sabes", [Durante la semana la aplicación registró, además de tus fotos, el
    lugar y la hora de cada una, un escaneo de tu rostro y el momento en que abrías la app.
    Con eso se armó el archivo que viste hoy. No fue un acceso indebido: son los permisos que
    la aplicación pidió y que se aceptaron al instalarla.]),
  ("Qué datos hay sobre ti", [
    #set list(spacing: 0.55em, marker: [·])
    - Las fotos que tomaste durante la semana.
    - El lugar, resuelto por comuna, y la hora de cada foto.
    - El escaneo de tu rostro, usado para reconocerte hoy.
    - Fotos de tu galería a las que la aplicación tuvo acceso.
  ]),
  ("Cómo se guardan", [Tu identidad está bajo alias, nunca con tu nombre ni tu RUT. El
    recorrido se guarda por comuna y no por dirección. El registro solo se puede eliminar por
    completo.]),
  ("Qué autorizas", [Que el video grabado hoy se pueda usar en una pieza documental sobre el
    proyecto. Es distinto del respaldo interno que autorizaste al llegar: esto es para
    mostrarlo en público.]),
  ("Tus derechos", [Puedes decir que no, y nada cambia. Puedes decir que sí y arrepentirte
    después. Puedes pedir el borrado de todo tu material cuando quieras, en:
    #linebreak() #text(size: 9.5pt)[rastrapp.github.io/rastrapp/eliminar-datos]
    #linebreak() Necesitas tu alias y este código: #box(stroke: 1pt + ink, inset: (x: 6pt, y: 3pt))[#text(weight: 600)[RSTR-6D10]]]),
  ("Respuesta", resp(
    [Autorizo el uso del video en una pieza documental del proyecto.],
    [No autorizo el uso del video.])),
))
