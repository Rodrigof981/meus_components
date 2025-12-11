"use client";

import React from "react";

interface ModalAdicionarProps {
  aberto: boolean;
  onClose: () => void;
  estados: string[];
  cidades: string[];
  lojas: {
    nome: string;
    imagem: string;
    endereco: string;
  }[];
  estadoSelecionado: string;
  cidadeSelecionada: string;
  lojaSelecionada: string;
  setEstado: (v: string) => void;
  setCidade: (v: string) => void;
  setLoja: (v: string) => void;
  onConfirmar: () => void;
}

export default function ModalAdicionarConcessionaria({
  aberto,
  onClose,
  estados,
  cidades,
  lojas,
  estadoSelecionado,
  cidadeSelecionada,
  lojaSelecionada,
  setEstado,
  setCidade,
  setLoja,
  onConfirmar,
}: ModalAdicionarProps) {
  if (!aberto) return null;

  const loja = lojas.find((l) => l.nome === lojaSelecionada);

  return (
    <div className="fixed inset-0 bg-black/50 backdrop-blur-sm flex items-center justify-center z-[999] p-4">
      <div className="bg-white rounded-xl shadow-xl max-w-lg w-full p-6 relative">
        
        {/* Botão fechar */}
        <button
          onClick={onClose}
          className="absolute right-4 top-4 text-xl font-bold text-gray-700 hover:text-red-600 transition"
        >
          ×
        </button>

        <h2 className="text-xl font-semibold mb-4">
          Escolher concessionária favorita
        </h2>

        {/* Select Estado */}
        <select
          value={estadoSelecionado}
          onChange={(e) => setEstado(e.target.value)}
          className="w-full border border-gray-300 rounded-lg p-3 mb-3"
        >
          <option value="">Selecione um estado</option>
          {estados.map((e) => (
            <option key={e}>{e}</option>
          ))}
        </select>

        {/* Select Cidade */}
        <select
          value={cidadeSelecionada}
          onChange={(e) => setCidade(e.target.value)}
          disabled={!estadoSelecionado}
          className="w-full border border-gray-300 rounded-lg p-3 mb-3 disabled:bg-gray-200"
        >
          <option value="">Selecione uma cidade</option>
          {cidades.map((c) => (
            <option key={c}>{c}</option>
          ))}
        </select>

        {/* Select Loja */}
        <select
          value={lojaSelecionada}
          onChange={(e) => setLoja(e.target.value)}
          disabled={!cidadeSelecionada}
          className="w-full border border-gray-300 rounded-lg p-3 mb-3 disabled:bg-gray-200"
        >
          <option value="">Selecione uma loja</option>
          {lojas.map((l) => (
            <option key={l.nome}>{l.nome}</option>
          ))}
        </select>

        {/* Preview */}
        {loja && (
          <div className="w-full mt-2">
            <img
              src={loja.imagem}
              className="w-full h-48 object-cover rounded-lg"
            />

            <p className="text-center text-xs mt-2 font-semibold">
              <span className="font-bold">Endereço:</span> {loja.endereco}
            </p>
          </div>
        )}

        {/* Botão Favoritar */}
        <button
          onClick={onConfirmar}
          disabled={!lojaSelecionada}
          className="w-full mt-6 bg-red-600 text-white py-3 rounded-lg font-semibold hover:bg-red-700 transition disabled:bg-gray-300"
        >
          Favoritar
        </button>
      </div>
    </div>
  );
}
