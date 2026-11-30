# Estudio de diagramas · rastro

Dibuja los diagramas de la memoria con la identidad de la memoria: el negro de las
láminas, tinta clara, un solo acento lima, Martian Mono en títulos y JetBrains Mono en el
cuerpo. Cada diagrama se escribe como texto y la plantilla lo dibuja; el revisor marca en
rojo cualquier choque.

**Abrir:** doble clic en `index.html` (Chrome). Funciona sin internet.

## De dónde sale

- **El motor** es el de aulaMaker (emiguerra/aulaMaker, licencia MIT): plantillas,
  revisor de superposiciones y panel de estilo. Se adaptó el 30 nov 2026 (ver «Cambios al
  motor»). El contenido de la memoria de Milla no se copió.
- **Los tokens** salen de `../rastro.typ` y `../editor/esquema.json`:

  | Uso | Valor |
  |---|---|
  | Fondo (solo vista previa y PNG; el SVG sale transparente) | negro #121210 |
  | Texto y líneas | tinta_oscura #ECECE2 |
  | Notas y fuentes | tenue_oscuro #7E7E72 |
  | Acento | lima #C8F31D (alternativa: verde señal #8FE000) |
  | Títulos | Martian Mono |
  | Cuerpo | JetBrains Mono |

- **Las fuentes** (OFL) van embebidas en `fuentes.js`, generadas desde `../fonts/`.

## Tamaño

La lámina mide 660 × 480, la misma proporción que el recuadro de `pagina-lado` en
`memoria.typ` (880 × 640 pt). Typst la amplía ×1,33, así que el cuerpo del diagrama (11)
queda en ~14,7 pt, junto al pie de figura (15 pt) y bajo el cuerpo del texto (20 pt).

El ancho del texto que mide el navegador es idéntico al que usa Typst. Se verificó el
30 nov 2026: «referente abcdefghij» a 10 pt mide 140 pt en Martian y 120 pt en JetBrains,
en los dos. Por eso lo que el revisor aprueba aquí, no se monta en la memoria.

## Contenido

- **0. Muestras de estilo:** una plantilla de relleno por tipo, para revisar la identidad.
- **Capítulos 1 a 10:** salen de `../../diagramas-rastro.json`, que es la fuente única. Cada diagrama trae:
  - el texto en la gramática del estudio;
  - el pie de figura y la oración que queda en la memoria (se ven en el editor);
  - lo que hay que revisar, que aparece con la etiqueta «Revisar contenido».

  **Si cambias el JSON**, corre `python3 importar.py`, que lo copia a `diagramas-datos.js`. Un archivo
  abierto con doble clic no puede leer un JSON, por eso hace falta la copia. Lo que edites en el
  panel queda solo en ese navegador, así que los cambios definitivos van al JSON.

Para exportar: abre un diagrama, pulsa **Descargar SVG** y guárdalo en
`../figs-diagramas/<id>.svg`. `memoria.typ` lo toma por su id.

## Para que se lea solo

Reglas de `ROAST-diagramas.md` (en `rastro/Claude outputs/`, 30 nov 2026):

1. **El título afirma** el hallazgo, con verbo («Cuatro de cinco no sabían que su rostro era la llave»), no el tema.
2. **La forma corresponde a la relación:**
   - Una secuencia va en `cadena` o `linea`.
   - Lo paralelo va en `tablaT` o `cuadrantes`.
   - Una inclusión real va en `anillos`.
   - Una misma medida comparada va en `barras` o `dato`.
   - Un sí o no por categoría va en `matriz` con leyenda.
   - Una medida con umbral va en `escala`.
3. **Una medida por eje**, con la misma dirección.
4. **Cada cifra lleva su unidad y su fuente** dentro de la figura (`nota Qué se mide | Fuente (año)`).
5. **Los rótulos se entienden sin el capítulo.** Un concepto va con su glosa.
6. **Ninguna cifra aparece en dos figuras.**
7. **«No aplica» (—) se distingue de «no».**

**Revisor de contenido:** va junto al de superposiciones y avisa en amarillo cuando:
- un título no tiene verbo (por heurística, así que puede equivocarse);
- hay cifras sin fuente;
- una matriz no tiene `leyenda`;
- unos anillos no declaran qué significan (`inclusion si` o `inclusion cercania`);
- las barras citan fuentes distintas.

**En cualquier plantilla:**
- `nota Texto | fuente` va al pie de la lámina.
- `leyenda A | B` también va al pie. En `matriz`, en cambio, renombra las marcas en este orden: sí, en parte, no, sin dato, no aplica.
- `barras` acepta `desde 1` para escalas que no parten en cero.

## Gramática

De aulaMaker se toman el funcionamiento y los principios: cada nodo lleva una afirmación,
la línea es fina, hay un solo acento y el revisor marca los choques. Las formas son de
rastro y salen de §7.2 (malla biométrica, letra de terminal y bitmap de puntos en rombo):

| | rastro | aulaMaker |
|---|---|---|
| Marcador de lo que el proyecto rescata | rombo lleno | ✱ |
| Punto | píxel cuadrado | círculo |
| Cajas y caminos | esquinas rectas | redondeadas |
| Flecha | chevron abierto | triángulo lleno |
| Rótulos («ETAPA 01») | mayúsculas, Martian | minúsculas |

En el panel, «Gramática» cambia entre las dos. La de rastro es la que viene por defecto.

## Cambios al motor

- **Acento:** uno solo.
- **Fuentes:** con familia y peso reales, para que Typst las encuentre.
- **«territorio»:** eliminada, porque traía texto de la memoria de Milla.
- **Convergencia:** la columna no es más ancha que el espacio entre referentes.
- **Trayectorias:** las posiciones dependen de la altura de la lámina y los nombres se cortan
  dentro de la caja.
- **Anillos:** la leyenda ya no dice «Usuarios directos / indirectos»; es opcional
  (`leyenda Continua | Punteada`) y sin ella el dibujo queda centrado. Caben tres anillos.
- **Antes / después:** los rótulos de las columnas se pueden cambiar (`rotulos Fachada | Registro`).
- **Escala:** las marcas del eje van en pasos redondos (antes caían cada 1,67).
- **Barras:** la cifra conserva un decimal (22,2 %).
- **Flujo:** columnas de igual ancho, y cada celda se corta en líneas dentro de su columna.
- **Cadena:** pasa a vertical si tiene seis o más eslabones o si alguna palabra no cabe en su
  columna. Se puede forzar con `orientacion vertical` u `orientacion horizontal`.
- **Tabla en T:** un encabezado de varias líneas crece hacia arriba y ya no cruza la línea de la T.
- **Eje:** el rótulo del arco de arriba crece hacia arriba y el arco pasa sobre los textos.
- **Anillos:** si un nombre no cabe en su franja, cada anillo lleva su número y los nombres van en una
  clave a la derecha. Se puede forzar con `claves si`.
