# 3. Fundamentación y problemática

Saber que te extraen datos no cambia lo que haces. Esa paradoja es el problema de este proyecto, y para sostenerla hace falta medirla: primero con cifras internacionales y chilenas, y después con una encuesta propia.

## 3.1 Problemática

Cada vez que alguien desbloquea su teléfono, acepta unas condiciones que no leyó o camina frente a una cámara conectada a internet, algo ocurre que esa persona no percibe: sus datos son capturados, procesados y comercializados en fracciones de segundo. No hay sonido, no hay vibración, no hay señal. El sistema está diseñado para que no haya ninguna.

<!-- grilla:politica-lectura -->

En Estados Unidos, donde la percepción de privacidad se mide hace años, el 81% de los adultos declara preocupación por cómo las empresas usan los datos que recopilan sobre ellos, y el 67% dice entender poco o nada de lo que esas empresas hacen con su información (Pew Research Center, 2023). En otras palabras, la preocupación existe, pero no viene acompañada de comprensión. Las empresas saben y los usuarios no, y esa asimetría sostiene el modelo de negocio. Parte de esa distancia está diseñada: la política de privacidad promedio tiene cerca de 6.500 palabras, más de 27 minutos de lectura, y los usuarios dedican en promedio 48 segundos a revisarla, lo que alcanza para leer cerca del 5% del documento (NordVPN, 2023; Linklaters, 2024). El consentimiento existe en papel. La comprensión, no.

En Chile, el fenómeno tiene escala propia. Durante 2024 el país registró más de 6.400 millones de intentos de ciberataques y concentró el 7% de los ataques de Latinoamérica (Entel Digital, 2025). La ley que debía ordenar este escenario, la Ley N° 21.719, crea por primera vez una Agencia de Protección de Datos Personales con facultad para fiscalizar y multar. Iba a entrar en vigencia en diciembre de 2026, pero a días de esa fecha fue postergada hasta octubre de 2027 (Ley N° 21.855, 2026).

<!-- grilla:cifras-chile -->

Mientras la ley espera, la extracción opera. Según la primera Encuesta de Servicios Digitales de la Alianza Chilena de Ciberseguridad, solo el 22,2% de los chilenos afirma entender cómo se usan sus datos en plataformas digitales, y apenas el 18,6% siente tener algún control sobre su información (Alianza Chilena de Ciberseguridad y Cybertrust, 2026). Por lo tanto, el desconocimiento que muestran las cifras globales se repite en Chile, y sin una autoridad que responda por él.

Al desconocimiento se suma una segunda falla, esta vez medible. El Instituto Nacional de Estándares y Tecnología de Estados Unidos (NIST) analizó cientos de algoritmos comerciales de reconocimiento facial y encontró tasas de falso positivo bastante más altas para personas asiáticas, afroamericanas e indígenas americanas que para personas blancas (Grother et al., 2019). Buolamwini y Gebru (2018) encontraron el mismo patrón en la clasificación de género, con el error más alto en mujeres de piel oscura (ver Caso 4). En reconocimiento de voz, Koenecke et al. (2020) mostraron que los sistemas se equivocaban casi el doble con hablantes afroamericanos que con hablantes blancos, una diferencia que los autores atribuyen al modelo acústico, la parte del sistema que procesa el sonido de la voz.

Estas fallas fueron medidas, publicadas y cubiertas por la prensa, y aun así agencias como la de inmigración de Estados Unidos (ICE) siguen usando estos sistemas para decidir a quién detener (ver Caso 2). En Chile, en cambio, no se encontró investigación de alcance nacional sobre sesgo algorítmico. A partir de esto se visualiza que el segundo eje del problema, el error, recibe en el país mucha menos atención que el primero, el desconocimiento.

### Aristas del problema

<!-- grilla:arbol -->

**Invisibilidad estructural de la extracción.** La preocupación convive con un desconocimiento que no es casual. El 63% de los consumidores cree que las empresas no son transparentes sobre el uso de su información (Termly, 2025), y más de la mitad de las aplicaciones gratuitas de iOS declara recopilar datos de privacidad, frente a cerca del 13% de las de pago (42matters, s. f.). Por lo tanto, la invisibilidad forma parte de la arquitectura del sistema (Bridle, 2018).

**Resignación informada como respuesta dominante.** La gente sabe, pero saber no alcanza para actuar. La encuesta aplicada en esta investigación (N=49) lo confirma, como se detalla más abajo.

**Impunidad del error medido.** Los sistemas de reconocimiento facial y de voz fallan de forma medible, pública y verificada, y eso tampoco garantiza que se corrijan. El problema se repite incluso donde existe una ley. Nueva York exige auditorías independientes de sesgo para las herramientas automatizadas que las empresas usan para contratar, pero la norma no obliga a ninguna empresa a corregir ni a dejar de usar un sistema que la propia auditoría revele sesgado: solo exige publicar el resultado. Además, en los primeros meses de la ley los investigadores encontraron apenas diecinueve auditorías publicadas (Groves et al., 2024). En otras palabras, saberlo, medirlo, probarlo y hasta legislarlo tampoco basta.

**Ausencia de mediadores sensoriales.** Las tres aristas anteriores comparten una raíz. Cuando el sistema opera en secreto, no hay ningún estímulo que convierta el conocimiento en acción. A partir de Ihde (1990), que piensa la tecnología desde la forma en que el cuerpo la percibe, se entiende por qué leer una política de privacidad no basta: la lectura no le entrega al cuerpo nada que registrar. Y cuando el error se mide, se publica y se demuestra, aparece un segundo umbral: ni siquiera la evidencia pública garantiza corrección si nadie sostiene la presión sobre quien la produce. Por lo tanto, sin una experiencia que el cuerpo registre como propia, ni el desconocimiento ni el conocimiento verificado se traducen en capacidad de actuar.

### La encuesta propia (N=49)

<!-- grilla:encuesta -->

La encuesta de percepción y comportamiento digital aplicada en esta investigación es la evidencia primaria de la problemática. Es chilena, es propia y es del año, a diferencia de buena parte de las cifras internacionales disponibles.

| **Dato** | **Cifra** |
|---|---|
| Declara consciencia alta o máxima sobre la recopilación de sus datos (4–5/5) | 67% |
| Acepta términos y condiciones sin leerlos | 61% |
| Nombra la resignación, antes que la indiferencia o la confusión, como su emoción principal | 47% |
| Converge en tres variantes de la misma parálisis | 77% |
| · no sé por dónde empezar | 39% |
| · es muy complicado técnicamente | 22% |
| · creo que igual me van a rastrear | 16% |

Dos de cada tres declaran consciencia alta y aun así la mayoría acepta los términos sin leerlos. El hallazgo más preciso es el 77%, porque muestra que lo que frena a las personas es la desorientación, más que la indiferencia: no hay ningún punto de entrada al problema que la persona pueda habitar, y ese es el lugar que este proyecto busca ocupar.

### La resignación en la literatura

La resignación informada tiene respaldo en la literatura sobre privacidad. Draper y Turow (2019) describen la *resignación digital* y muestran que esa pasividad no surge sola: se cultiva. Las corporaciones producen la sensación de inevitabilidad. Si la impotencia es un producto de diseño, entonces es también un problema de diseño. Turow et al. (2015) desmontan la «falacia del intercambio»: quien cede datos no calcula costos y beneficios, se resigna. Hargittai y Marwick (2016) identifican apatía donde se suponía desconocimiento; Hoffmann et al. (2016) describen el cinismo de la privacidad como mecanismo de afrontamiento; y Choi et al. (2018) muestran que la fatiga de la privacidad predice la conducta mejor que la preocupación, lo que explica directamente el 39% que no sabe por dónde empezar.

### Árbol de problemas

Ordenado como árbol, el problema tiene causas en tres niveles: el sistema, la experiencia de quien lo usa y el contexto chileno.

**Causas estructurales (Nivel 1).** Las infraestructuras de extracción están diseñadas para operar de forma imperceptible, porque la fricción sensorial reduciría el volumen de datos capturados (Zuboff, 2019; Greenfield, 2006). La opacidad algorítmica es una decisión de arquitectura que impide auditar qué se extrae, cómo se usa y con qué margen de error clasifica a quien mide (Bridle, 2018).

**Causas experienciales (Nivel 2).** Las tecnologías de captura de datos reconfiguran la atención del usuario y reducen su capacidad de detenerse a cuestionar lo que un sistema concluye sobre él (Stiegler, 2009). La comunicación sobre vigilancia y sesgo algorítmico, cuando existe, llega en textos y estadísticas, un canal que no compromete al cuerpo ni genera respuesta afectiva. Es la distancia que Bilal (2010) intenta cerrar en ...And Counting, al tatuarse en la espalda un punto por cada muerto de la guerra de Irak: en tinta roja los soldados estadounidenses, y en tinta ultravioleta, invisible a simple vista, los civiles iraquíes.

**Causas contextuales (Nivel 3).** En Chile la regulación llega tarde: la Ley N° 21.719 no rige hasta octubre de 2027 (Ley N° 21.855, 2026). Para el sesgo algorítmico no existe una regulación equivalente, salvo normas aisladas como la de Nueva York, que ni siquiera obliga a corregir lo que audita (Groves et al., 2024).

**Problema central.** La extracción de datos y el error algorítmico que esa extracción produce no generan ningún estímulo que el cuerpo del usuario pueda registrar como propio, y por eso ambos quedan fuera de lo que se puede confrontar, discutir o exigir corregir (Ihde, 1990; Jansen et al., 2015).

**Efectos.** Resignación informada: el usuario sabe pero no actúa. Entrega involuntaria y naturalizada de datos personales. Vulnerabilidad sostenida ante sesgos algorítmicos y discriminación automatizada, que persiste incluso después de ser medida, publicada y confirmada académicamente (Buolamwini y Gebru, 2018; Cheney-Lippold, 2017).

El punto de intervención de esta investigación está en las causas experienciales del Nivel 2. La opacidad del sistema y la falta de una obligación legal de corregir quedan fuera del alcance de un proyecto de diseño; lo que sí está a su alcance es la experiencia del usuario. Por lo tanto, rastro busca darle a una persona común una experiencia que ni la resignación ni la auditoría pública le ofrecen.

## 3.2 Fundamentación

### Justificación

El diseño tiene algo que decir aquí que otras disciplinas no pueden reemplazar. Informar ya no alcanza, incluso cuando la información existe, se publica y se prueba con rigor académico. Por eso el diseño entra a traducir: convierte la extracción invisible y el error ya medido en algo que el cuerpo registre como propio. El arte medial puede hacer la crítica, la ingeniería puede construir el sensor y la auditoría técnica puede probar el sesgo con rigor estadístico, pero ninguna de las tres está pensada para diseñar la experiencia de una persona no especializada en su vida cotidiana. Esa intersección entre el argumento político, el artefacto que funciona y la experiencia habitable es el territorio del diseño crítico.

Dunne y Raby (2013) muestran que el diseño puede hacer tangibles ideas que de otro modo quedan en lo abstracto, y Fried (2005) demuestra que esa tangibilidad solo genera capacidad de actuar cuando el artefacto funciona de verdad, más allá de representar. A partir de esto, el diseño puede hacer cuatro cosas a la vez: criticar, construir, probar y hacer sentir, con un usuario real como destinatario. En rastro eso es literal, porque la obra ocurre en el teléfono de cada participante, dentro de su propia vida.

### Por qué ahora

La Ley N° 21.719 se publicó en diciembre de 2024 y debía entrar en vigencia en diciembre de 2026. A días de esa fecha, la Ley N° 21.855 la postergó hasta octubre de 2027. Por lo tanto, la ventana en que la norma existe pero la Agencia de Protección de Datos Personales todavía no fiscaliza, lejos de cerrarse, se alargó casi un año. El caso Anthropic-Chile, descrito en los Antecedentes, ocurrió dentro de esa ventana, y también la semana de capturas de rastro: la obra extrajo geolocalización y biometría de participantes chilenos sin que existiera una autoridad de control que respondiera por ello. En otras palabras, el problema que esta memoria describe sigue abierto mientras se entrega.

### Por qué capturar en el origen

Durante el desarrollo, una prueba de canal (ver 7.3) mostró que prácticamente ningún canal de subida de fotografías conserva hoy los metadatos de ubicación. Ese fracaso reencuadró el proyecto, porque la fricción que hubo que sortear terminó siendo el fenómeno mismo. La industria tomó el control del metadato en nombre de la privacidad, y ahora es ella la que decide cuándo el dato viaja y cuándo no.

El hallazgo coincide con lo que señaló Ignacio Ramos, oficial investigador de la PDI, en una entrevista realizada para esta investigación: la metadata es el dato más invisible, y una obra sobre extracción debía trabajar con datos de comportamiento más que de contenido (I. Ramos, comunicación personal, junio de 2026). La prueba de canal lo confirmó por la vía del fracaso, y por eso la respuesta del proyecto fue capturar el dato en el origen, dentro de la propia aplicación.

## Conclusiones de la problemática

Las personas saben que les extraen datos, y ese saber no las mueve, porque la extracción no deja nada que el cuerpo pueda registrar. Tampoco las mueve el error, aunque esté medido y publicado. Por lo tanto, el vacío está en la experiencia más que en la información, y ahí el diseño ocupa un lugar que la regulación y la alfabetización digital no ocupan: fabricar la experiencia que el sistema evita. En Chile, además, ese vacío se extiende hasta octubre de 2027, el tiempo que la ley tarda en tener quien la haga cumplir.
