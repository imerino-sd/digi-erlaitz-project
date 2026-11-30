# Guía de arranque (Sprint 0)

Sigue los pasos **en orden**. Al terminar tendrás tu web publicada en Internet, conectada a su base de datos y lista para trabajar con la IA. Tiempo estimado: 1–2 sesiones.

> ⚠️ **Regla de oro:** las claves (*keys*) son como las llaves de la nave. **Nunca** las pegues en el chat de la IA, en el código, en un correo ni en una captura de pantalla.

---

## Paso 1 · Cuentas

| Servicio | Para qué | Cómo |
|---|---|---|
| **GitHub** | Guardar el código y su historial | github.com → *Sign up*. Usa tu correo del centro |
| **GitHub Education** | Copilot y Codespaces gratis | education.github.com → *Students* → verifica tu condición de estudiante (puede tardar unos días: hazlo el primer día) |
| **Supabase** | Base de datos e inicio de sesión | supabase.com → *Start your project* → *Continue with GitHub* |
| **Vercel** | Publicar la web | vercel.com → *Sign up* → plan **Hobby** → *Continue with GitHub* |
| **Google AI Studio** | Clave de la IA (Gemini) | aistudio.google.com → *Get API key* (solo en el Sprint 5) |

## Paso 2 · Crear tu copia del proyecto (fork)

1. Abre el repositorio del proyecto que te pase el profesor.
2. Pulsa **Fork** (arriba a la derecha) → *Repository name*: `erlaitz-celulas40-tunombre` → **Create fork**.
3. Pasa al profesor el enlace de tu fork por el aula virtual.

> 🔓 Tu fork es **público**: cualquiera puede ver tu código. Por eso es todavía más importante no subir nunca claves ni contraseñas.
>
> 🔄 Si el profesor actualiza el proyecto original (por ejemplo, una ficha de sprint corregida), verás el aviso *«This branch is X commits behind»*. Pulsa **Sync fork → Update branch** para recibir los cambios.

## Paso 3 · Crear el proyecto en Supabase y cargar los datos

1. En Supabase: **New project**. Nombre `erlaitz`, región **Europe (Frankfurt o París)**. Guarda la contraseña de la base de datos en un sitio seguro (no en el repositorio).
2. **SQL Editor** → pega todo el contenido de `supabase/01-esquema.sql` → **Run**.
3. Importa los CSV de la carpeta `datos/`: **Table Editor** → elige la tabla → **Insert → Import data from CSV**. **Respeta este orden** (por las relaciones entre tablas):
   `celulas` → `clientes` → `productos` → `operarios` → `ordenes_produccion` → `produccion_turnos` → `alarmas` → `mantenimientos` → `cambios_programa`
4. Vuelve al **SQL Editor** y ejecuta el bloque *Ajustar secuencias* del final de `01-esquema.sql`, quitando los `--` del principio de cada línea.
5. Comprueba que el número de filas coincide con la tabla de `docs/empresa-erlaitz.md`.

## Paso 4 · Publicar la web en Vercel

1. En Vercel: **Add New → Project** → importa tu repositorio `erlaitz-celulas40-...`.
2. Antes de pulsar *Deploy*, abre **Environment Variables** y añade estas dos variables. Las encontrarás en Supabase, en el botón **Connect** o en *Project Settings → API Keys*:

   | Nombre | Valor |
   |---|---|
   | `NEXT_PUBLIC_SUPABASE_URL` | La *Project URL* (`https://xxxx.supabase.co`) |
   | `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY` | La clave **publishable** (o *anon*). **NUNCA la `secret`/`service_role`** |

3. Pulsa **Deploy**. Cuando termine tendrás tu URL pública (`https://erlaitz-celulas40-....vercel.app`).
4. En Supabase → **Authentication → URL Configuration** → pon tu URL de Vercel en *Site URL*. Así funcionan los correos de confirmación.

## Paso 5 · Abrir el entorno de trabajo (Codespaces)

1. En tu repositorio de GitHub: **Code → Codespaces → Create codespace on main**. Se abre un VS Code en el navegador y se instala todo solo (unos 2–3 minutos).
2. Se habrá creado el archivo `.env.local`. Ábrelo y pon los **mismos valores** del paso 4. Este archivo **no se sube** a GitHub.
3. En la terminal (abajo) escribe:

   ```bash
   npm run dev
   ```

   Se abrirá la vista previa de tu web. Cada cambio que haga la IA se verá aquí al momento.
4. Abre el chat de **Copilot** (icono de Copilot arriba) y selecciona el modo **Agent**. Prueba esto: *«Lee AGENTS.md y docs/empresa-erlaitz.md y explícame en 5 líneas qué vamos a construir»*.

> 💡 Los Codespaces se paran solos tras 30 minutos sin uso y se conservan. Para retomar: *Code → Codespaces →* el tuyo. Tienes horas gratis limitadas al mes: **detén el codespace al acabar la clase**.

## Paso 6 · Tu primer ciclo completo

1. Pide a Copilot: *«Cambia el texto de la portada para que el subtítulo diga "Bienvenido a la planta robotizada de [tu nombre]"»*.
2. Compruébalo en la vista previa.
3. Guarda el cambio en GitHub: en el panel **Source Control** (icono de ramas), escribe el mensaje `feat: personalizo la portada` → **Commit** → **Sync changes**.
4. Espera 1–2 minutos y abre tu URL de Vercel: **¡el cambio ya está publicado!**

Este es el ciclo de trabajo de todo el trimestre:

```
pedir a la IA → comprobar en local → commit + sync → Vercel publica solo
```

## Si algo falla

| Síntoma | Causa probable |
|---|---|
| La web avisa de que faltan variables de entorno | Variables mal puestas en Vercel o en `.env.local`. Revisa los nombres letra a letra y vuelve a desplegar (*Deployments → Redeploy*) |
| Error al importar un CSV | No has respetado el orden de importación, o la tabla ya tenía datos |
| El registro no envía el correo, o el enlace lleva a `localhost` | Revisa la *Site URL* del paso 3 de Supabase |
| Vercel marca el despliegue en rojo | Abre el despliegue → **Build Logs**, copia el error y pégaselo a Copilot |
