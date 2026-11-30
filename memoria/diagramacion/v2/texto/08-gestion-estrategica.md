# 8. Gestión estratégica

Un proyecto que extrae datos de personas reales no se sostiene solo con diseño. Necesitó una cuenta de desarrollador ajena, una actriz, una sala y un plan para cuando algo fallara, y cada una de esas piezas tuvo un costo que el proyecto tuvo que asumir.

## 8.1 Alianzas y colaboración

<!-- grilla:mapa-actores -->

La alianza que más pesó fue la cuenta de desarrollador de un colaborador, Aarón, necesaria para distribuir por TestFlight y Google Play. Su costo toca el argumento de la obra: la invitación llegaba a nombre de un desconocido, y un correo de una aplicación que la persona no reconoce, firmado por alguien que no es la investigadora, tiene exactamente la forma de un phishing. Por eso el correo de selección declaraba quién era el colaborador y por qué escribía.

## 8.2 Plan operativo y de hitos

<!-- grilla:linea-tiempo -->

La ruta crítica fue tener la aplicación distribuida antes de mediados de noviembre, y se cumplió. El detalle de cada etapa, desde la maqueta hasta la Comisión, está en la línea de tiempo.

## 8.3 Riesgos y mitigaciones

Cada riesgo se registra con la mitigación que efectivamente se aplicó.

| **Riesgo** | **Qué pasó y cómo se mitigó** |
|---|---|
| Acceso abierto a la base y a los archivos | Las reglas de la base permitían leer y modificar perfiles y capturas con la llave que viaja dentro de cada copia de la aplicación, y los rostros y las fotos quedaron accesibles por enlace directo. Se dejó así durante el desarrollo y no se cerró antes del estudio. Terminado el estudio se cerró todo acceso público; los datos se borran el 18 de diciembre de 2026 |
| Rostro biométrico expuesto como foto de perfil | Error de una columna faltante (ver 7.5), detectado antes de abrir la aplicación a participantes |
| Caída por exceder el plan gratuito de Supabase | La cuenta superó su límite de transferencia de datos y desde el 23 de noviembre la aplicación empezó a fallar, aunque la base siguió registrando señales. No afectó la revelación ni la lectura de la conducta, porque cuatro de las cinco personas reveladas ya habían dejado de abrirla |
| Datos sensibles (biometría, geolocalización) | Recorrido por comuna y no por dirección, rostro usado solo como llave del expediente, consentimiento de investigación aparte (ver 4.4), copia sin conexión en un disco externo (ver 7.7) y borrado de todo el material el 18 de diciembre de 2026 |

## 8.4 Ámbitos de impacto

**Académico.** El proyecto documenta, con cinco personas reales, que la revelación de lo extraído se siente en el cuerpo antes de entenderse, y que esa reacción convive con la decisión de seguir entregando datos. Deja abierta la pregunta de si ese sentir llega a la conducta, junto con un método para responderla en la siguiente iteración.

**Social.** Las cinco personas salieron sabiendo qué habían concedido, y varias pidieron llevarse su expediente. El objeto que históricamente retuvo el Estado volvió a la persona.

**Disciplinar.** rastro muestra un lugar para el diseño frente a la vigilancia distinto de la regulación y de la alfabetización: construir la consecuencia que el sistema no entrega.

**Ético.** El proyecto se sostiene en los estándares que exige: consentimiento, desengaño, borrado de los datos el 18 de diciembre de 2026 y curaduría antes de mostrar.

## 8.5 Proyección

La siguiente iteración ya tiene dirección. El cuerpo reaccionó, pero la resignación siguió en pie y la conducta posterior no se pudo leer (ver 10.7). Hay dos cosas que rediseñar: el cierre del expediente, que es la llamada a la acción, y la forma de medir lo que la persona hace después. Quedan tres caminos abiertos:

- **Sin confianza de por medio.** Repetir la semana con un grupo que no conozca a la autora, para observar qué pasa cuando el motivo de la entrega desaparece.
- **La mecánica completa.** Incorporar la ventana de dos minutos de BeReal, que no alcanzó a implementarse.
- **El sistema como herramienta.** Convertir el panel y el expediente en un kit que otros talleres o investigaciones puedan usar para mostrarle a una comunidad lo que su propio teléfono entrega.
