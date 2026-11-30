#!/usr/bin/env python3
"""Arma ../memoria.html como galería de las páginas pag-*.png (visualizador de
diagramación). Toggle de grilla encima. Correr después de compilar memoria.typ a PNG."""
import os, glob, re

HERE = os.path.dirname(os.path.abspath(__file__))
pngs = sorted(glob.glob(os.path.join(HERE, "pag-*.png")),
              key=lambda p: int(re.search(r"pag-(\d+)", p).group(1)))
n = len(pngs)
W = 1120  # ancho de visualización
s = W / 1920.0
mL = 100 * s; mT = 90 * s
modu = 270 * s; gut = 20 * s; per = modu + gut; baseL = 30 * s

paginas = "\n".join(
    f'<figure class="pg"><img src="diagramacion/pag-{i+1}.png" loading="lazy">'
    f'<div class="ov"></div><figcaption>PÁGINA {i+1:02d} / {n:02d}</figcaption></figure>'
    for i in range(n)
)

html = f"""<!doctype html>
<html lang="es"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>memoria — diagramación</title>
<link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500&display=swap" rel="stylesheet">
<style>
  :root{{ --verde:#8FE000; --negro:#121210; }}
  *{{ box-sizing:border-box; }}
  body{{ margin:0; background:#D9D7CF; font-family:'IBM Plex Mono',monospace;
    display:flex; flex-direction:column; align-items:center; padding:34px 0 90px; gap:30px; }}
  .pg{{ margin:0; position:relative; width:{W}px; }}
  .pg img{{ width:{W}px; display:block; box-shadow:0 10px 40px rgba(0,0,0,.22); }}
  .pg figcaption{{ font-size:11px; color:#7a786c; margin-top:7px; text-align:right; }}
  /* overlay de grilla, dentro de los márgenes */
  .ov{{ position:absolute; pointer-events:none; opacity:0; transition:opacity .15s;
    left:{mL}px; right:{mL}px; top:{mT}px; bottom:{mT}px;
    background:
      repeating-linear-gradient(to right, rgba(143,224,0,.14) 0 {modu}px, transparent {modu}px {per}px),
      repeating-linear-gradient(to bottom, rgba(0,0,0,.10) 0 1px, transparent 1px {baseL}px); }}
  body.grid .ov{{ opacity:1; }}
  .bar{{ position:fixed; bottom:18px; left:50%; transform:translateX(-50%); z-index:9;
    background:var(--negro); border-radius:24px; display:flex; overflow:hidden;
    box-shadow:0 6px 24px rgba(0,0,0,.3); }}
  .bar button{{ background:transparent; color:#FBFBF8; border:0; padding:11px 18px;
    cursor:pointer; font-family:'IBM Plex Mono',monospace; font-size:12px; }}
  .bar button.on{{ background:var(--verde); color:var(--negro); }}
  .bar .t{{ color:#8a8878; padding:11px 16px; font-size:12px; }}
</style></head>
<body>
{paginas}
<div class="bar">
  <span class="t">rastro · {n} págs</span>
  <button id="g">ver grilla</button>
</div>
<script>
  const b=document.body, g=document.getElementById('g');
  g.onclick=()=>{{ b.classList.toggle('grid'); g.classList.toggle('on'); }};
</script>
</body></html>"""

out = os.path.join(os.path.dirname(HERE), "memoria.html")
with open(out, "w", encoding="utf-8") as f:
    f.write(html)
print(f"OK -> {out}  ({n} páginas)")
