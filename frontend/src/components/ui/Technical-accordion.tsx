"use client";

import React, { useState, useRef, useEffect } from "react";
import { FiChevronDown } from "react-icons/fi";

export type AccordionItem = {
  id: string;
  title: string;
  icon: React.ReactNode;
  content: React.ReactNode;
};

interface AccordionProps {
  items: AccordionItem[];
}

const Accordion: React.FC<AccordionProps> = ({ items }) => {
  const [openItems, setOpenItems] = useState<string[]>([]);
  const contentRefs = useRef<Record<string, HTMLDivElement | null>>({});

  const toggleItem = (id: string) => {
    setOpenItems((prev) =>
      prev.includes(id) ? prev.filter((it) => it !== id) : [...prev, id]
    );
  };

  const setContentRef =
    (id: string) =>
    (el: HTMLDivElement | null): void => {
      contentRefs.current[id] = el;
    };

  useEffect(() => {
    const handleResize = () => {
      Object.values(contentRefs.current).forEach((el) => {
        if (!el) return;
        el.style.willChange = "height";
        setTimeout(() => {
          try {
            el.style.willChange = "";
          } catch {}
        }, 300);
      });
    };
    window.addEventListener("resize", handleResize);
    return () => window.removeEventListener("resize", handleResize);
  }, []);

  return (
    <div className="w-full max-w-xs bg-gray-100 rounded-sm shadow-md border border-gray-200 mx-auto overflow-hidden">
      {items.map((item, index) => {
        const isOpen = openItems.includes(item.id);

        return (
          <div key={item.id} className="border-b-2 border-gray-300">
            {/* Cabeçalho do item */}
            <button
              onClick={() => toggleItem(item.id)}
              className="flex justify-between items-center w-full px-5 py-4 text-left bg-gray-100 hover:bg-gray-200 transition-colors"
              aria-expanded={isOpen}
              aria-controls={`acc-content-${item.id}`}
            >
              <div className="flex items-center space-x-3">
                {item.icon}
                <span className="font-semibold text-black text-base">{item.title}</span>
              </div>
              <FiChevronDown
                className={`w-5 h-5 text-gray-600 transform transition-transform duration-300 ${
                  isOpen ? "rotate-180" : ""
                }`}
              />
            </button>

            {/* Conteúdo */}
            <div
              id={`acc-content-${item.id}`}
              ref={setContentRef(item.id)}
              className={`overflow-hidden bg-bg-gray-100 transition-[max-height,opacity] duration-300 ease-in-out ${
                isOpen ? "max-h-[800px] opacity-100 border-t border-gray-300" : "max-h-0 opacity-0"
              }`}
            >
              <div className="px-5 py-3 text-gray-700 text-sm">{item.content}</div>
            </div>
          </div>
        );
      })}
    </div>
  );
};

export default Accordion;
