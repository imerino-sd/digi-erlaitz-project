# ERLAITZ Células 4.0

> Plataforma web de gestión de una línea robotizada para **ERLAITZ Componentes S.L.** (empresa ficticia)
> Proyecto de **Digitalización aplicada a los sectores productivos** · 2ª evaluación

| | |
|---|---|
| **Autor/a** | _Nombre y apellidos_ |
| **Web publicada** | _https://....vercel.app_ |
| **Usuarios de prueba** | _Ver la entrega en el aula virtual (nunca pongas contraseñas aquí)_ |

---

## 1. Qué es
_En 3–4 líneas: qué problema de ERLAITZ resuelve tu plataforma y para quién._

## 2. Funcionalidades
_Marca lo que está terminado y añade capturas en `docs/capturas/`._

- [ ] Portada e identidad visual
- [ ] Inicio de sesión y roles (ingeniería, mantenimiento, operador, cliente)
- [ ] Células, órdenes de producción y registro de alarmas
- [ ] Registro de turno y de alarmas
- [ ] Panel de línea (OEE, NOK, OTD, energía, MTBF/MTTR)
- [ ] Registro de auditoría
- [ ] Página de ciberseguridad OT
- [ ] Clasificador de alarmas con IA
- [ ] Detector de anomalías del tiempo de ciclo
- [ ] Asistente «Pregunta a la línea»
- [ ] Aviso legal, privacidad y cookies

## 3. Arquitectura
_Dibuja (puede ser una imagen) quién habla con quién: navegador, Vercel (Next.js), Supabase (base de datos + Auth) y Gemini (IA). Indica dónde están guardadas las claves._

## 4. Datos y analítica
_Tablas usadas, KPI calculados y las 3 conclusiones de negocio más importantes que has descubierto._

## 5. Seguridad
_Roles, políticas RLS, registro de auditoría, gestión de secretos, ciberseguridad OT y resumen de la auditoría (enlace a `docs/checklist-seguridad.md`)._

## 6. Inteligencia artificial
_Qué hace la IA, qué modelo se usa, qué datos se le envían y cuáles no, el system prompt, la precisión medida y la clasificación de riesgo según el AI Act._

## 7. Proceso
- Diario de prompts (Excel): [`docs/diario-de-prompts.xlsx`](docs/diario-de-prompts.xlsx)
- Fichas de sprint: [`docs/sprints/`](docs/sprints/)

## 8. Tecnologías
Next.js · TypeScript · Tailwind CSS · shadcn/ui · Supabase · Vercel · Recharts · Vercel AI SDK · Google Gemini · GitHub Copilot

---
<sub>Plantilla basada en el *Next.js + Supabase Starter* (MIT). Para la puesta en marcha, consulta [`docs/00-guia-de-arranque.md`](docs/00-guia-de-arranque.md).</sub>
