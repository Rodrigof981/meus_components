'use client';

import React, { useRef, useState } from 'react';
import { ChevronLeft, ChevronRight, Plus, X, MapPin, Heart } from 'lucide-react';
import Image from 'next/image';

interface Dealership {
  id: number;
  img: string;
  title: string;
  endereco: string;
}

const todasConcessionarias = [
  { id: 101, estado: "São Paulo", cidade: "Sorocaba", nome: "Ramires", img: "/images/concessionarias/ramires.png", endereco: "Avenida Darci Carvalho Dafferner, 301 - Alto da Boa Vista - Sorocaba-SP" },
  { id: 102, estado: "São Paulo", cidade: "Barueri", nome: "T-Drive Alphaville", img: "/images/concessionarias/t-drive.png", endereco: "Alameda Rio Negro, 111 - Alphaville - Barueri-SP" },
 
];

export default function ConcessionariasCarousel() {
  const scrollRef = useRef<HTMLDivElement>(null);
  const [dealerships, setDealerships] = useState<Dealership[]>([
    { id: 1, img: "/images/concessionarias/ramires.png", title: "Ramires - Sorocaba (SP)", endereco: "Av. Darci Carvalho, 301" },
    { id: 2, img: "/images/concessionarias/t-drive.png", title: "T-Drive Alphaville - Barueri (SP)", endereco: "Al. Rio Negro, 111" },
  ]);

  // Modal de adicionar
  const [modalOpen, setModalOpen] = useState(false);
  const [selectedEstado, setSelectedEstado] = useState("São Paulo");
  const [selectedCidade, setSelectedCidade] = useState("Sorocaba");
  const [selectedConcessionaria, setSelectedConcessionaria] = useState(todasConcessionarias[0]);

  // Modal de imagem grande
  const [imageModalOpen, setImageModalOpen] = useState(false);
  const [selectedImage, setSelectedImage] = useState('');
  const [selectedTitle, setSelectedTitle] = useState('');
  const [selectedEndereco, setSelectedEndereco] = useState('');

  const openImageModal = (img: string, title: string, endereco: string) => {
    setSelectedImage(img);
    setSelectedTitle(title);
    setSelectedEndereco(endereco);
    setImageModalOpen(true);
    document.body.style.overflow = 'hidden';
  };

  const closeImageModal = () => {
    setImageModalOpen(false);
    setSelectedImage('');
    setSelectedTitle('');
    setSelectedEndereco('');
    document.body.style.overflow = 'auto';
  };

  const openAddModal = () => setModalOpen(true);
  const closeAddModal = () => setModalOpen(false);

  const handleFavoritar = () => {
    const jaExiste = dealerships.some(d => d.title.includes(selectedConcessionaria.nome));
    if (jaExiste) {
      alert("Esta concessionária já está nos favoritos!");
      return;
    }

    const nova = {
      id: Date.now(),
      img: selectedConcessionaria.img,
      title: `${selectedConcessionaria.nome} - ${selectedConcessionaria.cidade} (SP)`,
      endereco: selectedConcessionaria.endereco,
    };
    setDealerships(prev => [...prev, nova]);
    closeAddModal();

    setTimeout(() => {
      scrollRef.current?.scrollTo({ left: scrollRef.current.scrollWidth, behavior: 'smooth' });
    }, 100);
  };

  const removeFavorite = (e: React.MouseEvent, id: number) => {
    e.stopPropagation();
    setDealerships(prev => prev.filter(d => d.id !== id));
  };

  const cidades = [...new Set(todasConcessionarias.filter(c => c.estado === selectedEstado).map(c => c.cidade))];
  const concessionariasFiltradas = todasConcessionarias.filter(c => c.cidade === selectedCidade);

  React.useEffect(() => {
    if (concessionariasFiltradas.length > 0) {
      setSelectedConcessionaria(concessionariasFiltradas[0]);
    }
  }, [selectedCidade]);

  return (
    <>
      <div className="relative max-w-7xl mx-auto px-6">
        {/* Setas */}
        <button onClick={() => scrollRef.current?.scrollBy({ left: -380, behavior: 'smooth' })}
          className="absolute left-0 top-1/2 -translate-y-1/2 z-10 bg-white rounded-full shadow-lg p-3 hover:scale-110 transition">
          <ChevronLeft className="w-6 h-6 text-gray-700" />
        </button>
        <button onClick={() => scrollRef.current?.scrollBy({ left: 380, behavior: 'smooth' })}
          className="absolute right-0 top-1/2 -translate-y-1/2 z-10 bg-white rounded-full shadow-lg p-3 hover:scale-110 transition">
          <ChevronRight className="w-6 h-6 text-gray-700" />
        </button>

        {/* Carrossel */}
        <div ref={scrollRef} className="flex overflow-x-auto scrollbar-hide scroll-smooth gap-6 py-4"
          style={{ scrollbarWidth: 'none', msOverflowStyle: 'none' }}>
          {dealerships.map((item) => (
            <div key={item.id} className="flex-none w-80 group relative">
              {/* Card sem hover scale */}
              <div
                onClick={() => openImageModal(item.img, item.title, item.endereco)}
                className="bg-white rounded-sm shadow-md overflow-hidden cursor-zoom-in"
              >
                <img src={item.img} alt={item.title} className="w-full h-48 object-cover" />
                <div className="absolute inset-0 bg-gradient-to-t from-black/70 via-transparent to-transparent" />
                <div className="absolute bottom-4 left-4">
                  <h3 className="text-white font-semibold text-lg drop-shadow-lg">{item.title}</h3>
                </div>
              </div>

              {/* Coração vermelho (favorito) - clique remove */}
              <button
                onClick={(e) => removeFavorite(e, item.id)}
                className="absolute top-3 right-3 bg-white/90 text-red-600 p-2.5 rounded-full shadow-lg hover:bg-white transition z-20"
                title="Remover dos favoritos"
              >
                <Heart className="w-5 h-5 fill-red-600" />
              </button>
            </div>
          ))}

          {/* Botão + */}
          <div className="flex-none w-24">
            <button onClick={openAddModal}
              className="w-24 h-64 bg-gray-100 border-2 border-dashed border-gray-300 rounded-sm flex items-center justify-center hover:bg-gray-200 transition-all group">
              <div className="bg-gray-200 border-2 border-dashed border-gray-400 rounded-full w-16 h-16 flex items-center justify-center group-hover:bg-gray-300 group-hover:border-gray-600 transition-all">
                <Plus className="w-10 h-10 text-gray-500 group-hover:text-gray-700" />
              </div>
            </button>
          </div>
        </div>
      </div>

      {/* Modal de Adicionar */}
      {modalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4" onClick={closeAddModal}>
          <div className="bg-white rounded-sm shadow-2xl max-w-2xl w-full max-h-screen overflow-y-auto" onClick={e => e.stopPropagation()}>
            <div className="flex justify-between items-center p-6 border-b">
              <h2 className="text-2xl font-bold">Escolher concessionária favorita</h2>
              <button onClick={closeAddModal} className="text-gray-500 hover:text-gray-800">
                <X className="w-6 h-6" />
              </button>
            </div>

            <div className="p-6 space-y-6">
              <select value={selectedEstado} onChange={e => { setSelectedEstado(e.target.value); setSelectedCidade(""); }}
                className="w-full border rounded-sm px-4 py-3 text-lg">
                <option>São Paulo</option>
              </select>

              <select value={selectedCidade} onChange={e => setSelectedCidade(e.target.value)}
                className="w-full border rounded-sm px-4 py-3 text-lg">
                {cidades.map(c => <option key={c}>{c}</option>)}
              </select>

              <select value={selectedConcessionaria.nome} onChange={e => {
                const found = concessionariasFiltradas.find(c => c.nome === e.target.value);
                if (found) setSelectedConcessionaria(found);
              }} className="w-full border rounded-sm px-4 py-3 text-lg">
                {concessionariasFiltradas.map(c => <option key={c.id}>{c.nome}</option>)}
              </select>

              <div className="space-y-4">
                <div className="relative h-64 rounded-sm overflow-hidden shadow-lg">
                  <Image src={selectedConcessionaria.img} alt={selectedConcessionaria.nome} fill className="object-cover" />
                </div>
                <p className="text-center text-gray-700">
                  <strong>Endereço:</strong> {selectedConcessionaria.endereco}
                </p>
              </div>

              <button onClick={handleFavoritar}
                className="w-full bg-red-600 text-white py-4 rounded-sm text-xl font-bold hover:bg-red-700 transition shadow-lg">
                Favoritar
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Modal de Imagem Grande + Ver no mapa */}
      {imageModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/90 p-8" onClick={closeImageModal}>
          <div className="relative max-w-5xl w-full" onClick={e => e.stopPropagation()}>
            <button
              onClick={closeImageModal}
              className="absolute top-4 right-4 text-white bg-black/50 hover:bg-black/70 p-3 rounded-full transition z-10"
            >
              <X className="w-8 h-8" />
            </button>

            <div className="relative rounded-lg overflow-hidden shadow-2xl">
              <Image
                src={selectedImage}
                alt={selectedTitle}
                width={1600}
                height={900}
                className="w-full h-auto max-h-screen object-contain"
                priority
              />
              <div className="absolute bottom-0 left-0 right-0 bg-gradient-to-t from-black/80 to-transparent p-8">
                <h3 className="text-white text-3xl font-bold drop-shadow-2xl mb-2">{selectedTitle}</h3>
                <p className="text-white/90 text-lg drop-shadow">{selectedEndereco}</p>
              </div>
            </div>

            {/* Botão Ver no mapa */}
            <a
              href={`https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(selectedEndereco)}`}
              target="_blank"
              rel="noopener noreferrer"
              className="absolute bottom-8 left-1/2 -translate-x-1/2 bg-red-600 text-white px-8 py-4 rounded-full font-bold text-lg hover:bg-red-700 transition shadow-2xl flex items-center gap-3"
              onClick={(e) => e.stopPropagation()}
            >
              <MapPin className="w-6 h-6" />
              Ver no mapa
            </a>
          </div>
        </div>
      )}

      <style jsx>{`.scrollbar-hide::-webkit-scrollbar { display: none; }`}</style>
    </>
  );
}