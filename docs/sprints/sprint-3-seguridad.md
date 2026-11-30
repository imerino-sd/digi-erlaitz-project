# Sprint 3 · Seguridad: roles, RLS, trazabilidad y ciberseguridad OT
**Semanas 6–7** · Bloque de evaluación: **Seguridad (20 %)**

## 🎯 Objetivo
Que cada persona vea **solo lo que le corresponde**, que quede **registro de quién cambia qué** y que la plataforma cumpla el RGPD. Además, analizar la **ciberseguridad industrial** de la planta y auditar la web de un compañero.

## 📚 Conceptos
- **Autenticación y autorización**. **Mínimo privilegio**.
- **RLS**: reglas en la base de datos que filtran filas según el usuario. Ocultar un botón no es seguridad.
- **Secretos**: clave *publishable* (pública) frente a *secret/service_role* y la clave de Gemini (privadas).
- **Trazabilidad**: registro de auditoría inalterable, como el *audit trail* de un SCADA.
- **Ciberseguridad OT**: modelo Purdue / ISA-95, IEC 62443 (zonas y conductos), segmentación IT/OT, contraseñas por defecto y medios extraíbles.
- **RGPD**: datos personales de operadores y datos de rendimiento individual.

## 🧪 Experimento inicial (15 min)
Regístrate con un usuario nuevo y entra en las alarmas y en las órdenes. ¿Ves todo, incluidos los pedidos de todos los clientes, los costes y los datos de los operadores? Imagina que ese usuario es un comprador de Südring. Apunta en el diario qué se filtraría.

## ✅ Tareas
**Semana 6: proteger**
1. **Tabla `perfiles`** con `rol` (`pendiente`, `ingenieria`, `mantenimiento`, `operador`, `cliente`), `operario_id` y `cliente_id`. Un usuario nuevo empieza como `pendiente`, sin acceso.
2. **Políticas RLS por rol** según la tabla del [dosier](../empresa-erlaitz.md#4-roles-de-la-plataforma):
   - Cliente → solo sus OP, sin costes, alarmas ni personas.
   - Operador → solo su producción y sus alarmas, y solo puede registrar a su nombre.
   - Mantenimiento → producción, alarmas y mantenimientos.
   - Ingeniería → todo.
3. **Borrar las políticas `TEMPORAL`**.
4. **Registro de auditoría**: tabla `registro_auditoria` y *triggers* que guarden quién cambia `cambios_programa`, `mantenimientos` y los roles de `perfiles`. Solo ingeniería lo lee y nadie lo puede borrar. Página para consultarlo.
5. **Menú según el rol** y página **«Mis pedidos»** para clientes.
6. **4 usuarios de prueba**, uno por rol: Hugo (OP-02) como operador `operario_id = 2` y Südring como cliente `cliente_id = 4`.
7. **Cabeceras de seguridad** en `next.config.ts`, **páginas legales** y **secret scanning** en GitHub.
8. **Página «Ciberseguridad OT»**: esquema de la red de ERLAITZ por niveles, propuesta de zonas y conductos, y los riesgos del dosier con sus medidas (apartado OT de la checklist).

**Semana 7: auditar**

9. **Auditoría propia y cruzada** con la [checklist de seguridad](../checklist-seguridad.md). Corrige los hallazgos indicando el commit de cada corrección.

### Prompts sugeridos
```
Genera el SQL (lo guardaré en supabase/03-roles.sql) para: tabla perfiles enlazada a auth.users
con rol, operario_id y cliente_id; trigger que cree el perfil con rol 'pendiente'; y funciones
auxiliares para consultar mi rol sin provocar recursión en las políticas. Explica cada bloque.
```
```
Necesito un registro de auditoría: una tabla registro_auditoria y un trigger que guarde
(usuario, tabla, acción y datos) cada vez que se inserte, modifique o borre una fila en
cambios_programa o mantenimientos. Solo el rol ingenieria puede leerla y nadie puede borrarla.
Explícame por qué el trigger necesita security definer.
```
```
Ayúdame a dibujar en la página /protected/ciberseguridad un esquema de la red de ERLAITZ por
niveles (Purdue): nivel 0-1 robots y PLC, nivel 2 HMI y SCADA, nivel 3 MES, nivel 4 oficinas
y nube. Marca las zonas y los cortafuegos que propongo: [...].
```

## 📦 Entregables
- [ ] SQL de roles, políticas y auditoría guardado en `supabase/`
- [ ] Políticas temporales borradas
- [ ] 4 usuarios de prueba funcionando
- [ ] Registro de auditoría funcionando (captura de un cambio registrado)
- [ ] Página de ciberseguridad OT
- [ ] Páginas legales
- [ ] Checklist (propia y cruzada) e informe de auditoría con correcciones
- [ ] README: apartado 5

## 🏁 Terminado cuando…
Entrando como Südring, ni la web ni la API devuelven datos ajenos. Un usuario nuevo no ve nada. Si ingeniería registra un cambio de programa, aparece en el registro de auditoría y nadie puede borrarlo.

## 📊 Rúbrica (20 puntos)
| Criterio | Insuficiente (0–1) | Suficiente (2) | Notable (3) | Excelente (4) |
|---|---|---|---|---|
| **Autenticación y roles** | Sin roles | Roles con fallos | 4 roles funcionando | Además, mínimo privilegio y sin autoasignación de rol |
| **RLS** | Desactivado o temporales activos | Algunas tablas | Todas las tablas correctas | Además, cliente sin costes mediante función o vista segura, con evidencias |
| **Trazabilidad y secretos** | Claves expuestas | Claves fuera del código | Además, registro de auditoría funcionando | Además, auditoría inalterable, cabeceras y secret scanning |
| **Ciberseguridad OT y RGPD** | No se trabaja | Genérico | Esquema por niveles y riesgos con medidas | Además, zonas y conductos bien razonados y privacidad adaptada a ERLAITZ |
| **Auditoría** | No realizada | Incompleta | Propia y cruzada completas | Además, hallazgos corregidos con referencia al commit |
