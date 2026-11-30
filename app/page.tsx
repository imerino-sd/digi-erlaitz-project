import { SiteFooter } from "@/components/site-footer";
import { SiteHeader } from "@/components/site-header";
import Link from "next/link";

// PORTADA PROVISIONAL – Sprint 1: sustituidla por vuestra propia portada.
export default function Home() {
  return (
    <main className="min-h-screen flex flex-col items-center">
      <SiteHeader />
      <section className="flex-1 w-full max-w-5xl flex flex-col gap-6 justify-center p-5">
        <p className="text-sm uppercase tracking-widest text-muted-foreground">
          Componentes robotizados para automoción
        </p>
        <h1 className="text-4xl font-bold">ERLAITZ Células 4.0</h1>
        <p className="max-w-2xl text-lg text-muted-foreground">
          Plataforma digital para analizar la producción, las alarmas y el
          mantenimiento de la línea robotizada, con analítica de datos e
          inteligencia artificial.
        </p>
        <div className="flex gap-3">
          <Link
            href="/protected"
            className="rounded-md bg-primary px-4 py-2 text-primary-foreground"
          >
            Entrar al panel
          </Link>
        </div>
        <p className="text-xs text-muted-foreground">
          Página provisional de la plantilla de clase.
        </p>
      </section>
      <SiteFooter />
    </main>
  );
}
