# Evaluación del proyecto ERLAITZ Células 4.0

## Resumen de pesos

| Bloque | Peso | Dónde se evalúa |
|---|---|---|
| Web funcional y desplegada | **15 %** | [Sprint 1](sprints/sprint-1-esqueleto.md) (15 puntos) |
| Datos y analítica | **20 %** | [Sprint 2](sprints/sprint-2-datos.md) (8 puntos) + [Sprint 4](sprints/sprint-4-analitica.md) (12 puntos) |
| Seguridad | **20 %** | [Sprint 3](sprints/sprint-3-seguridad.md) (20 puntos) |
| Inteligencia artificial | **20 %** | [Sprint 5](sprints/sprint-5-ia.md) (20 puntos) |
| Proceso | **15 %** | Continua, durante todo el trimestre (rúbrica de abajo) |
| Presentación y defensa | **10 %** | [Cierre](sprints/sprint-6-cierre.md) (10 puntos) |
| **Total** | **100 puntos** | Nota = puntos / 10 |

## Calendario orientativo

| Semana | Sprint | Entrega |
|---|---|---|
| 1 | 0 · Arranque | URL y ficha de proyecto |
| 2–3 | 1 · Esqueleto | Web navegable en español |
| 4–5 | 2 · Datos | Consultas y formularios |
| 6–7 | 3 · Seguridad | Roles, RLS y auditoría cruzada |
| 8–9 | 4 · Analítica | Panel e insights |
| 10–11 | 5 · IA | Clasificador, asistente y ficha ética |
| 12 | Cierre | Release v1.0 y defensa |

Cada sprint se entrega **el último día de su última semana**: el profesor revisa el repositorio y la URL en ese momento. Los commits posteriores mejoran el proyecto, pero no la nota del sprint, salvo las correcciones de la auditoría.

## Rúbrica de proceso (15 puntos)

| Criterio | Insuficiente (0–1) | Suficiente (2) | Notable (3) | Excelente (4–5) |
|---|---|---|---|---|
| **Diario de prompts** | Vacío o hecho al final | Entradas irregulares | Una entrada por sesión con prompts y problemas | Reflexivo: se ve cómo mejora su forma de pedir y lo que aprende |
| **Uso de Git** | Pocos commits o todo en uno | Commits sin descripción útil | Commits frecuentes y descriptivos | Historial limpio que cuenta la historia del proyecto; release `v1.0` |
| **Documentación** | README sin tocar | README parcial | README completo | README claro y con capturas, útil para alguien externo |

## Condiciones

- **Autoría:** el código lo genera la IA, pero **el proyecto es tuyo**. Si en la defensa no sabes explicar partes fundamentales de tu web, la nota de esos bloques puede reducirse.
- **Seguridad:** dejar una clave secreta expuesta en el repositorio supone un máximo de 2/4 en el criterio «Secretos» del Sprint 3, aunque se corrija después. Hay que **rotarla** (crear una nueva y borrar la antigua).
- **Auditoría cruzada:** es obligatorio hacerla de forma ética (ver la checklist).
