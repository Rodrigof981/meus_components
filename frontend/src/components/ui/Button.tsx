"use client";
import React from "react";

interface ButtonProps {
  children: React.ReactNode;
  onClick?: () => void;
  tipo?: "button" | "submit" | "reset";
  cor?: "vermelho" | "cinza";
  className?: string;
}

const Button: React.FC<ButtonProps> = ({
  children,
  onClick,
  tipo = "button",
  cor = "vermelho",
  className = "",
}) => {
  const cores = {
    vermelho: "bg-[#d32f2f] hover:bg-[#555555] text-white",
    cinza: "bg-[#555555] hover:bg-[#d32f2f] text-white",
  };

  return (
    <button
      type={tipo}
      onClick={onClick}
      className={`cursor-pointer px-8 py-2 rounded-lg font-semibold transition-colors duration-200 ${cores[cor]} ${className}`}
    >
      {children}
    </button>
  );
};

export default Button;

