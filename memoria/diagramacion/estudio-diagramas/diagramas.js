// Diagramas de la memoria rastro.
// Fuente única: ../../diagramas-rastro.json (texto, pie de figura, oración para la memoria y qué revisar).
// importar.py lo copia a diagramas-datos.js; este archivo solo le suma las muestras de estilo.
// Reglas para que cada diagrama se lea solo: README, «Para que se lea solo».
const E = window.EJEMPLOS;

window.DIAGRAMAS = [
// ── Muestras de estilo (relleno) ──
...Object.entries({
  eje: 'Eje de conceptos', convergencia: 'Convergencia', etapas: 'Etapas isométricas', recorrido: 'Recorrido con hitos',
  venn: 'Venn de tres ámbitos', cuadrantes: 'Bloques', trayectorias: 'Trayectorias', barras: 'Barras', linea: 'Línea de tiempo',
  arbol: 'Árbol', tablaT: 'Tabla en T', matriz: 'Matriz de puntos', ciclo: 'Ciclo', cadena: 'Cadena', escala: 'Escala',
  tiempos: 'Barra de tiempos', flujo: 'Flujo', antes: 'Antes / después', anillos: 'Anillos', dato: 'Dato comparado',
}).map(([pl, t]) => ({ id: 'muestra-' + pl, cap: '0 Muestras de estilo', pag: 'relleno', titulo: t, plantilla: pl, texto: E[pl] })),

// ── La memoria, desde el JSON ──
...(window.DIAGRAMAS_DATOS ? window.DIAGRAMAS_DATOS.diagramas : []).map(x => ({
  ...x,
  texto: x.texto != null ? `nombre ${x.id}\n${x.texto}` : undefined,
})),
];
