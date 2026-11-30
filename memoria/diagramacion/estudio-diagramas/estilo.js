// Panel de estilo: permite variar colores y lineamientos gráficos sin salirse de la identidad de la memoria rastro.
// El estilo se aplica ANTES de dibujar (cambia las constantes del motor), así cada plantilla mide
// y ubica todo con los valores nuevos y el revisor de superposiciones sigue siendo válido.

// Lineamientos de la memoria rastro (lo que se restablece). Salen de rastro.typ.
const RASTRO = {
  acento: '',                 // '' = el color que dice el texto de cada diagrama
  modo: 'color',              // color | monocromo
  paleta: { ...PAL },
  tinta: TINTA,
  gris: GRIS,
  linea: LINEA,
  punteada: PUNTEADA,
  punto: PUNTO,
  asterisco: AST,
  texto: 1,                   // escala del tamaño de texto
  interlineado: 1,
  pesoTitulo: 'semi',         // med | semi | bold
  gramatica: 'rastro',        // rastro (rombo, píxel, esquinas rectas, chevron) | aula (gramática de aulaMaker)
};
// Opciones acotadas: variaciones que siguen el lenguaje (trazo fino, punteado corto, punto chico).
const OPCIONES = {
  linea: [[0.5, '0,5'], [0.75, '0,75'], [1, '1'], [1.25, '1,25']],
  punteada: [['3 2.5', 'Base'], ['2 2', 'Corto'], ['0.8 2', 'Puntos'], ['6 3', 'Largo']],
  pesoTitulo: [['med', 'Martian 500'], ['semi', 'Martian 600'], ['bold', 'Martian 700']],
  modo: [['color', 'Color'], ['monocromo', 'Solo tinta']],
  gramatica: [['rastro', 'rastro'], ['aula', 'aulaMaker']],
};
const NOMBRES_COLOR = { lima: 'Lima', verde: 'Verde señal' };

// Copia de los estilos de texto originales para escalar siempre desde la base.
const copiar = o => JSON.parse(JSON.stringify(o));
const BASE_T = copiar(T), BASE_T2 = copiar(T2);

// Junta el estilo de rastro + el estilo general + el del diagrama.
function estiloFinal(...capas) {
  const e = copiar(RASTRO);
  capas.filter(Boolean).forEach(c => { Object.entries(c).forEach(([k, v]) => { if (k === 'paleta') Object.assign(e.paleta, v); else e[k] = v; }); });
  return e;
}
// Diferencias respecto de rastro (lo que se guarda).
function diferencias(e) {
  const out = {};
  for (const k of Object.keys(RASTRO)) {
    if (k === 'paleta') {
      const p = Object.fromEntries(Object.entries(e.paleta).filter(([c, v]) => v.toLowerCase() !== RASTRO.paleta[c].toLowerCase()));
      if (Object.keys(p).length) out.paleta = p;
    } else if (String(e[k]) !== String(RASTRO[k])) out[k] = e[k];
  }
  return out;
}

function aplicarEstilo(e) {
  GRAM = e.gramatica || 'rastro';
  TINTA = e.tinta; GRIS = e.gris; ESC_T = +e.texto; ESC_L = +e.interlineado;
  LINEA = +e.linea; PUNTEADA = e.punteada; PUNTO = +e.punto; AST = +e.asterisco;
  for (const c of Object.keys(PAL)) PAL[c] = e.modo === 'monocromo' ? e.tinta : e.paleta[c];
  const escalar = (dest, base) => {
    for (const [k, b] of Object.entries(base)) {
      const s = dest[k];
      s.size = Math.round(b.size * e.texto * 100) / 100;
      s.lh = Math.round(b.lh * e.texto * e.interlineado * 100) / 100;
      if (b.fill === RASTRO.tinta) s.fill = e.tinta;
      else if (b.fill === RASTRO.gris) s.fill = e.gris;
    }
  };
  escalar(T, BASE_T); escalar(T2, BASE_T2);
  T.titulo.fam = F[e.pesoTitulo] || F.semi;
}
