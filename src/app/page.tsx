import Calculator from '@/components/Calculator'

export default function Home() {
  return (
    <main className="min-h-screen flex flex-col items-center justify-center p-4">
      <div className="text-center mb-8">
        <h1 className="text-4xl font-bold text-gray-800 dark:text-white mb-2">
          Bilimsel Hesap Makinesi
        </h1>
        <p className="text-gray-600 dark:text-gray-300 text-lg">
          Klavye desteği ile gelişmiş hesaplamalar
        </p>
      </div>
      
      <Calculator />
      
      <footer className="mt-8 text-center text-gray-500 dark:text-gray-400">
        <p>© 2024 Bilimsel Hesap Makinesi - Next.js ile geliştirildi</p>
      </footer>
    </main>
  )
}
