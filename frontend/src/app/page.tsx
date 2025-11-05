"use client";
import React, { useState } from "react";
import Checkbox from "@/components/ui/Data-confirmation";


export default function LoginPage() {
  const [stayLogged, setStayLogged] = useState(false);

  return (
    <div className="flex flex-col items-center justify-center min-h-screen gap-6 bg-gray-50 p-4">
      {/* Checkbox */}
      <Checkbox
        checked={stayLogged}
        onChange={setStayLogged}
        label="Continuar conectado(a)"
      />
    </div>
  );
}

