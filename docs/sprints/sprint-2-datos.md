# Sprint 2 · Datos: consultar y registrar
**Semanas 4–5** · Bloque de evaluación: **Datos y analítica (8 de 20 %)**

## 🎯 Objetivo
Conectar la web con la base de datos: consultar células, órdenes y alarmas, y sustituir el Excel de producción por un **registro de turno digital**.

## 📚 Conceptos
- **Tabla, fila, columna, clave primaria y clave foránea**: `produccion_turnos.celula_id` apunta a `celulas.id`, igual que una variable del PLC apunta a una dirección de E/S.
- **Consulta (SELECT) e inserción (INSERT)**.
- **Del sensor a la base de datos**: en una planta real, estos datos llegarían del PLC o del SCADA por OPC UA o MQTT. Aquí se cargan desde CSV o se registran a mano.
- **Calidad del dato**: valores vacíos, coherencia y unidades.
- **Límite de 1 000 filas** por consulta en Supabase.

## ✅ Tareas
1. **Modelo de datos**: diagrama de las 9 tablas y sus relaciones (`docs/capturas/modelo-datos.png`). Explica 3 relaciones en el README.
2. Ejecutar `supabase/02-acceso-temporal-sprint2.sql`. Es temporal e inseguro: lee el aviso.
3. **Células** (`/protected/celulas`): tarjeta por célula con su robot, su control y su estado del último turno. Ficha de detalle con últimas alarmas, mantenimientos y cambios de programa.
4. **Órdenes de producción**: tabla paginada con filtros por estado, cliente y célula, y retrasadas resaltadas.
5. **Registro de alarmas**: tabla paginada con filtros por célula, categoría, severidad y fechas. Colores por severidad, como en un SCADA.
6. **Formulario de registro de turno** (`/protected/produccion`): fecha, turno, célula, operador, OP en curso de esa célula, minutos de paro, ciclos, piezas OK y NOK, tiempo de ciclo medio y energía. Validaciones: OK + NOK = ciclos, paro ≤ 450 minutos, la OP debe pertenecer a la célula.
7. **Formulario de alarma**: célula, código, severidad, duración y comentario del operador.
8. **Calidad del dato**: explica 3 rarezas de los datos en el README (por ejemplo, ¿por qué C-PAL-01 nunca tiene NOK? ¿Por qué hay células sin turno de noche?).

### Prompts sugeridos
```
En /protected/produccion crea una tabla del registro de alarmas con la célula (código)
y el operador (código). Paginación de 50 en el servidor, filtros por célula, categoría,
severidad y rango de fechas. Severidad Crítica en rojo, Paro en naranja y Aviso en amarillo.
```
```
Crea un formulario de registro de turno con estos campos: [...]. Valida en el servidor
que piezas_ok + piezas_nok = ciclos y que minutos_paro <= 450. Mensajes en español.
```

## 📦 Entregables
- [ ] Diagrama del modelo de datos y explicación
- [ ] Páginas de células, órdenes y alarmas con datos reales
- [ ] Formularios de turno y de alarma guardando en Supabase
- [ ] 3 rarezas de calidad del dato explicadas
- [ ] Diario actualizado

## 🏁 Terminado cuando…
Puedo abrir la ficha de C-SOLD-02, ver las alarmas de mayo y junio de 2026 y registrar un turno nuevo que aparece al momento.

## 📊 Rúbrica (8 puntos)
| Criterio | Insuficiente (0) | Suficiente (1) | Notable (1,5) | Excelente (2) |
|---|---|---|---|---|
| **Modelo de datos** | No hay diagrama | Incompleto | Completo con relaciones | Además, explicado con ejemplos de la línea |
| **Consulta de datos** | No muestra datos | Listados sin filtros | Listados y fichas con filtros | Paginación en servidor y estilo de SCADA claro |
| **Registro de datos** | No guarda | Guarda sin validar | Guarda con validaciones | Validación en servidor, mensajes claros y uso cómodo en tablet |
| **Calidad del dato** | No se trabaja | Detecta rarezas | Las explica | Explica su causa en el proceso real de la línea |
