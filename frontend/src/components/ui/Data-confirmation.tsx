"use client";
import Accordion, { AccordionItem } from "@/components/ui/Technical-accordion";
import { FaCar, FaTachometerAlt, FaShieldAlt, FaWifi, FaRuler } from "react-icons/fa";

export default function Page() {
  const items: AccordionItem[] = [
    {
      id: "personalizacao",
      title: "Personalização",
      icon: <FaCar className="text-black w-4 h-4" />,
      content: (
        <div className="text-sm text-gray-700 space-y-1">
          <p><strong>Modelo:</strong> Corolla Altis Premium</p>
          <p><strong>Versão:</strong> Maio de 2025</p>
          <p><strong>Cor:</strong> Preto Eclipse</p>
        </div>
      ),
    },
    {
      id: "performance",
      title: "Performance",
      icon: <FaTachometerAlt className="text-black w-4 h-4" />,
      content: <p className="text-sm text-gray-700">Motor híbrido 1.8L com câmbio CVT.</p>,
    },
    {
      id: "seguranca",
      title: "Segurança",
      icon: <FaShieldAlt className="text-black w-4 h-4" />,
      content: <p className="text-sm text-gray-700">7 airbags, controle de estabilidade e tração.</p>,
    },
    {
      id: "tecnologia",
      title: "Tecnologia",
      icon: <FaWifi className="text-black w-4 h-4" />,
      content: <p className="text-sm text-gray-700">Central multimídia com Android Auto e Apple CarPlay.</p>,
    },
    {
      id: "design",
      title: "Design",
      icon: <FaRuler className="text-black w-4 h-4" />,
      content: <p className="text-sm text-gray-700">Acabamento premium e rodas de liga leve.</p>,
    },
  ];

  return (
    <main className="flex flex-col md:flex-row items-center justify-center gap-6 py-10 px-4 bg-white">
      <div className="text-center md:text-left">
        <h2 className="text-2xl font-bold mb-4 text-black">Ficha técnica</h2>
        <Accordion items={items} />
      </div>
    </main>
  );
}
