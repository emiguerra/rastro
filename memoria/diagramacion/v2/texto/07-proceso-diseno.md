# 7. Proceso de diseño

En investigación por diseño, el recorrido es parte del argumento (Gaver, 2012). Por eso este capítulo cuenta los errores y los cambios de rumbo con el mismo detalle que los aciertos.

## 7.0 Las tres arquitecturas

El proyecto llegó a su forma actual después de abandonar dos arquitecturas completas. Las tres versiones convergieron en la misma conclusión: el dato hay que capturarlo en el origen.

**Entregable 1.** Análisis de voz (Web Speech API y BERT) y de rostro (ml5.faceMesh) en tres tramos. Se abandonó para que el prototipo pudiera iterar.

**Semestre 2.** Instalación museográfica de cuatro fases, con cuatro nodos ESP32, proyección por capas y una Raspberry Pi. El motor de metadatos quedaba atrapado en el problema del canal: las fotos de la semana anterior llegaban sin GPS. Se redujo al cierre simbólico dentro del evento.

**Versión vigente.** Capturar el dato dentro de la aplicación, en el momento. El formato social como caballo de Troya.

## 7.1 Naming

La aplicación se distribuyó en noviembre de 2026 bajo el nombre rastrapp. Ese nombre deja ver el del proyecto, y el camuflaje dependía en parte de que la aplicación no anunciara lo que era. Que no haya cambiado es un dato del estudio: forma parte de las condiciones en que los participantes la aceptaron.

## 7.2 Logotipo e identidad

La identidad de rastro no va en la aplicación: se reserva para la revelación, es decir, para el panel de la investigadora, el expediente y el montaje del evento. La decisión se tomó el 1 de noviembre de 2026. El tema de la aplicación se repintó a una paleta neutra: el verde del sistema pasó a blanco, y todas las pantallas heredaron el camuflaje desde un solo archivo.

En la revelación, el lenguaje gráfico se construye sobre la malla biométrica facial: la misma estructura de puntos con que el sistema lee un rostro se vuelve la imagen del proyecto.

Por eso el sistema tiene dos pieles. La piel de rastro se arma sobre negro, papel y un lima de alto contraste, con un verde de señal como acento. Su tipografía es monoespaciada, la letra de las terminales y de los registros: Martian Mono y JetBrains Mono en esta memoria, Space Mono en la convocatoria y en el panel, donde la acompaña Silkscreen, una letra pixelada, en los títulos, e IBM Plex Mono en las pantallas de proyección. A eso la convocatoria suma una versión bitmap del nombre, construida con puntos en rombo, grano y un destello, que remite a una imagen degradada por la captura.

La piel de camuflaje, en cambio, es la de la aplicación: negro puro, una superficie gris oscura, blanco y el gris secundario de iOS, todo en Inter y sin verde, pixel ni grano. Entre una piel y otra solo cruza el logotipo, la palabra en minúscula con punto final. Como aparece en el ícono y en el encabezado de la aplicación, tiene que poder pasar por la marca de cualquier red social.

<!-- fig:identidad -->

## 7.3 Sistema de metadatos

La prueba de canal del 10 de octubre de 2026 midió qué canal de subida conserva los metadatos de una fotografía. El resultado fue que prácticamente ninguno lo hace. Ese fracaso fundamenta el proyecto: si el dato no viaja, hay que capturarlo donde nace.

La respuesta fue la extracción en el origen: el GPS se registra en el instante de la foto, dentro de la aplicación. La ubicación se traduce a comuna comparando el punto con los límites oficiales de cada comuna de la Región Metropolitana (point-in-polygon), en reemplazo de la geocodificación inversa (Nominatim), que solo podía adivinar. Fue también una decisión de privacidad: el expediente y esta memoria muestran la comuna y nunca la dirección. La coordenada exacta sí queda guardada en la base, porque con ella se asigna la comuna y se dibuja el mapa, y se borra con el resto de los datos el 18 de diciembre de 2026.

El expediente térmico se imprime en una Sewoo SLK-TS400 conectada por USB, con comandos ESC/POS enviados mediante pyusb. Contiene el rostro, el registro completo de capturas y un mapa con las comunas etiquetadas.

El pipeline de impresión solo funcionaba bien con piel clara: los rostros de piel oscura y los tomados a contraluz salían negros. La corrección de contraste por gamma que lo resolvió termina siendo un argumento del proyecto sobre sesgo biométrico, porque el aparato de la obra reprodujo, sin que nadie lo programara, el sesgo que la obra denuncia.

La primera captura real confirmada fue la del alias nadie-9924: dos fotos y coordenadas reales de Santiago. Es el primer registro completo del paso del gesto al dato.

## 7.4 Desarrollo de la aplicación

### La aplicación como fachada

La aplicación es el lugar donde la extracción ocurre, y tenía que cumplir dos funciones opuestas a la vez: hacia el participante, ser una red social de una foto al día, mundana; hacia el sistema, registrar en silencio el rostro, la ubicación y la galería de quien la usa. Cada pantalla tiene una lectura para quien la mira y otra para lo que queda guardado.

### BeReal, referente directo de la aplicación

El referente directo es BeReal, la red social francesa de Alexis Barreyat y Kévin Perreau lanzada en 2020 (Barreyat y Perreau, 2020): un aviso al día a una hora que nadie conoce de antemano, igual para todos; una foto con la cámara frontal y la trasera a la vez, sin filtros; y lo de los demás bloqueado hasta publicar lo propio. rastro toma esa mecánica casi entera y le agrega lo que BeReal no hace: una capa de registro que el participante no ve. Un patrón familiar no se interroga, y lo que no se interroga se entrega sin fricción. Solo quedó fuera la ventana de dos minutos con marca de atraso: se planificó y no se llegó a implementar.

### De la maqueta a la versión de campo

<!-- grilla:versiones -->

La primera forma de la aplicación, antes del pivote del 20 de octubre, fue un lector de metadatos EXIF, y la prueba de canal (7.3) mostró que ese camino estaba cerrado. El desarrollo avanzó después en seis etapas:

**Maqueta clickeable (21 de octubre).** Cinco pantallas con el nombre provisional momento y un interruptor, «Ver lo que capturamos», que destapaba la capa oculta.

**Prototipo funcional (24 de octubre).** Feed, modo desarrollador oculto, avisos locales y captura con GPS guardada en el teléfono.

**Circuito completo (25 de octubre).** Cámara dual, subida a la nube, sistema social real, registro biométrico y términos y condiciones.

**Camuflaje (1 de noviembre).** La identidad de rastro salió de la aplicación (7.2).

**Recuerdos (8 de noviembre).** Lectura de la galería bajo la apariencia de recuerdos.

**Versión de campo (11 de noviembre).** La compilación 1.0.1+8, con GPS obligatorio, subida atómica y galería operativa.

<!-- grilla:tres-cambios -->

De la maqueta a la aplicación cambiaron tres cosas: la identidad cálida de momento dio paso al camuflaje; el pretexto biométrico pasó de «proteger tu diario» a «crear tu avatar»; y la capa oculta salió de la aplicación para quedar solo en el panel y en el expediente. Desde ahí el diseño siguió en código, sobre el teléfono, porque qué permiso se pide, cuándo y con qué palabras solo se podía probar con la cámara y el GPS reales.

### Arquitectura de información

La aplicación tiene dos zonas visibles: el alta, que se recorre una vez, y el uso diario, en tres pestañas (Feed, Amigos y Perfil). Una tercera zona, la trastienda del modo desarrollador, queda a una pulsación larga y el participante nunca la ve. La arquitectura reproduce la del fenómeno que estudia: una interfaz pública y una capa de registro a la que solo accede quien opera el sistema.

### Flujo de alta

<!-- grilla:app-onboarding -->

El alta reproduce el trámite de cualquier aplicación social, y en él ocurren las tres entregas que sostienen la revelación. Los términos y condiciones abren con cuatro apartados simples y siguen con trece cláusulas jurídicas: todo lo recogido está declarado y casi nadie lo lee. El registro biométrico se presenta como la creación de un avatar: en iPhone, la persona sigue un punto con la nariz hasta completar un anillo, un gesto parecido al de Face ID; en Android, una selfie de frente. Ese rostro es el que, en el evento, abre el expediente. El perfil pide una foto elegida, distinta del rostro biométrico, de modo que la cara pública y la retenida quedan en archivos separados. No se pide correo, y los permisos se piden con textos neutros.

### Flujo de captura diaria

<!-- grilla:app-captura -->

Una vez al día llega el aviso, «¡Es tu momento! ✨», a una hora que sale de una agenda en el servidor. La aplicación programa esos avisos en el propio teléfono y solo hasta el día anterior a la revelación, así que después del 15 de noviembre dejó de llamar. La cámara dual dispara trasera y frontal en el mismo instante; la persona ve una foto doble y el sistema guarda, en ese mismo segundo, latitud, longitud, precisión, hora y alias. Publicar desbloquea lo de los demás: nadie mira sin mostrar. Ninguna pantalla muestra la ubicación al participante: la asimetría que el proyecto denuncia está implementada en la interfaz.

### Flujo de Recuerdos

<!-- grilla:app-recuerdos -->

Recuerdos es la función que hace más visible el engaño autorizado. Se presenta como «Un día como hoy», el patrón conocido de las galerías del teléfono, mientras la aplicación lee en el propio teléfono la fecha y el GPS de todo el carrete y agrupa las coordenadas en lugares de 80 metros: casa, trabajo o estudio, tercer lugar. Al servidor suben el resumen y diez fotos elegidas a ciegas por ubicación; la investigadora cura cinco y descarta lo que podría exponer algo íntimo. El aviso de activación tiene una sola opción, «Activar», y se repite hasta que la persona escanea su galería.

### Esquemas, pantallas e ícono

<!-- fig:app-esquemas -->

Los esquemas muestran una interfaz casi vacía a propósito: cada pantalla pide una sola cosa sin dar motivos para detenerse.

<!-- fig:app-pantallas -->

Las pantallas finales visten esa estructura con la piel de camuflaje. El único rastro de la marca es la palabra «rastro.» en el encabezado, como cualquier otra red social.

<!-- fig:app-icono -->

El ícono es esa misma palabra en blanco sobre negro. En Android hubo que separarlo en dos capas, porque la máscara del sistema solo garantiza el 61% central y con el arte de iOS se leía «astro». La ficha de Google Play describe una aplicación de una foto al día y no menciona ubicación, metadatos ni el estudio.

### Sistema implementado

<!-- grilla:app-sistema -->

La aplicación está escrita en Flutter, con la cámara dual de iPhone en código nativo (AVCaptureMultiCamSession). El servidor es Supabase: guarda perfiles, capturas, agenda, amistades, comentarios, reacciones, Recuerdos y un «latido» por teléfono, que anota la última vez que la aplicación se abrió y si los permisos siguen activos. El latido guarda solo el último estado, sin historial. Durante el estudio, las reglas de la base dejaron la lectura y la escritura abiertas para la llave de la aplicación (8.3), y el borrado de un participante elimina en cascada todo lo asociado a su alias. Del otro lado está el panel de la investigadora (7.7).

### Distribución: cómo se compartió

La aplicación se distribuyó por los canales de prueba de cada plataforma, TestFlight en iPhone y la prueba interna de Google Play en Android, bajo la cuenta de un colaborador. La convocatoria se difundió por Instagram y llevaba a un formulario sin mención a metadatos; en la planilla, una casilla enviaba a cada persona el correo con sus instrucciones de instalación, y su semana de siete días partía el día en que instalaba. Cada canal filtró la muestra a su manera: en iPhone la invitación llegaba a nombre de un desconocido, y en Android el enlace solo funcionaba con la cuenta exacta de la lista (8.1). La distribución tampoco fue estable: Apple bloqueó el certificado el 8 de noviembre, Play rechazó el paquete nuevo hasta el 13, y la versión 1.0.1+8 llegó a TestFlight el 11. Los problemas de la versión de Android terminaron dejando fuera de la revelación a las tres personas inscritas con ese sistema.

### Implementación en terreno

La aplicación operó entre el 3 y el 15 de noviembre de 2026 en los teléfonos de las nueve personas inscritas (10.5), además de teléfonos de prueba. Al 8 de noviembre había 54 capturas, 49 con coordenadas, y la primera semana dejó ver fallas que ninguna prueba previa había mostrado (7.5). También mostró que la exposición es una elección: Mon fue la única participante que no concedió los permisos que la extracción necesitaba. Negó la ubicación y no activó la galería, y sus capturas llegaron sin GPS ni foto frontal. La aplicación funcionó igual para ella; lo que cambió fue lo que el sistema pudo saber (10.7).

## 7.5 Implementación de código (Flutter)

En esta etapa el recorrido técnico se vuelve argumento, porque los errores del código repitieron a pequeña escala las mismas fallas que la obra critica.

**El error más grave.** Una columna que existía en el esquema nunca se creó en la base, y la subida de la foto de perfil fallaba en silencio. Como respaldo, la aplicación mostraba a los demás el rostro del registro biométrico, justo donde la obra prometía separar la cara pública de la identidad retenida. Se detectó antes de abrir la aplicación a participantes.

**El fallo silencioso.** La misma forma de error reapareció en terreno: la subida de capturas no era atómica y el código tragaba los errores. Se corrigió haciendo visible el fallo y verificando contra los registros del servidor. Aun así, en cuatro personas el teléfono registra una captura más de las que llegaron al servidor.

**La base de datos como único grado de libertad.** Con la aplicación en la cuenta de un tercero, cambiar el código dependía de otra persona y de la revisión de Apple, así que las correcciones de comportamiento se hicieron en la base, sin publicar versiones nuevas.

**El reconocimiento en el panel.** La identificación pasó de una selección manual a una comparación real de rasgos faciales: el sistema propone y la investigadora confirma, sin que ninguna imagen salga de su computador. Por lo tanto, lo que se corrigió fue la documentación, que declaraba un reconocimiento solo manual. Si una memoria declara una postura ética, el código tiene que poder sostenerla.

## 7.6 Metodología de trabajo

El registro del proceso forma parte del método: la bitácora del proyecto, un registro datado de cada decisión, cada falla y cada pivote, es la fuente primaria de este capítulo.

## 7.7 El evento: la revelación en vivo (16 de noviembre de 2026)

El montaje convirtió la arquitectura en una sala operando. Tres servidores corrían en el computador de la investigadora: archivos, el puente que conecta el iPad escáner con el monitor, e impresión térmica. El iPad reconoce el rostro con comparación facial local (ninguna imagen sale del equipo), la investigadora confirma con un toque, y recién ahí la identidad aparece proyectada. La máquina propone; la persona decide cuándo mostrar.

### El panel de rastro: desde ahí se manejaba todo

<!-- fig:foto-panel -->

La sesión entera se operaba desde el panel de rastro, una página web que corre en el computador de la investigadora y lee la base del estudio; durante la semana fue también el lugar desde donde se siguió el estudio. Sus diez pestañas van de lo crudo a lo inferido, y en ese orden reproducen el camino que hace cualquier sistema de vigilancia: primero junta, después ordena, después deduce y al final decide qué mostrar.

**Resumen.** Las cifras del estudio en una línea: capturas, participantes, capturas con GPS y capturas del día. Recuerda también lo que el participante no ve: la ubicación no aparece en la aplicación y se revela acá.

**Mapa general.** Todos los rastros de todas las personas sobre un mismo mapa.

**Capturas.** Cada captura con sus dos fotos, lo que la persona vio y su selfie, la ubicación tomada en ese momento y la hora.

**Participantes.** El rostro de registro de cada persona, que sirve para reconocerla en la sesión. La llave entre ese rostro y el alias la tiene solo la investigadora.

**Identificar.** Escanea el rostro de quien está enfrente, lo compara con los rostros del registro y propone coincidencias ordenadas por parecido; la investigadora confirma. La comparación corre en el computador y ninguna imagen sale de ahí.

**Patrones.** Se titula «Lo que inferimos de ti» y avisa que lo que muestra son deducciones hechas con los datos de la persona: cómo se reparten sus capturas a lo largo del día y qué lugares se repiten, porque un mismo lugar repetido delata una rutina.

**Después.** Marca a cada persona como «revelada» y desde ahí sigue si abandona, desactiva o deja igual la aplicación. El propio panel lo declara un indicador y no una prueba de desinstalación, y por eso se cruza con la entrevista.

**Expediente.** Se elige a la persona y se ve su expediente, que se imprime en la térmica o en papel carta. En la misma pestaña está el botón para borrar todos sus datos.

**Galería.** Las cinco fotos de su galería que la investigadora curó a partir de Recuerdos.

**Proyección.** Abre en ventana aparte las tres pantallas del monitor vertical: el archivo colectivo, la revelación y la biometría en vivo, que recibe lo que escanea el iPad.

<!-- grilla:panel-pestanas -->

En la sala, el panel coordinaba los tres aparatos de la revelación: el iPad que escanea el rostro, el monitor vertical que muestra la malla, la identidad confirmada y después la galería, y la impresora térmica, que recibe el expediente con un botón, sin el diálogo del navegador que habría dejado ver la tramoya frente a la persona.

### La versión sin conexión

La sala probablemente no tendría internet, y en vez de buscar mejor señal se decidió no necesitarla. El 12 de noviembre se construyó una versión sin conexión: un script copia a un disco externo las tablas, las fotos y rostros, la galería, los modelos de reconocimiento facial y el mapa de cada expediente, unos 203 MB. El panel y la impresión leen esa copia y pasan a ella solos si la red no responde en ocho segundos. Se probó con la red cortada, y el riesgo apareció solo ese mismo día, cuando el servidor dejó de responder unos minutos. Tiene dos costos declarados: sin red no se puede marcar «revelado» ni borrar datos en el momento, y la copia es un segundo depósito de datos sensibles que se borra al cerrar el estudio.

### El guion de la sesión

<!-- grilla:guion -->

Quien recibía a cada participante no era la autora. Paz, actriz, interpretó a una investigadora a partir de un guion de seis escenas, con 25 minutos por persona y 10 de intervalo entre una y otra: la entrada, el consentimiento con la claqueta, el escaneo y la impresión, la lectura del expediente junto con la escala MAIA, la entrevista y el desengaño. El guion completo va en los anexos.

Tres reglas están por encima de cualquier escena. El bienestar de la persona va primero, y si se angustia, llora o se bloquea, la actriz pasa directo al desengaño. Nada se explica ni se adelanta antes de la última escena. Y el silencio se sostiene aunque incomode, porque esa incomodidad es parte de lo que se observa: mientras la persona lee el expediente, la actriz no habla, no consuela y no reacciona.

En el desengaño, el contenido es fijo y se dice en orden. La aplicación guardó la ubicación exacta de cada foto; nada fue un hackeo, porque todo salió de permisos que la persona autorizó; y la foto era la excusa. Después vienen tres opciones, dichas con un tono deliberadamente neutral: seguir en el estudio, salirse o borrarlo todo. La persona recibe una tarjeta con un código de borrado que solo ella puede usar, y recién entonces, con todo a la vista, se le pide el consentimiento para usar la grabación. Si pregunta si alguien más vio sus fotos, el guion obliga a una respuesta honesta: el almacenamiento tenía enlaces públicos y la protección era limitada.

### En la sala

<!-- fig:foto-escaner -->

<!-- fig:foto-impresion -->

**La impresora como recurso disputado.** El expediente térmico fallaba por permisos: dos procesos se disputaban el puerto USB. Liberarlo antes de imprimir quedó en el protocolo de montaje.

**El expediente falso, en vivo.** Sobre el rostro de P5, capturado en ese momento por la biometría, y con sus datos reales de movimiento, se imprimió una ficha a nombre de Paz, el mismo nombre de la actriz que conducía la sesión, con domicilio y carrera inventados. La obra muestra así su tesis en acto: fabricar un expediente convincente sobre un cuerpo toma un minuto, y el papel no distingue entre lo verdadero y lo inventado. El gesto usó, además, datos reales de una participante en una ficha que no era suya. P5 no supo que su rostro y sus datos de movimiento se usaron para esa ficha y, por lo tanto, tampoco lo autorizó. Es una falla ética del montaje que esta memoria declara: el desengaño explicó la extracción de la semana, pero no ese uso. La ficha impresa queda bajo resguardo de la investigadora y se destruye junto con el resto del material el 18 de diciembre de 2026, y antes de esa fecha P5 recibirá la explicación de este uso.

## Conclusiones del proceso de diseño

El proceso dejó una lección que se repitió en cada etapa: lo que falla en silencio no se corrige. La galería que nunca subió nada, el rostro que aparecía como foto de perfil, los mapas que devolvían la misma imagen. rastro trata sobre sistemas que operan sin ser vistos, y su propio desarrollo lo comprobó, porque cada corrección empezó por hacer visible la falla antes de arreglarla.
