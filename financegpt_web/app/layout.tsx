"use client";

import { ReactNode } from "react";
import "./globals.css";

export const metadata = {
  title: "FinanceGPT - Your AI Personal CPA",
  description: "AI-powered financial analysis and tax insights",
};

export default function RootLayout({
  children,
}: {
  children: ReactNode;
}) {
  return (
    <html lang="en">
      <body className="bg-slate-50">
        {children}
      </body>
    </html>
  );
}
