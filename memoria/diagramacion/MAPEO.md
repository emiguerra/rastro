# Mapeo de diagramas · Memoria rastro

Recorrido de `limpias/` (§1 a §10, versión del 30 nov 2026, antes de pasar las correcciones
del docx). Para cada contenido que podría dibujarse: dónde está, qué diría el diagrama con el
texto real, el veredicto y por qué.

## Cuándo un contenido merece diagrama

Merece diagrama cuando tiene una **estructura** que la prosa no deja ver de una sola mirada:

- **secuencia** en el tiempo (antes, después, hitos),
- **relación** entre partes (qué lleva a qué, qué converge en qué),
- **comparación** de cifras o de casos,
- **posición** sobre dos ejes.

No merece diagrama cuando:

- es un **argumento lineal** que el texto ya cuenta bien,
- es **un solo dato** (va destacado en el texto),
- es una **lista sin relaciones** entre sus ítems,
- **una tabla ya lo resuelve**,
- es algo que se entiende mejor con una **foto o una pantalla real**,
- **expone a participantes**.

Cada nodo del diagrama tiene que llevar una afirmación y, si la hay, su fuente. Si un nodo
solo puede decir «Semana» o «Evento», el contenido todavía no está listo para dibujarse.

**Veredictos:**

| Marca | Significa |
|---|---|
| ✔ | Va como diagrama (nuevo, rehacer o mantener) |
| ✕ | No va como diagrama (se dice qué va en su lugar) |
| ⚠ | Bloqueado: el texto tiene que cambiar antes de dibujar |

**Prioridad:** alta = sostiene el argumento o la evidencia · media = mejora clara de lectura · baja = opcional.

**Plantillas:** son las de aulaMaker (eje, convergencia, etapas, recorrido, venn, bloques,
trayectorias, barras, linea, arbol, tablaT, matriz, ciclo, cadena, escala, tiempos, flujo,
antes, anillos, dato). ★ marca una plantilla que no existe y habría que hacer.

---

## §1 Introducción

| Dónde | Qué se visualiza (contenido real) | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| Antecedentes · `fig:ejes` | **Dos fallas, cinco casos.** «No se sintió»: Johatsu (el rostro ya fue capturado antes de irse), Clearview (30.000 M de imágenes sin aviso), Anthropic-Chile (consultas que viajan a EE.UU. en la ventana de la Ley 21.719). «Se midió y siguió igual»: Gender Shades (34,7 % vs 0,8 %, se siguió vendiendo), Amazon Halo (puntajes de voz sesgados, el mecanismo sigue en otros productos). | ✔ rehacer | tablaT | alta |
| Caso 2 · `fig:clearview` | Hoy son dos cifras sueltas (30.000 M / 3.100). Lo que el caso cuenta es una **cadena**: foto publicada → 30.000 M de imágenes → vectores biométricos → 3.100 agencias → ICE, Mobile Fortify, 200 M de rostros (Cox, 2025) → +170 ciudadanos detenidos (Foy, 2025). «El sistema que vendió un rostro hoy decide a quién detener.» | ✔ rehacer como cadena | cadena | media |
| Motivación, Casos 1, 3 y 5, Síntesis | Son argumento narrativo y la síntesis repite lo de `ejes`. | ✕ texto | — | — |

## §2 Marco teórico

| Dónde | Qué se visualiza | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| Intro · `lado:ambitos` | El texto dice que los tres ámbitos son **«momentos de un mismo argumento, cada uno incompleto sin el que lo antecede»**: (1) diagnóstico, el sistema mide sin fundamento y reparte el error; (2) intervención pública, el diseño expone el fallo (Lozano-Hemmer, AJL); (3) escala corporal, el error se siente en un solo cuerpo. **El Venn actual dibuja una intersección, y el texto describe una secuencia.** | ✔ rehacer | cadena (3 eslabones: qué prueba cada uno y qué deja abierto) | alta |
| Ámbito 1 | **Hilo de autores encadenados por preguntas.** El propio texto dice qué pregunta deja abierta cada autor: Zuboff (por qué existe la medición) → Bridle (por qué no se puede revisar) → Stiegler (por qué nadie exige revisarla) → Cheney-Lippold (fabrica la categoría) → Koenecke y Buolamwini (el error se reparte desigual) → Haraway (por qué el veredicto pasa por verdad) → Flusser (el aparato sustituye a lo percibido). | ✔ nuevo | eje | media |
| Ámbito 1 y §3.1 | **El error se reparte desigual.** Gender Shades: 34,7 % vs 0,8 %. Koenecke: 0,35 vs 0,19. Las mismas cifras aparecen tres veces en la memoria (§1, §2, §3). | ✔ nuevo, una sola vez, en §3.1 | dato (dos pares) | media |
| Ámbito 2 · AJL | **Nombrar al responsable produce corrección.** Auditadas (IBM, Microsoft, Face++): el error en mujeres de piel oscura bajó entre 17,7 y 30,4 puntos. No auditadas: Amazon ≈31 %, Kairos ≈22 %. (Raji y Buolamwini, 2019) | ✔ nuevo | antes (o barras) | media |
| Ámbito 2 | Hilo Dunne y Raby → Greenfield → Forensic Architecture → Lozano-Hemmer → AJL, con Pipkin como contrapunto. | ✕ por ahora | — | — |
| Ámbito 3 | Ihde (amplificación y reducción), Fried, Ratto, Bilal. | ⚠ bloqueado | — | — |
| `nodos` (solo en el estudio) | «Extracción invisible · sesgo · encarnación». Repite a `ambitos`. | ✕ eliminar | — | — |

**Ámbito 2:** el texto lo cuenta bien. Si se dibuja el Ámbito 1, conviene dibujar los tres
ámbitos con el mismo eje, para que el capítulo quede parejo. Es una decisión tuya.

**Ámbito 3 está bloqueado** porque describe el proyecto abandonado: el «actuador», «la voz del
visitante», «la instalación» y el «análisis de voz en tiempo real». Un diagrama dibujaría un
aparato que rastro ya no tiene. Primero hay que reescribirlo para la app y el expediente (ver
§5.1, que ya hace ese cambio). Pasa lo mismo, en menor grado, en la intro de §2, que habla
del «visitante», y en el tercer hallazgo de §9, que habla de «estímulos multisensoriales».

## §2b El expediente en América Latina

| Dónde | Qué se visualiza | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| §2b.3 | El texto lo pide literal: **«Leídos en serie, estos casos trazan una línea continua»**. 1891 Vucetich, La Plata · 1894 adopción oficial · Plan Cóndor · 22 dic 1992 Archivos del Terror, Lambaré · 2009 UNESCO · 2015 *Level of Confidence* · 2021 *Huellas de desaparición* · 2026 rastro. Bertillon y Ginzburg van sin año, porque el texto no lo da y no se inventa. | ✔ nuevo | linea | alta |
| §2b.2 y §2b.5 | **La inversión.** El expediente del Estado: sobre la persona, retenido, sin acceso. El expediente de rastro: sobre la persona, entregado en la mano, desbloqueado con su cuerpo. | ✔ nuevo | antes | media |
| §2b.4 | Entrevista a Ruiz: es una cita. | ✕ texto | — | — |

## §3 Fundamentación y problemática

| Dónde | Qué se visualiza | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| Aristas · `fig:arbol` | **Árbol de problemas, tal como está en el texto ahora.** Causas: estructurales (Zuboff, Greenfield, Bridle), experienciales (Stiegler, Bilal y Lydersen) y contextuales (Ley 21.719 y Nueva York, Groves et al.). Problema central (Ihde, Rogers e Ishii). Efectos: resignación informada, entrega naturalizada, vulnerabilidad ante el sesgo. Lleva ✱ en el **Nivel 2**, el punto de intervención. El diagrama actual tiene otras causas y otro problema central: quedó desfasado del texto. | ✔ rehacer | ★ árbol invertido (causas → problema → efectos) | alta |
| Encuesta · `fig:encuesta` | 67 % / 61 % / 47 % y **77 % = 39 + 22 + 16**. El diagrama actual pierde el desglose, que es justo el hallazgo («no sé por dónde empezar»). Además repite la tabla que está debajo. | ✔ rehacer | barras (el 77 apilado) | alta |
| §3.1 | **El consentimiento existe en papel:** política de 6.500 palabras, 27 minutos de lectura, frente a 48 segundos dedicados, ≈5 % leído (NordVPN, 2023; Linklaters, 2024). | ✔ nuevo | dato | media |
| §3.2 · Por qué ahora | **La ventana de la Ley 21.719.** Dic 2024 publicada · oct 2025 Anthropic retiene datos hasta 5 años · 6–7 may 2026 laboratorio en Santiago · 4–15 nov 2026 semana de rastro · dic 2026 la Agencia empieza a operar. Aparece **cuatro veces** en la memoria (§1, §2b, §3, §6). | ✔ nuevo | linea | alta |
| §3.1 | Cifras globales (82 %, 62 %, 3 %) y de Chile (22,2 %, 18,6 %, ciberataques). Son datos sueltos sin relación entre ellos. | ✕ texto | — | — |
| §3.1 | Nueva York: 19 auditorías. | ✕ texto | — | — |
| §3.2 · Por qué capturar en el origen | Remite a la prueba de canal. Se dibuja en §7.3, no aquí. | ✕ | — | — |

**Encuesta:** hay que quedarse con el diagrama o con la tabla, no con los dos. Recomiendo el
diagrama.

## §4 Descripción del proyecto

| Dónde | Qué se visualiza | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| §4.3 · Tabla 1 | **La doble lectura**, que es la estructura de la obra. Lo que ve el participante vs. lo que ocurre de verdad, en cinco fases: onboarding («crea tu avatar» / entrega la llave), semana (juego de fotos / su recorrido), evento afuera (fiesta / trampa), cabina (desbloqueo / revelación y expediente), después (la app sigue ahí / se mide si la desinstala). | ✔ nuevo, reemplaza la Tabla 1 | antes (5 pares) | alta |
| §4.3 · `fig:anatomia` | Partes del expediente: rostro registrado, capturas con fecha y hora, mapa por comuna. | ✔ mantener, pero como foto anotada | ★ foto con llamadas | media |
| §4.5 | **Gradiente de desinstalación**: desinstaló / silenció o dejó de usarla / sigue activa. | ✔ nuevo, se junta con el resultado de §10 | escala | media |
| §4.0 | Tres direcciones del seminario más la cuarta opción. Lo cuenta mejor `arquitecturas`, en §7.0. | ✕ | — | — |
| §4.4 | Condiciones de la APA y medidas de arquitectura. Es una lista sin relaciones. | ✕ texto | — | — |
| §4.4 | Dos planos del consentimiento (el de la obra, escrito para no leerse; el de la investigación, que sí se entiende). | ✕ por ahora | — | baja |
| §4.2, §4.6 | El camuflaje y la postura son argumento. | ✕ texto | — | — |

**Anatomía:** hay una foto real justo después (`fig:foto-expedientes`). Un esquema al lado de
la foto repite el mismo contenido. Mejor anotar la foto.

**Dos planos del consentimiento:** cabría en una tablaT, pero el texto lo resuelve en un
párrafo.

## §5 Objetivos

| Dónde | Qué se visualiza | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| §5.1 | **Del instante a la revelación.** La hipótesis del seminario ponía el estímulo en el momento de la extracción. rastro extrae una semana sin que se sienta nada y el cuerpo entra en la revelación, por dos vías: la biometría como llave y el papel (Ginzburg: «alguien pasó por ahí»). | ✔ nuevo | recorrido (punto onboarding · valle: la semana sin estímulo · ✱ hito revelación) | media |
| §5.2 a §5.5 | Hipótesis, objetivos y punto de vista son enunciados. | ✕ texto | — | — |

## §6 Área de intervención

| Dónde | Qué se visualiza | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| §6.1 | Mapa de comunas con las capturas. | ✕ privacidad | — | — |
| §6.4 | Inscritas → asistieron. Se dibuja una sola vez, en §10.5. | ✕ | — | — |

**Mapa de comunas:** con cinco personas que se conocen entre sí, un mapa por comuna puede
identificarlas. Eso contradice la promesa de §4.4.

## §7 Proceso de diseño

| Dónde | Qué se visualiza | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| §7.0 · `fig:arquitecturas` | **Tres arquitecturas convergen** en «capturar el dato en el origen». Entregable 1 (voz y rostro, abandonada) · semestre 2 (instalación con ESP32 y Raspberry, atrapada en el problema del canal) · versión vigente (la app como caballo de Troya). | ✔ rehacer | convergencia | media |
| §7.3 · `canal` (solo en el estudio) | **Qué canal conserva el GPS de una foto: casi ninguno.** Es el fracaso que fundamenta el proyecto. | ✔ nuevo | matriz (canal × conserva GPS) | alta |
| §7.3 · `pipeline-metadatos` | Captura GPS → point-in-polygon → comuna → ✱ descarte de la coordenada. | ⚠ bloqueado | flujo | — |
| §7.4 · `fig:app-bereal` | **Qué toma rastro de BeReal y qué agrega.** Aviso diario a hora desconocida ✔ · doble cámara ✔ · bloqueo hasta publicar ✔ · ventana de 2 min ✕ (no se implementó) · capa de registro oculta ✱ (solo rastro). | ✔ nuevo | matriz | media |
| §7.4 · De la maqueta a la versión de campo | **Seis etapas, del 21 oct al 11 nov:** maqueta, prototipo, circuito completo, camuflaje, Recuerdos, versión de campo. | ✔ nuevo | etapas (la plantilla isométrica de Milla calza exacto) | media |
| §7.4 · `fig:app-arquitectura` | **Dos zonas visibles y una oculta:** alta (una vez) · uso diario (Feed, Amigos, Perfil) · trastienda del modo desarrollador (pulsación larga). «Una interfaz pública y una capa de registro a la que solo accede quien opera.» | ✔ nuevo | anillos | media |
| §7.4 · `fig:app-onboarding` / `fig:app-captura` | Flujos de alta y de captura. | ✕ pantallas reales anotadas | — | — |
| §7.4 · `fig:app-recuerdos` | Lee el carrete en el teléfono → agrupa en lugares de 80 m (casa, trabajo, tercer lugar) → sube el resumen y 10 fotos → la investigadora cura 5. | ✔ nuevo | cadena | media |
| §7.4 · `fig:app-sistema` | **App (Flutter) → Supabase → panel**, con la línea punteada de control. Ya existe en la presentación: se reutiliza. | ✔ nuevo | flujo | alta |
| §7.4 · `fig:app-distribucion` | Instagram → formulario → planilla → correo → TestFlight / Play, con los bloqueos (Apple el 8 nov, Play hasta el 13). | ✔ opcional | flujo | baja |
| §7.4 · `fig:app-esquemas`, `fig:app-pantallas`, `fig:app-icono`, `fig:identidad` | Son imágenes y láminas visuales, no relaciones. | ✕ imagen | — | — |
| §7.5 · `timeline-implementacion` (solo en el estudio) | Bugs del 20 oct al 3 nov. Se superpone con las etapas de §7.4 y el texto lo cuenta mejor. | ✕ eliminar | — | — |
| §7.7 · `evento-vivo` | **La máquina propone, la persona decide.** iPad reconoce (128 dimensiones, local) → ✱ la investigadora confirma → la identidad se proyecta → expediente impreso. Se suman los tres aparatos que coordina el panel (iPad, monitor vertical, impresora). | ✔ rehacer | flujo | alta |
| §7.7 · panel | **Diez pestañas «de lo crudo a lo inferido»**: resumen, mapa, capturas, rostros, identificación, rutina, seguimiento, expediente, galería, proyección. | ✔ nuevo | escala | media |
| §7.3, §7.7 | Sesgo de la impresión (gamma), versión sin conexión, expediente falso. | ✕ texto o foto | — | — |

**Canal:** hoy el texto solo dice «prácticamente ninguno». Los canales y el resultado están en
la bitácora del 10 oct y hay que subirlos al texto antes de dibujar.

**Pipeline bloqueado:** §7.3 dice que «la coordenada se descarta una vez asignada la comuna»,
pero en otras partes de la memoria la coordenada exacta se guarda y se usa:

- §7.4: la app guarda «latitud, longitud, precisión».
- Recuerdos agrupa en lugares de 80 m.
- El panel muestra cada captura con su ubicación precisa en el mapa (la presentación también lo dice).

El diagrama afirmaría una medida de privacidad que el sistema no cumple. Primero hay que
decidir cuál versión es la verdadera y corregir el texto. Pasa lo mismo con §4.4 y §4.6 («por
comuna y no por dirección»).

## §8 Gestión estratégica

| Dónde | Qué se visualiza | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| §8.2 · `fig:hitos` | El diagrama actual (4 puntos sin contenido) dice menos que la tabla. | ✕ eliminar, queda la tabla | — | — |
| §8.3 | Riesgos: la tabla funciona. | ✕ tabla | — | — |
| `foda` / `canvas` (solo en el estudio) | — | ⚠ bloqueado | bloques | — |
| §8.5 | **Tres caminos** desde «el cuerpo reaccionó y la conducta no»: sin confianza de por medio · la mecánica completa · el sistema como herramienta. | ✔ opcional | trayectorias | baja |
| §8.1, §8.4 | Alianzas e impacto son listas. | ✕ texto | — | — |

**FODA y Canvas bloqueados:** no están en el texto. El FODA del estudio está desactualizado
(«n=5», «gestión en esqueleto»). Si la escuela los pide, primero se escriben y después se
dibujan.

## §9 Referentes

| Dónde | Qué se visualiza | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| `fig:red` | **Siete referentes frente a las cuatro preguntas de la revisión**: materializa en el cuerpo · invierte la herramienta · revela infraestructura · el sesgo medido se corrige. Va una fila ✱ para rastro, que muestra la brecha que ninguno ocupa entero (§9, tercer hallazgo). | ✔ rehacer | matriz | alta |
| Conclusiones | Los cuatro hallazgos son argumento y la matriz ya los sostiene. | ✕ texto | — | — |

**Matriz de referentes:** los valores de cada celda (sí / no / en parte) los tienes que validar
tú, porque el texto no los dice todos explícitamente.

## §10 Metodología

| Dónde | Qué se visualiza | Veredicto | Plantilla | Prior. |
|---|---|---|---|---|
| §10.1 · Tabla 2 | **FEDS en dos ejes**: formativo/sumativo × artificial/naturalista, con los tres episodios ubicados (piloto, run real, exposición final) y la flecha «de lo controlado a lo real». Es una posición en dos ejes: una tabla no la muestra. | ✔ nuevo, reemplaza la Tabla 2 | ★ plano de dos ejes | media |
| §10.3 · `fig:timeline` | **Fases con su instrumento:** pre (encuesta R1–R4) → semana (registro técnico) → evento (observación, mapa de sorpresa, MAIA y EVA, pregunta abierta, entrevista) → seguimiento ~7 días (desinstalación). El actual solo tiene rótulos. | ✔ rehacer | recorrido o linea | alta |
| §10.4 y §10.6 | **De resultado a decisión.** Si ocurre X → se decide Y, con **el camino que se activó marcado**: cuerpo sobre el umbral en la mayoría → se mantiene el cierre simbólico; menos de tres cambian conducta → ✱ se itera la llamada a la acción. | ✔ nuevo | flujo | alta |
| §10.7 · `fig:cuerpo` | **Dónde lo sintieron**: zonas × emociones y EVA por participante. Es propio de rastro. | ✔ mantener (revisar contra la tabla de zonas) | ★ silueta | alta |
| §10.7 · `fig:sorpresa` | **¿Sabías que la app…?** Ubicación, rostro y galería × P1–P5. | ✔ rehacer | matriz (es la plantilla de Milla tal cual) | alta |
| §10.7 · Mon | **La exposición es una elección.** Mismos avisos y mismo engaño: ella no dio ubicación ni galería, y sus 7 capturas llegaron sin GPS ni foto frontal. | ✔ opcional | matriz (permiso × Mon / resto) | media |
| §10.7 | **El cuerpo giró y la conducta no:** 3 sobre el umbral → 1 declaró que desinstalaría → 0 reabrieron la app en la semana extra. | ⚠ bloqueado | escala descendente | alta |
| §10.5 | **Embudo de la muestra**: inscritas → completaron la semana → asistieron. | ⚠ bloqueado | barras | media |
| `eva`, `emociones` (solo en el índice) | Ya están dentro de `cuerpo`. | ✕ eliminar | — | — |
| §10.3 | Los cuatro enfoques de Fetters: la tabla funciona. | ✕ tabla | — | — |
| §10.4 | **Joint display.** El texto lo describe, pero los resultados no lo muestran. | ✕ es una tabla, pero falta | tabla nueva | alta |
| §10.7 | La confianza («no» unánime) y «lo reclamaron como propio». | ✕ cita o foto | — | — |

**Mon:** el texto ya la nombra, pero la entrevista está pendiente. Confirma que estás cómoda
mostrándola en un diagrama.

**«El cuerpo giró y la conducta no» está bloqueado** porque el dato del abandono (nadie reabrió
la app) todavía no está en §10.7. Es el hallazgo central: hay que actualizar el texto primero.

**El embudo está bloqueado** por una inconsistencia: §10.7 dice que «cinco completaron la
semana y asistieron», pero Mon completó la semana y no asistió. Entonces completaron al menos
seis. Hay que corregir la cifra antes de dibujar.

**Joint display:** debería existir en §10.7, con una fila por participante. Es una tabla, no
un diagrama, y hoy falta.

---

## Resumen

| | Cantidad |
|---|---|
| ✔ Diagramas | **34**: 15 alta, 16 media, 3 opcionales |
| ⚠ Bloqueados por el texto | **5**: Ámbito 3, pipeline, FODA/Canvas, conducta, embudo |
| ✕ Del estudio actual que se eliminan | **5**: `nodos`, `hitos`, `timeline-implementacion`, `eva`, `emociones` |

### Plantillas ★ que habría que hacer

1. **Árbol invertido** (causas → problema → efectos).
2. **Silueta** del cuerpo.
3. **Plano de dos ejes** (FEDS).
4. **Foto con llamadas** (anatomía del expediente).

### Lo que el mapeo encontró en el texto, antes de cualquier dibujo

1. **§2 Ámbito 3** (y algo de §2 y §9) sigue describiendo la instalación con actuador y voz.
2. **La ubicación:** §7.3 dice que se descarta la coordenada; §7.4, Recuerdos y el panel la guardan.
3. **§10.7:** «cinco completaron la semana» no calza con Mon.
4. **§10.7** no tiene el dato del abandono, que es el hallazgo central.
5. **§10.4** promete un *joint display* que los resultados no muestran.
6. **La prueba de canal** (§7.3) no trae sus datos en el texto.
7. **FODA y Canvas** existen en el estudio, pero no en la memoria.
