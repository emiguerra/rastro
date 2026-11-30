// Muestras de estilo: una por plantilla, con contenido de relleno (no es contenido de la memoria).
// Sirven para ver la identidad aplicada y probar el revisor. El contenido real sale de MAPEO.md.
window.EJEMPLOS = {

eje: `nombre muestra-eje
nodo Primer concepto
  sub Lo que este concepto afirma
  cita Autora (2019)
nodo Segundo concepto
  rama Una consecuencia | Autor (2018)
  rama Otra consecuencia | Autor (2009)
nodo Tercer concepto | grande
  dentro Lo que el proyecto toma
  cita Autora (2017)
nodo Cuarto concepto
  sub Lo que queda abierto
  cita Autor (2020)
arco arriba 1 3 | Autora (2019)
`,

convergencia: `nombre muestra-convergencia
prefijo Referente
referente Primer referente | Quién lo hizo, año
  * Lo que el proyecto rescata
  - Rasgo propio del referente
referente Segundo referente | Quién lo hizo, año
  * Lo que el proyecto rescata
  - Rasgo propio del referente
referente Tercer referente | Quién lo hizo, año
  * Lo que el proyecto rescata
destino Proyecto | Lo que reúne de los tres
`,

etapas: `nombre muestra-etapas
prefijo Etapa
etapa Primera etapa | cerrada | más
  desc Qué se hizo y qué decisión dejó.
etapa Segunda etapa | cerrada | menos
  desc Qué se hizo y qué decisión dejó.
etapa Tercera etapa | cerrada | más
  desc Qué se hizo y qué decisión dejó.
etapa Cuarta etapa | abierta | menos
  desc Lo que sigue abierto.
`,

recorrido: `nombre muestra-recorrido
punto Antes | Inicio
valle
hito Momento uno | Nombre | Qué ocurre en este momento
hito Momento dos | Nombre | Qué ocurre en este momento
valle
punto Después | Cierre | abajo
`,

venn: `nombre muestra-venn
ambito Ámbito uno
ambito Ámbito dos
ambito Ámbito tres
cruce 1 2 | Lo que comparten uno y dos.
cruce 1 3 | Lo que comparten uno y tres.
cruce 2 3 | Lo que comparten dos y tres.
`,

cuadrantes: `nombre muestra-bloques
columnas 2
bloque Primer bloque
  - Afirmación: una frase que lo sostiene.
  - Afirmación: otra frase que lo sostiene.
bloque Segundo bloque
  - Afirmación: una frase que lo sostiene.
bloque Tercer bloque
  - Afirmación: una frase que lo sostiene.
bloque Cuarto bloque
  - Afirmación: una frase que lo sostiene.
`,

trayectorias: `nombre muestra-trayectorias
origen Punto de partida | lima
arriba Un destino | lima
  paso Paso
  paso Paso
  paso Paso
abajo Otro destino | lima
  paso Paso
  paso Paso
`,

barras: `nombre muestra-barras
unidad %
barra Primera respuesta | 67 | | nota breve
barra Segunda respuesta | 61
barra Tercera respuesta | 47
barra La que importa | 77 | * | por qué importa
`,

linea: `nombre muestra-linea
hito 2019 | Lo que pasó ese año | Fuente (2019)
hito 2021 | Lo que pasó ese año
hito 2023 | Lo que pasó ese año | Fuente (2023)
hito 2026 | Lo que pasó ese año
`,

arbol: `nombre muestra-arbol
raiz Idea central | Lo que la sostiene
hijo Primera rama | Lo que afirma
hijo Segunda rama | Lo que afirma | vínculo con el proyecto
hijo Tercera rama | Lo que afirma
`,

tablaT: `nombre muestra-tabla-t
titulo Dos lados de una misma pregunta
columna Un lado
  - Afirmación: una frase que lo explica.
  - Afirmación: otra frase.
columna El otro lado
  - Afirmación: una frase que lo explica.
  * Lo que el proyecto rescata.
`,

matriz: `nombre muestra-matriz
encabezado Criterio A | Criterio B | Criterio C
fila Primer caso | si | no | ~
fila Segundo caso | si | si | no
fila Tercer caso | no | ? | si
fila Proyecto * | si | si | si
`,

ciclo: `nombre muestra-ciclo
centro Idea del ciclo | Autora (2020)
paso Primero | qué ocurre
paso Segundo | qué ocurre
paso Tercero | qué ocurre
`,

cadena: `nombre muestra-cadena
eslabon Primero | Lo que este paso produce
eslabon Segundo | Lo que este paso produce
eslabon Tercero | Lo que este paso produce
eslabon Cuarto | Lo que este paso produce
`,

escala: `nombre muestra-escala
nota Qué se mide | Fuente (2024)
rango 0 | 10
punto 8 | Primer valor
punto 2 | Segundo valor
umbral 7 | Umbral fijado de antemano
brecha
`,

tiempos: `nombre muestra-tiempos
total 30
modalidad Individual | lima
sesion Sesión | bajada
  momento Recepción | 5 | Individual
  momento Revelación | 15 | Individual
  momento Entrevista | 10 | Individual
`,

flujo: `nombre muestra-flujo
etapas Entrada | Proceso | Salida | Resultado
ruta Dato A | Paso | Paso | Lo que sale
ruta Dato B | | Paso | Lo que sale
`,

antes: `nombre muestra-antes-despues
antes Lo que se ve | la superficie
despues Lo que ocurre | el registro
par Lo que la persona cree que hace | Lo que el sistema guarda
par Otra lectura visible | Otra lectura oculta
`,

anillos: `nombre muestra-anillos
anillo Centro | quién está más cerca | directo
anillo Segundo anillo | quién rodea | directo
anillo Tercer anillo | quién queda afuera | indirecto
`,

dato: `nombre muestra-dato
nota Qué compara este dato | Fuente (2024)
valor 27 min | lectura | lo que tomaría leerlo
valor 48 s | real | lo que se le dedica
`,
};
