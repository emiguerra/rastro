#!/usr/bin/env python3
"""Arma los recursos de la lámina de identidad (§7.2) desde rastro 2 y el ícono.
Sale a diagramacion/identidad/. Sin rostros de participantes."""
import os
from PIL import Image, ImageOps
D = os.path.expanduser("~/Desktop")
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "identidad")
CONV = f"{D}/rastro 2/convocatoria/archivo/2026-10-14-testeo-fotos"

# 1. wordmark: recorte ajustado de la capa de frente (blanco sobre transparente) + versión negra
fr = Image.open(f"{D}/rastro-icono/android-frente-1024.png").convert("RGBA")
fr = fr.crop(fr.getchannel("A").getbbox())
fr.save(f"{OUT}/logo-blanco.png")
negro = Image.new("RGBA", fr.size, (18, 18, 16, 255)); negro.putalpha(fr.getchannel("A"))
negro.save(f"{OUT}/logo-negro.png")
lima = Image.new("RGBA", fr.size, (200, 243, 29, 255)); lima.putalpha(fr.getchannel("A"))
lima.save(f"{OUT}/logo-lima.png")

# 2. ícono de app (tal cual iOS)
Image.open(f"{D}/rastro-icono/icono-maestro-1024.png").convert("RGB").save(f"{OUT}/icono.png")

# 3. versión bitmap (convocatoria): la palabra RASTRO del post
post = Image.open(f"{CONV}/rastro-post.png").convert("RGB")
post.crop((30, 20, 1050, 400)).save(f"{OUT}/bitmap.png")
# 4. recurso: destello + grano (de la historia, sin las etiquetas de fecha)
hist = Image.open(f"{CONV}/rastro-historia.png").convert("RGB")
hist.crop((0, 735, 1080, 1170)).save(f"{OUT}/destello.png")
# 4b. tile bitmap a sangre: RASTRO con su grano de fondo, aire arriba para el rótulo
hist.crop((0, 140, 1080, 930)).save(f"{OUT}/bitmap-tile.png")

# 5. aplicaciones
post.save(f"{OUT}/app-post.png")
Image.open(f"{CONV}/rastro-historia.png").convert("RGB").save(f"{OUT}/app-historia.png")
Image.open(f"{D}/rastro-capturas/play/captura-01-feed.png").convert("RGB").save(f"{OUT}/app-feed.png")
Image.open(f"{D}/rastro 2/difusion/historia_ig_recordatorio.png").convert("RGB").save(f"{OUT}/app-recordatorio.png")
# aplicaciones y recortes con grano → JPG (el PNG infla el PDF)
for n in ["app-post", "app-historia", "app-feed", "app-recordatorio", "bitmap-tile", "destello", "bitmap"]:
    im = Image.open(f"{OUT}/{n}.png"); im.thumbnail((1400, 1400))
    im.save(f"{OUT}/{n}.jpg", quality=88); os.remove(f"{OUT}/{n}.png")
print("OK", sorted(os.listdir(OUT)))
