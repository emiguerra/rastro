// §4 Descripción del proyecto — montaje editorial. Render a imagen, sin PDF.
#import "rastro.typ": *
#show: conf

// ===================== PORTADILLA (negra) =====================
#portadilla(
  num: "04", codigo: "B",
  titulo: "Descripción del proyecto",
  bajada: [rastro es un dispositivo de vigilancia consentida en dos fases: una aplicación
  móvil que durante una semana opera como juego social y recolecta en silencio el recorrido
  de quien la usa, y un evento de revelación donde cada participante recibe, impreso en papel
  y desbloqueado con su propio cuerpo, el expediente que construyó sin saberlo.],
)

// ===================== BLOQUE 1 =====================
#columns(3, gutter: GUT)[
  #p-cuerpo[
    La obra no habla de la extracción de datos. La realiza sobre sus participantes, con
    consentimiento declarado y aceptado, y la desmonta después frente a ellos.

    rastro es diseño crítico del presente. Donde el diseño especulativo imagina futuros para
    advertir, rastro trabaja sobre la extracción que ya ocurre en cada teléfono y la vuelve
    perceptible. Es, en los términos de DiSalvo (2012), *diseño adversarial*: pone en escena
    el conflicto que los sistemas de datos mantienen fuera de vista y lo vuelve disputable.
    Su soporte es el teléfono que la persona ya carga; su desenlace, el expediente que le
    devuelve.
  ]

  #pull[Ninguna sala, ningún objeto de galería.]

  #h2[4.0 El abanico, re-argumentado]
  #p-cita[«El wearable tiene mayor alcance, pero su propio precedente comercial, Amazon Halo
  […] demuestra que ese formato deja al usuario portador sin ninguna instancia de auditoría
  o testeo mientras lo usa, exactamente lo que la instalación controlada permite corregir.»]
  #p-cuerpo[
    *El proyecto terminó haciendo justo eso*: una app que la persona carga en el bolsillo una
    semana, en su vida cotidiana, sin supervisión. El teléfono es el wearable universal.

    *Primero, el abanico tenía una cuarta opción que no se vio.* Entre el objeto portátil y la
    instalación había una posibilidad que ninguna de las tres cubría: una *aplicación social
    distribuida*, que no es un objeto que se fabrica ni una sala que se monta, sino software
    que entra al teléfono que la persona ya carga. Se descubrió cuando la prueba de canal del
    10 de octubre demostró que el dato había que capturarlo en el origen.

    *Segundo, la falta de auditoría dejó de ser un defecto y pasó a ser el argumento.* Lo que
    la instalación controlaba, la app lo deja suelto a propósito. La extracción real ocurre sin
    testigos, y una obra que la reproduce en condiciones de laboratorio no reproduce el
    fenómeno: reproduce su maqueta. Que durante esa semana nadie observe a nadie es la
    condición que hace que el dato valga.
  ]

  #h2[4.1 Fase 01 — La semana]
  #p-cuerpo[
    La aplicación se distribuye a un grupo de participantes mayores de edad que no conocen el
    propósito real del estudio. El onboarding reproduce con fidelidad el patrón de cualquier
    aplicación social: un nombre de usuario, términos y condiciones, un registro biométrico y
    una foto de perfil. Tres decisiones de diseño operan dentro de ese trámite aparentemente
    neutro.

    *Los términos y condiciones son deliberadamente ilegibles.* Trece secciones de lenguaje
    jurídico que declaran con precisión todo lo que la aplicación recolecta. Nadie los lee. Esa
    omisión no es un descuido del participante: es la resignación informada ocurriendo en
    tiempo real, documentada por el propio sistema.

    *La biometría se pide con un pretexto y se usa como llave.* La aplicación solicita un
    registro facial para «proteger tu diario privado». En la fase 02, ese mismo rostro es lo
    que abre su expediente: el cuerpo que cedió sin pensarlo se vuelve la llave de su propia
    vigilancia.
  ]

  #pull[El participante ve el juego social; no ve su ubicación.]
]

// ===================== FIGURA 01 — doble lectura (tabla) =====================
#figura(
  titulo: [Estructura de doble lectura del dispositivo.],
  cuerpo: {
    set text(font: f-mono, size: 17pt, fill: tintaC)
    table(
      columns: (1fr, 1.3fr, 1.6fr),
      inset: 13pt, align: left + horizon,
      stroke: 0.7pt + lineaC,
      table.header(
        text(fill: verdeT, weight: 500)[FASE],
        text(fill: verdeT, weight: 500)[QUÉ VE EL PARTICIPANTE],
        text(fill: verdeT, weight: 500)[QUÉ OCURRE DE VERDAD],
      ),
      [Onboarding], [«Protege tu diario con tu rostro»], [Entrega la biometría = llave futura],
      [Semana], [Juego de fotos diarias], [Se registra su recorrido por comuna y día],
      [Evento · afuera], [Fiesta de lanzamiento], [La trampa colectiva],
      [Evento · cabina], [Desbloqueo con su cuerpo], [Revelación 1-a-1 + lectura corporal + expediente],
      [Después], [La aplicación sigue ahí], [Se mide si la desinstala],
    )
  },
)

#pagebreak()

// ===================== BLOQUE 2 — camuflaje + evento =====================
#columns(3, gutter: GUT)[
  #h2[4.2 El camuflaje]
  #p-cuerpo[
    La aplicación que usa el participante *no lleva la identidad gráfica de rastro*. Es negra y
    blanca, tipografía neutra, estética de aplicación social genérica. La marca del proyecto se
    reserva íntegramente para la revelación: el panel de la investigadora, el expediente
    impreso, el montaje del evento.

    Esta decisión fue un pivote, no un punto de partida. Las primeras versiones pintaron la
    aplicación con la identidad del proyecto y el efecto fue contraproducente: una aplicación
    que se ve crítica activa la sospecha del participante, y un participante que sospecha deja
    de comportarse como usuario, lo que contamina el dato. El valor de la pieza vive en el
    contraste entre una fachada mundana y una revelación brutal. Si la fachada anuncia el
    golpe, no hay golpe.
  ]

  #h2[4.3 Fase 02 — El evento de revelación]
  #p-cuerpo[
    Los participantes son convocados a un «evento de lanzamiento». La trampa es colectiva; el
    golpe es individual y privado. El formato es un confesionario dentro de una fiesta. De uno
    en uno, los participantes entran a una cabina donde hacen el gesto biométrico con que
    desbloqueaban la aplicación, se les lee el rostro frente a una malla facial proyectada en
    vivo, y reciben el expediente impreso en mano.

    El expediente es el remate de la pieza. Todo lo que la semana dispersó en capturas sueltas
    se reúne en un solo objeto que cabe en la mano: el recorrido, las horas, el rostro. Lo que
    estaba disperso y era ilegible se vuelve una secuencia que dice «alguien pasó por ahí», y
    ese alguien es ella. Es el momento en que el dato se vuelve información, y la información,
    algo que no puede volver a no saberse.
  ]
]

// ===================== BLOQUE 3 — ética + métrica + postura =====================
#pagebreak()
#columns(3, gutter: GUT)[
  #h2[4.4 Ética: engaño autorizado con desengaño]
  #p-cuerpo[
    El diseño del proyecto es un engaño, y por eso su justificación ética tiene que ser
    explícita y anterior a la ejecución. La American Psychological Association (2017) admite el
    engaño en investigación bajo tres condiciones acumulativas: que un valor significativo lo
    justifique y no haya alternativas viables; que no se engañe sobre investigaciones que
    causen dolor o angustia severa; y que el engaño se explique tan pronto como sea factible,
    nunca después del cierre de la recolección, permitiendo retirar los datos (Estándar 8.07).

    rastro cumple esas condiciones por construcción: el evento de revelación es el desengaño,
    ocurre antes del cierre de la recolección y es el núcleo de la obra. La alternativa no
    engañosa no es viable porque anularía el objeto de estudio.
  ]

  #h3[Los dos consentimientos]
  #p-cuerpo[
    El consentimiento del proyecto opera en dos planos y conviene no confundirlos. El texto que
    el participante acepta dentro de la aplicación es parte de la obra: está escrito para no
    leerse, y esa ilegibilidad es justamente lo que la pieza expone. El consentimiento de la
    investigación es otro, va aparte y sí se entiende: declara el tratamiento del rostro y la
    ubicación, con su finalidad, su plazo y la vía para borrarlos. La Ley 21.719 exige para
    esos datos un consentimiento expreso e informado, y la obra lo cumple en el evento de
    revelación, donde el engaño se deshace y cada persona recibe la información completa junto
    con la opción de eliminar todo su rastro.
  ]

  #h2[4.5 La métrica estrella: la desinstalación]
  #p-cuerpo[
    El proyecto mide su efecto por conducta y no por autorreporte, para esquivar el sesgo de
    deseabilidad social que afecta a cualquier pregunta directa sobre privacidad. La métrica es
    un gradiente, no un binario.
  ]

  #h2[4.6 La postura: qué busca revelar]
  #p-cuerpo[
    rastro no le pide a nadie que deje de usar sus aplicaciones ni le entrega una herramienta
    para protegerse. Revela que la extracción es invisible y asimétrica, que el consentimiento
    firmado sin leer y olvidado es legal pero vacío, y que los sistemas que procesan esos
    datos, la IA incluida, operan sobre lo que la persona no alcanza a percibir.

    El proyecto no se exime de lo que critica. rastro extrae para revelar la extracción, y por
    eso se sostiene en los estándares que les exige a los sistemas que cuestiona: consentimiento
    declarado, rostros que no se centralizan, recorrido por comuna y no por dirección, una
    fecha de borrado. Si no, sería lo mismo que denuncia.
  ]

  #pull[Ellos saben dónde estuviste; tú no sabes qué saben.]
]

// ===================== FIGURA 02 — gradiente (diagrama dibujado) =====================
#let paso(n, titulo, desc, fuerte: false) = box(
  width: 100%, inset: 18pt, radius: 3pt,
  fill: if fuerte { negro } else { cajaC },
  stroke: (top: 4pt + verde),
)[
  #set text(fill: if fuerte { tintaO } else { tintaC })
  #text(font: f-mono, size: 15pt, fill: verde)[0#n]
  #v(7pt)
  #text(font: f-display, weight: 600, size: 23pt)[#titulo]
  #v(6pt)
  #text(font: f-cuerpo, size: 16pt, fill: if fuerte { tenueO } else { tenueC })[#desc]
]
#figura(
  titulo: [Gradiente de desinstalación: la conducta, no el autorreporte.],
  cuerpo: grid(columns: (1fr, 1fr, 1fr), gutter: 22pt,
    paso("1", "Desinstaló", "El golpe movió conducta.", fuerte: true),
    paso("2", "La silenció", "Incomodidad sin ruptura."),
    paso("3", "Sigue activa", "Resignación operando en vivo."),
  ),
)
