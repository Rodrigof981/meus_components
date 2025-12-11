// app/login/page.tsx  ← substitua todo o conteúdo por este
import Image from "next/image";

export default function LoginPage() {
  return (
    <div className="min-h-screen bg-white relative overflow-hidden">
      {/* */}
      <div
        className="absolute top-0 left-0 w-full h-screen bg-red-600"
        style={{
          clipPath: 'polygon(0 0, 90% 0, 10% 27%, 0 30%)',
        }}
      />

     
      <div className="relative z-10 pt-8 md:pt-12 flex justify-center">
        <Image
          src="/toyota-logo-black.png"
          alt="Toyota"
          width={380}
          height={160}
          className="w-64 md:w-80 lg:w-96 drop-shadow-lg"
          priority
        />
      </div>

      {/* FORMULÁRIO CENTRALIZADO ABAIXO DA DIAGONAL */}
      <div className="relative z-20 max-w-md mx-auto px-6 pt-10 md:pt-20">
        <h2 className="text-center text-2xl md:text-3xl text-gray-700 font-light mb-10">
          Login como colaborador
        </h2>

        <form className="space-y-6">
          <div>
            <label className="block text-gray-700 font-medium mb-2">CPF:</label>
            <input
              type="text"
              placeholder="Digite aqui seu CPF"
              className="w-full px-4 py-4 bg-gray-100 rounded-md text-gray-600 placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-red-600"
            />
          </div>

          <div>
            <label className="block text-gray-700 font-medium mb-2">
              Senha:
            </label>
            <input
              type="password"
              placeholder="Digite aqui sua senha"
              className="w-full px-4 py-4 bg-gray-100 rounded-md text-gray-600 placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-red-600"
            />
          </div>

          <div className="flex flex-col sm:flex-row justify-between items-center text-sm gap-4">
            <a href="#" className="text-gray-600 underline hover:text-red-600">
              Esqueci minha senha?
            </a>
            <label className="flex items-center gap-2 cursor-pointer">
              <input type="checkbox" className="w-4 h-4 text-red-600 rounded" />
              <span className="text-gray-700">Continuar conectado(a)</span>
            </label>
          </div>

          <button
            type="submit"
            className="w-full bg-red-600 hover:bg-red-700 text-white font-medium text-lg py-4 rounded-md transition mt-8 shadow-lg"
          >
            Entrar
          </button>
        </form>
      </div>
    </div>
  );
}
