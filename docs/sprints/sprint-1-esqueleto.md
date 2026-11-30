# Sprint 1 · Esqueleto, identidad y despliegue
**Semanas 2–3** · Bloque de evaluación: **Web funcional y desplegada (15 %)**

## 🎯 Objetivo
Convertir la plantilla en la web de ERLAITZ: identidad visual, todo en español, estructura de páginas y navegación, aunque las páginas todavía estén vacías.

## 📚 Conceptos
- **Ruta y página**: cada carpeta de `app/` es una dirección de la web (`app/protected/celulas/page.tsx` → `/protected/celulas`).
- **Componente**: pieza reutilizable de la interfaz. Es como un bloque de función (FB) que se instancia varias veces con distintos datos.
- **Arquitectura cliente-servidor**: navegador → Vercel (Next.js) → Supabase. Compárala con HMI → PLC → periferia.
- **Zona pública y zona privada**.

## ✅ Tareas
1. **Identidad visual** de ERLAITZ: colores, logotipo sencillo y estilo de HMI moderno.
2. **Traducir al español** las pantallas de inicio de sesión, registro y contraseña (`app/auth/…`, `components/*-form.tsx`).
3. **Portada pública** (`/`): quiénes somos, la línea robotizada (tabla de células), clientes y sector, y un botón «Acceso a planta».
4. **Zona privada** con menú y páginas vacías:
   - `/protected` → Panel de línea
   - `/protected/celulas` → Células
   - `/protected/produccion` → Producción y alarmas
   - `/protected/mantenimiento` → Mantenimiento
   - `/protected/asistente` → Asistente IA
   - `/protected/ciberseguridad` → Ciberseguridad OT
5. **Pie** con enlaces a `/legal/aviso-legal`, `/legal/privacidad` y `/legal/cookies` (páginas vacías por ahora).
6. **Diseño adaptable** a tablet y móvil.
7. **README**: apartados 1 y 3, con un esquema de arquitectura comparado con una arquitectura de automatización.

### Prompts sugeridos
```
Traduce al español todos los textos de las páginas de app/auth y de los formularios
de login, registro y contraseña. No cambies la lógica.
```
```
Crea la portada pública de ERLAITZ con la información de docs/empresa-erlaitz.md: cabecera,
"Quiénes somos" y una tabla de las 6 células con iconos según el tipo. Estilo de HMI moderno,
colores [los tuyos], adaptable a tablet.
```
```
Crea un menú lateral para /protected con estas páginas: [lista]. Cada página vacía con su
título. El menú debe marcar la página activa y plegarse en el móvil.
```

## 📦 Entregables
- [ ] URL pública con la portada y la zona privada navegable
- [ ] Todo en español
- [ ] README: apartados 1 y 3
- [ ] Al menos 6 commits descriptivos
- [ ] Diario actualizado

## 📊 Rúbrica (15 puntos)
| Criterio | Insuficiente (0–1) | Suficiente (2) | Notable (2,5) | Excelente (3) |
|---|---|---|---|---|
| **Despliegue** | No hay URL o falla | Publicada con errores menores | Publicada y estable | Estable, sin errores en consola y con despliegues frecuentes |
| **Identidad y portada** | Plantilla sin cambios | Textos cambiados | Identidad coherente y portada completa | Diseño profesional, coherente con una planta robotizada |
| **Español y usabilidad** | Mezcla de idiomas | Casi todo traducido | Todo traducido y navegación clara | Además, mensajes de error útiles y página activa marcada |
| **Estructura** | Faltan secciones | Secciones sin menú | Menú completo en la zona privada | Además, rutas limpias y pie con enlaces legales |
| **Arquitectura** | No se explica | Esquema básico | Esquema correcto | Además, comparación clara con la arquitectura de automatización |
