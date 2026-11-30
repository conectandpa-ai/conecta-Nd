# Cómo activar el agente de social media (Claude Code y Cowork)

## Qué ya quedó listo
El script de arranque del entorno **Default** instala solo, en cada sesión nueva:
- Los skills de Charlie y los 35 skills de marketing de coreyhaines31.
- Los 6 skills nuevos para creators:
  1. **instagram-agent** (13 skills `/ig-*`).
  2. **hyperframes**.
  3. **last30days**.
  4. **claude-video-vision**.
  5. **claude-banana**, con el agente `prompt-architect`.
  6. **Apify** (MCP). El token ya está guardado en el entorno.

Lo que el script **no** instala son los archivos propios de Conecta ND:
- `.agents/product-marketing.md`
- `.claude/agents/community-manager.md`
- `PLAN-community-manager.md`

Esos archivos están en `conecta-nd-kit.zip` y necesitan un lugar fijo (ver el paso 1).

## Paso 1. Darle un lugar fijo a los archivos de Conecta ND (recomendado)
Crear un repositorio **privado** en GitHub, por ejemplo `conecta-nd-social`, con el contenido del zip:
- `.agents/` (contexto de marketing y skills)
- `.claude/agents/` (el agente community-manager)
- `PLAN-community-manager.md` y este archivo

Así, cada sesión en la nube que abras con ese repositorio arranca con todo: contexto, agente, plan e historial de cambios.

## Paso 2. Chat de Claude Code (en la nube) para social media
1. Abre una sesión nueva en claude.ai/code con el entorno **Default** y el repositorio `conecta-nd-social`.
2. Escribe: `usa el agente community-manager y arranca la Fase 0`.
3. La primera vez, configura dos cosas:
   - `/claude-video-vision:setup-video-vision`: elige Whisper local (gratis) o una clave de Gemini.
   - La clave de Google AI Studio para generar imágenes con Banana. Es opcional, porque Canva ya genera imágenes.

## Paso 3. Cowork (app de escritorio)
Cowork no usa el script de arranque. Hay que darle las herramientas por otro lado:
1. **Skills:** en claude.ai, ve a Configuración → Capacidades → Skills y sube los zips de cada skill que quieras tener en Cowork. Empieza por `social`, `instagram-agent` (las carpetas `ig-*`), `content-strategy`, `copywriting` y `emails`. Si prefieres, te los preparo uno por uno.
2. **Plugins:** en Cowork, abre Plugins y agrega los marketplaces de GitHub:
   - `Jakeschincariol/instagram-agent-skill`
   - `mvanhorn/last30days-skill`
   - `jordanrendric/claude-video-vision`
   - `heygen-com/hyperframes`
3. **Conectores:** Metricool, WordPress, Canva, Google Drive y Gmail ya están conectados en tu cuenta. Falta conectar Apify con tu token.
4. **Proyecto "Social Media Conecta ND":** crea un proyecto en Cowork y pon en sus instrucciones el texto del agente `community-manager.md`. Sube como archivos `product-marketing.md` y los dos planes.
5. **Tareas programadas en Cowork:**
   - Diaria a las 9:00: revisar comentarios y DMs y redactar respuestas para aprobar.
   - Lunes a las 8:30: revisión de Metricool y plan de la semana en borradores.

## Paso 4. Primera semana (Fase 0)
1. `/ig-audit` y `/ig-profile` sobre @conectand.pa.
2. Crear la voz: `/ig-reel` la pide la primera vez (3 Reels tuyos); también sirve `charlie-voice-builder`.
3. `/last30days` sobre "adultos neurodivergentes", "TDAH adulto" y "autismo adulto LATAM".
4. Apify sobre 5 cuentas de referencia del nicho, más `/ig-viral`.
5. `/ig-plan` del mes con los pilares del plan.
6. Escribir la primera semana en lote y dejarla programada en Metricool para revisión.

## Pendiente de Daniel
- Precios vigentes y forma de reserva y pago.
- 3 Reels propios para la voz.
- 5 cuentas de referencia (competencia o inspiración).
- Decidir si crear el repositorio privado `conecta-nd-social` (paso 1).
