import type { Metadata } from "next";
import type { ReactNode } from "react";

export const metadata: Metadata = {
  title: "ConnectionCyberOS",
  description: "Connection Developer Platform — engenharia, DevOps, governanca e operacoes do ecossistema ConnectionCyber.",
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="pt-BR">
      <body>{children}</body>
    </html>
  );
}
