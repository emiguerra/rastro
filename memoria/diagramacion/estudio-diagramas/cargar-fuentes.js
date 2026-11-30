// Fuentes de la memoria: Martian Mono (títulos) y JetBrains Mono (cuerpo), SIL OFL 1.1.
// Vienen embebidas en fuentes.js, así que la página funciona con doble clic y sin internet.
// Se registran como variables (peso 100–800), igual que las usa Typst desde diagramacion/fonts/.
async function cargarFuentes() {
  for (const [k, b] of Object.entries(window.FUENTES || {})) {
    const m = window.FUENTE_ARCHIVO[k];
    const datos = Uint8Array.from(atob(b), c => c.charCodeAt(0)).buffer;
    const f = new FontFace(m.familia, datos, { weight: '100 800', style: m.estilo ? 'italic' : 'normal' });
    await f.load();
    document.fonts.add(f);
  }
}
