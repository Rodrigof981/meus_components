"use client";
import React, { useId } from "react";

interface CheckboxProps {
  checked: boolean;
  onChange: (checked: boolean) => void;
  label?: string;
  id?: string;
  className?: string;
}

export default function Checkbox({
  checked,
  onChange,
  label,
  id,
  className = "",
}: CheckboxProps) {
  const reactId = useId();
  const htmlId = id || `checkbox-${reactId}`;

  return (
    <div className={`flex items-center space-x-2 ${className}`}>
      {/* Caixinha do checkbox */}
      <div className="relative cursor-pointer">
        <input
          type="checkbox"
          id={htmlId}
          checked={checked}
          onChange={(e) => onChange(e.target.checked)}
          className="sr-only"
        />
        <label
          htmlFor={htmlId}
          className={`
            flex items-center justify-center w-5 h-5 border-2 rounded-none
            transition-all duration-200
            ${checked ? "bg-red-600 border-red-600" : "bg-gray-100 border-gray-300"}
            hover:border-red-500
            cursor-pointer
          `}
        >
          {checked && (
            <svg
              className="w-3 h-3 text-white"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path
                strokeLinecap="round"
                strokeLinejoin="round"
                strokeWidth={3}
                d="M5 13l4 4L19 7"
              />
            </svg>
          )}
        </label>
      </div>

      {/* Texto do label — sem cursor-pointer */}
      {label && (
        <span className="text-sm font-medium text-gray-700 select-none">
          {label}
        </span>
      )}
    </div>
  );
}
