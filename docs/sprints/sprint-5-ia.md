# Sprint 5 · Inteligencia artificial
**Semanas 10–11** · Bloque de evaluación: **IA (20 %)**

## 🎯 Objetivo
Integrar IA de forma **útil, medida, segura y ética**: un clasificador de alarmas a partir del comentario del operador, un **detector de anomalías** sencillo y un asistente que responde preguntas sobre la línea.

## 📚 Conceptos
- **LLM**, **prompt** y **system prompt**. **Salida estructurada**.
- **Evaluar un modelo**: precisión y matriz de confusión.
- **Detección de anomalías**: reglas estadísticas (media móvil, desviación respecto a una referencia) frente a modelos de IA. No todo necesita un LLM.
- **Mantenimiento predictivo** y sus límites.
- **Alucinación**, **prompt injection** y **AI Act**. ¿Qué pasa si una IA da una orden a una máquina? Seguridad funcional.

## ✅ Tareas
**Semana 10: clasificador y detector**
1. Clave de **Google AI Studio** en `.env.local` y en Vercel (`GOOGLE_GENERATIVE_AI_API_KEY`, `GEMINI_MODEL`), **sin `NEXT_PUBLIC_`**.
2. **Clasificador de alarmas** `app/api/ia/clasificar/route.ts`: a partir del **comentario del operador** (y opcionalmente el texto del SCADA) devuelve `{ categoria, severidad_sugerida, accion_recomendada }`. Categorías: las 7 de la tabla `alarmas` (sin «Cambio de referencia»). Solo para usuarios con sesión. En el formulario de alarma: botón «Sugerir con IA» que el operador puede corregir.
3. **Evaluación**: página solo para ingeniería que clasifica 60 alarmas reales al azar **usando solo el comentario del operador** y lo compara con la categoría real. Debe mostrar el **% de acierto** y la **matriz de confusión**. Mejora el prompt y compara resultados.
4. **Detector de anomalías del tiempo de ciclo** (sin LLM): para cada célula, avisar cuando la desviación del ciclo de la última semana supere en más del **3 %** la media de las 8 semanas anteriores. Muéstralo en el panel. ¿Habría avisado antes de la avería de C-SOLD-02? ¿Cuántas semanas antes?

**Semana 11: asistente**

5. **Asistente «Pregunta a la línea»** (ingeniería y mantenimiento):
   - System prompt propio, que responde en español, no inventa datos y dice «no lo sé».
   - Contexto con **datos agregados** de las vistas del Sprint 4 y de los avisos del detector. Nunca nombres de operadores.
   - **Explicación de alertas**: botón «Explícame esta alerta» en el detector, que pide a la IA una explicación y unas posibles causas a partir de los datos de la célula (alarmas, mantenimientos y cambios de programa).
6. **Seguridad de la IA**: control de rol en el servidor, límites de uso y 3 pruebas de *prompt injection* documentadas.
7. **Aviso visible** de contenido generado por IA.
8. **Ficha ética** (README, apartado 6):
   - Qué hace cada función de IA, qué modelo usa y qué datos recibe.
   - Riesgo según el AI Act.
   - **Debate obligatorio**: *«¿Debería la IA poder parar o reconfigurar un robot automáticamente si detecta una anomalía?»*. Relaciónalo con la seguridad funcional (categorías de seguridad, ISO 13849), la responsabilidad y la ciberseguridad OT.

### Prompts sugeridos
```
Crea app/api/ia/clasificar/route.ts con el Vercel AI SDK instalado (comprueba la versión) y
@ai-sdk/google, modelo de process.env.GEMINI_MODEL. Comprueba la sesión de Supabase, recibe
{ comentario, texto_scada? } y devuelve un objeto estructurado { categoria, severidad_sugerida,
accion_recomendada } con estas categorías válidas: [lista].
```
```
Crea una vista o función SQL que calcule, por célula y semana, la desviación media del ciclo y
la compare con la media de las 8 semanas anteriores. Marca "anomalía" si la diferencia supera
3 puntos porcentuales. Después muéstrame en qué semanas habría avisado para C-SOLD-02.
```

## 📦 Entregables
- [ ] Clasificador integrado en el formulario de alarmas
- [ ] Evaluación con % de acierto y matriz de confusión (antes y después de mejorar el prompt)
- [ ] Detector de anomalías con respuesta sobre C-SOLD-02
- [ ] Asistente con explicación de alertas
- [ ] Pruebas de *prompt injection*
- [ ] Ficha ética y debate en el README
- [ ] Diario actualizado

## 🏁 Terminado cuando…
El detector marca C-SOLD-02 semanas antes del 16/06, y al pulsar «Explícame esta alerta» la IA relaciona el aumento del ciclo con las alarmas del eje 2 y los preventivos aplazados, sin inventar nada.

## 📊 Rúbrica (20 puntos)
| Criterio | Insuficiente (0–1) | Suficiente (2) | Notable (3) | Excelente (4) |
|---|---|---|---|---|
| **Clasificador y evaluación** | No funciona | Funciona sin medir | Estructurado, con % y matriz | Además, compara prompts y analiza los errores típicos |
| **Detector de anomalías** | No hay | Regla sin validar | Funciona y responde sobre C-SOLD-02 | Además, umbral justificado y falsos positivos analizados |
| **Asistente** | No funciona | Sin datos reales | Con datos agregados | Además, explicación de alertas útil y reconoce lo que no sabe |
| **Seguridad de la IA** | Clave expuesta o sin control | Clave segura | Además, rol y límites | Además, *prompt injection* probado y minimización de datos |
| **Ética, AI Act y seguridad funcional** | No se trabaja | Aviso de IA | Ficha completa | Además, debate riguroso sobre la autonomía de la IA en máquinas |
