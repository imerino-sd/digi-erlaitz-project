# Sprint 4 · Analítica: panel de línea
**Semanas 8–9** · Bloque de evaluación: **Datos y analítica (12 de 20 %)**

## 🎯 Objetivo
Construir el panel de línea que pidió Unai Bengoetxea, el responsable de ingeniería, y **responder con datos a las preguntas de negocio** del [dosier](../empresa-erlaitz.md#6-preguntas-de-negocio).

## 📚 Conceptos
- **OEE**, **desviación del ciclo**, **energía por pieza**, **MTBF/MTTR** y **OTD** (fórmulas en `AGENTS.md`).
- **Agregación con vistas SQL** y `security_invoker = true`, para que las vistas no se salten RLS.
- **Pareto**: frecuencia de una alarma frente a tiempo perdido. La alarma más frecuente no siempre es la más cara.
- **Series temporales y eventos**: marcar en el gráfico los cambios de programa y los mantenimientos ayuda a entender las causas.
- **Correlación frente a causalidad**.

## ✅ Tareas
1. **Vistas SQL** (`supabase/0X-vistas-kpi.sql`), siempre con `security_invoker = true`:
   - `v_kpi_celula_semana`: OEE y sus 3 factores, piezas, desviación del ciclo y energía por pieza, por célula y semana.
   - `v_alarmas_resumen`: número de alarmas, minutos perdidos, MTTR por célula y categoría.
   - `v_otd_cliente_mes`.
2. **Panel de línea** (`/protected`, solo ingeniería y mantenimiento):
   - **Tarjetas KPI**: OEE de la línea, disponibilidad, % NOK, OTD y energía por pieza, comparados con el periodo anterior.
   - **Estado de las 6 células** en un esquema de la línea, con un color por OEE (verde, amarillo o rojo).
   - **Gráficos** (como mínimo 5):
     - Evolución semanal del OEE por célula.
     - Desviación del ciclo de C-SOLD-02 con los mantenimientos marcados.
     - % NOK de C-VIS-01 con los cambios de programa marcados.
     - **Doble Pareto de alarmas**: por número y por minutos perdidos.
     - Paros por categoría y turno.
     - Energía por pieza por célula.
   - **Filtros** de fechas y célula. **Exportar a CSV**.
3. **Informe de insights** (README, apartado 4): responde **al menos 5 de las 8 preguntas** con la conclusión, el dato que la apoya y una recomendación técnica.

### Prompts sugeridos
```
Crea una vista SQL v_kpi_celula_semana con security_invoker = true que calcule por célula y semana
la disponibilidad, el rendimiento (usa tiempo_ciclo_objetivo_s de productos a través de
ordenes_produccion), la calidad, el OEE, la desviación media del ciclo y la energía por pieza,
con las fórmulas de AGENTS.md. Dame una consulta para comprobarla.
```
```
Crea un doble Pareto de alarmas con recharts: a la izquierda por número de alarmas y a la derecha
por minutos perdidos, por categoría, con la línea del % acumulado. Usa v_alarmas_resumen.
```
```
En el gráfico de desviación del ciclo de C-SOLD-02, dibuja líneas verticales en las fechas
de la tabla mantenimientos y de cambios_programa, con una etiqueta.
```

> 💡 **Pistas:** compara la desviación del ciclo de C-SOLD-02 con sus alarmas de robot entre marzo y junio. Mira la tabla `cambios_programa` cuando analices C-VIS-01 y C-ENS-01.

## 📦 Entregables
- [ ] Vistas SQL en `supabase/`
- [ ] Panel con KPI, estado de la línea, 5 o más gráficos, filtros y exportación
- [ ] Informe de insights (5 o más preguntas)
- [ ] Diario actualizado

## 📊 Rúbrica (12 puntos)
| Criterio | Insuficiente (0) | Suficiente (1,5) | Notable (2) | Excelente (3) |
|---|---|---|---|---|
| **Cálculo de KPI** | Erróneos | Algunos correctos | OEE, NOK, OTD y energía correctos | Además, MTBF/MTTR y desviación del ciclo en vistas seguras |
| **Visualización** | Sin gráficos | Poco adecuados | 5 o más adecuados | Además, eventos marcados en el tiempo y doble Pareto bien hecho |
| **Interactividad** | Estático | Un filtro | Fechas y célula | Además, exportación y estado de la línea en esquema |
| **Insights** | Sin conclusiones | Describe gráficos | 5 preguntas con datos | Además, recomendaciones técnicas razonadas y causalidad bien argumentada |
