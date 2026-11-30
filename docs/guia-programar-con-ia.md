# Cómo programar con IA sin saber programar

La IA escribe el código; **tú eres el jefe de producción del proyecto**. Decides qué se hace, compruebas que se ha hecho bien y documentas el proceso.

## Las 7 reglas

1. **Una cosa cada vez.** «Haz el panel completo» sale mal. «Añade una tarjeta con el OEE medio de la planta» sale bien.
2. **Da contexto.** Di en qué página, para qué rol y con qué tabla y columnas trabajas.
3. **Pide el plan antes del código** en las tareas grandes: *«Antes de tocar nada, dime qué archivos vas a crear o cambiar»*.
4. **Comprueba siempre** en la vista previa antes de seguir. Si no lo has visto funcionar, no está hecho.
5. **Commit después de cada cosa que funcione.** Es tu «punto de guardado»: si la IA lo rompe todo después, puedes volver atrás.
6. **Ante un error, pega el mensaje exacto**, no «no funciona».
7. **Pregunta lo que no entiendas:** *«Explícame qué hace este archivo como si fuera un operario»*. En la defensa te lo preguntarán a ti.

## Plantilla de prompt

```
Contexto: [página / rol / tabla]
Quiero: [qué debe pasar, desde el punto de vista del usuario]
Condiciones: [quién puede verlo, formato, móvil, etc.]
Cuando acabes: dime cómo comprobarlo y propón el mensaje de commit.
```

**Ejemplo:**

```
Contexto: página /protected/ordenes, rol dirección, tabla ordenes_fabricacion.
Quiero: una tabla con las OF (código, pieza, cliente, cantidad, fecha prevista, estado),
con un filtro por estado y las OF retrasadas resaltadas en rojo.
Condiciones: paginada de 25 en 25, en español y que se vea bien en móvil.
Cuando acabes: dime cómo comprobarlo y propón el mensaje de commit.
```

## Dónde mirar cuando algo falla

| Dónde | Qué ves | Cómo abrirlo |
|---|---|---|
| **Terminal del Codespace** | Errores al compilar o en el servidor | Panel inferior, donde ejecutaste `npm run dev` |
| **Consola del navegador** | Errores de la página | `F12` → pestaña *Console* |
| **Vercel → Deployments → Build Logs** | Por qué falla la publicación | Despliegue en rojo → *Build Logs* |
| **Vercel → Logs** | Errores de la web ya publicada (p. ej. la IA) | Proyecto → *Logs* |
| **Supabase → Logs / Table Editor** | Errores de base de datos, datos que no se guardan | Menú lateral de Supabase |

Prompt para depurar:

```
Al hacer [acción] en [página] pasa [lo que pasa] en lugar de [lo esperado].
Este es el error exacto: [pegar error]
Explícame la causa en una frase antes de arreglarlo.
```

## Volver atrás cuando la IA lo ha roto todo

- **Si no has hecho commit:** en *Source Control*, botón ↩️ *Discard changes* sobre los archivos.
- **Si ya hiciste commit:** pide a Copilot *«Quiero volver al estado del commit "[mensaje]". Explícame cómo hacerlo de forma segura»*.

## Lo que NUNCA debes hacer

- ❌ Pegar claves en el chat o en el código.
- ❌ Aceptar cambios que no entiendes en archivos de seguridad (`proxy.ts`, `lib/supabase/*`, políticas SQL) sin pedir explicación.
- ❌ Desactivar RLS «para que funcione».
- ❌ Pedir «hazlo todo» y hacer commit sin probar.
