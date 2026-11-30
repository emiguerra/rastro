// Muestra de diseño — alternación negro/blanco. NO es la memoria completa.
#import "rastro.typ": *
#show: conf

// ---------- PÁGINA 1: PORTADILLA (negra) ----------
#portadilla(
  num: "04", codigo: "B",
  titulo: "Descripción del proyecto",
  bajada: [rastro es un dispositivo de vigilancia consentida en dos fases: una aplicación
  que durante una semana opera como juego social y recolecta en silencio el recorrido de
  quien la usa, y un evento donde cada participante recibe, impreso y desbloqueado con su
  propio cuerpo, el expediente que construyó sin saberlo.],
)

// ---------- PÁGINA 2: CONTENIDO (blanca) · 2 columnas + pull ----------
#columns(2, gutter: GUT)[
  #p-cuerpo[
    La obra no habla de la extracción de datos. La realiza sobre sus participantes, con
    consentimiento declarado y aceptado, y la desmonta después frente a ellos.

    rastro es diseño crítico del presente. Donde el diseño especulativo imagina futuros
    para advertir, rastro trabaja sobre la extracción que ya ocurre en cada teléfono y la
    vuelve perceptible. Es, en los términos de DiSalvo (2012), *diseño adversarial*: pone
    en escena el conflicto que los sistemas de datos mantienen fuera de vista.
  ]
  #colbreak()
  #pull[El participante ve el juego social; no ve su ubicación.]
  #p-cuerpo[
    Durante siete días, una notificación diaria a hora aleatoria pide una foto del momento,
    y en ese instante se registra la geolocalización. La asimetría que la obra denuncia
    está implementada en la interfaz.
  ]
]

#v(22pt)
#grid(columns: (1.4fr, 1fr), gutter: GUT,
  figura(alto: 280pt, titulo: [Estructura de doble lectura del dispositivo.]),
  leyenda(titulo: "LEYENDA — DOBLE LECTURA",
    [● qué ve el participante],
    [● qué ocurre de verdad],
    [● punto de captura (foto + GPS)],
  ),
)

// ---------- PÁGINA 3: CONTENIDO (blanca) · 3 columnas ----------
#pagebreak()
#text(font: f-display, weight: 600, size: T.h2)[4.1 Fase 01 — La semana]
#v(16pt)
#columns(3, gutter: 40pt)[
  #p-cuerpo[
    La aplicación se distribuye a un grupo de participantes mayores de edad que no conocen
    el propósito real del estudio.

    *Los términos son deliberadamente ilegibles.* Trece secciones de lenguaje jurídico que
    declaran con precisión todo lo que la aplicación recolecta. Nadie los lee.

    Esa omisión no es un descuido: es la resignación informada ocurriendo en tiempo real,
    documentada por el propio sistema. El consentimiento es legalmente válido y
    experiencialmente nulo, y esa distancia es lo que la obra quiere hacer visible.

    La biometría se pide con un pretexto y se usa como llave: el cuerpo que cedió sin
    pensarlo se vuelve la llave de su propia vigilancia.
  ]
]
