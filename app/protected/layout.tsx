import { SiteFooter } from "@/components/site-footer";
import { SiteHeader } from "@/components/site-header";

// Todo lo que esté dentro de /protected exige haber iniciado sesión
// (lo controla proxy.ts + lib/supabase/proxy.ts).
export default function ProtectedLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <main className="min-h-screen flex flex-col items-center">
      <SiteHeader />
      <div className="flex-1 w-full max-w-5xl flex flex-col gap-10 p-5">
        {children}
      </div>
      <SiteFooter />
    </main>
  );
}
