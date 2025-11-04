"use client";
import React, { useState } from "react";
import Button from "@/components/ui/Button";

export default function LoginPage() {
  const [stayLogged, setStayLogged] = useState(false);

  return (
    <div className="flex flex-col items-center justify-center h-screen gap-6">
       <Button cor="vermelho">Entrar</Button>
    </div>
  );
}
