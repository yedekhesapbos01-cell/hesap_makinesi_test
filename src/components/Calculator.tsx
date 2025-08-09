'use client'

import { useState, useEffect } from 'react'

export default function Calculator() {
  const [display, setDisplay] = useState('0')
  const [previousValue, setPreviousValue] = useState<number | null>(null)
  const [operation, setOperation] = useState<string | null>(null)
  const [waitingForOperand, setWaitingForOperand] = useState(false)
  const [memory, setMemory] = useState<number>(0)
  const [isScientific, setIsScientific] = useState(false)
  const [angleUnit, setAngleUnit] = useState<'deg' | 'rad'>('deg')

  // Klavye event listener
  useEffect(() => {
    const handleKeyPress = (event: KeyboardEvent) => {
      const key = event.key

      // Sayılar
      if (/^[0-9]$/.test(key)) {
        inputDigit(key)
      }
      // Operatörler
      else if (['+', '-', '*', '/', 'x'].includes(key)) {
        event.preventDefault()
        const op = key === '*' ? '×' : key === '/' ? '÷' : key === 'x' ? '×' : key
        performOperation(op)
      }
      // Enter veya = tuşu
      else if (key === 'Enter' || key === '=') {
        event.preventDefault()
        handleEquals()
      }
      // Escape tuşu (temizle)
      else if (key === 'Escape') {
        event.preventDefault()
        clearAll()
      }
      // Backspace tuşu
      else if (key === 'Backspace') {
        event.preventDefault()
        handleBackspace()
      }
      // Nokta
      else if (key === '.') {
        event.preventDefault()
        inputDecimal()
      }
      // Yüzde
      else if (key === '%') {
        event.preventDefault()
        handlePercentage()
      }
      // Bilimsel fonksiyonlar
      else if (key === 's' && event.ctrlKey) {
        event.preventDefault()
        setIsScientific(!isScientific)
      }
      // Trigonometrik fonksiyonlar
      else if (['t', 'c', 'l'].includes(key) && event.ctrlKey) {
        event.preventDefault()
        const func = key === 't' ? 'sin' : key === 'c' ? 'cos' : 'log'
        handleScientificFunction(func)
      }
      // Karekök
      else if (key === 'r' && event.ctrlKey) {
        event.preventDefault()
        handleScientificFunction('sqrt')
      }
      // Kare
      else if (key === 'q' && event.ctrlKey) {
        event.preventDefault()
        handleScientificFunction('square')
      }
      // Pi
      else if (key === 'p' && event.ctrlKey) {
        event.preventDefault()
        inputConstant('π')
      }
      // Euler sayısı
      else if (key === 'e' && event.ctrlKey) {
        event.preventDefault()
        inputConstant('e')
      }
    }

    window.addEventListener('keydown', handleKeyPress)
    return () => window.removeEventListener('keydown', handleKeyPress)
  }, [display, previousValue, operation, waitingForOperand, isScientific, angleUnit])

  const clearAll = () => {
    setDisplay('0')
    setPreviousValue(null)
    setOperation(null)
    setWaitingForOperand(false)
  }

  const handleBackspace = () => {
    if (display.length === 1) {
      setDisplay('0')
    } else {
      setDisplay(display.slice(0, -1))
    }
  }

  const inputDigit = (digit: string) => {
    if (waitingForOperand) {
      setDisplay(digit)
      setWaitingForOperand(false)
    } else {
      setDisplay(display === '0' ? digit : display + digit)
    }
  }

  const inputDecimal = () => {
    if (waitingForOperand) {
      setDisplay('0.')
      setWaitingForOperand(false)
      return
    }

    if (!display.includes('.')) {
      setDisplay(display + '.')
    }
  }

  const inputConstant = (constant: string) => {
    const value = constant === 'π' ? Math.PI : Math.E
    setDisplay(String(value))
    setWaitingForOperand(true)
  }

  const performOperation = (nextOperation: string) => {
    const inputValue = parseFloat(display)

    if (previousValue === null) {
      setPreviousValue(inputValue)
    } else if (operation) {
      const currentValue = previousValue || 0
      const newValue = calculate(currentValue, inputValue, operation)

      setDisplay(String(newValue))
      setPreviousValue(newValue)
    }

    setWaitingForOperand(true)
    setOperation(nextOperation)
  }

  const calculate = (firstValue: number, secondValue: number, operation: string): number => {
    switch (operation) {
      case '+':
        return firstValue + secondValue
      case '-':
        return firstValue - secondValue
      case '×':
        return firstValue * secondValue
      case '÷':
        return firstValue / secondValue
      case '^':
        return Math.pow(firstValue, secondValue)
      default:
        return secondValue
    }
  }

  const handleEquals = () => {
    if (!previousValue || !operation) return

    const inputValue = parseFloat(display)
    const newValue = calculate(previousValue, inputValue, operation)

    setDisplay(String(newValue))
    setPreviousValue(null)
    setOperation(null)
    setWaitingForOperand(true)
  }

  const handlePercentage = () => {
    const currentValue = parseFloat(display)
    const newValue = currentValue / 100
    setDisplay(String(newValue))
  }

  const handlePlusMinus = () => {
    const currentValue = parseFloat(display)
    const newValue = -currentValue
    setDisplay(String(newValue))
  }

  const handleScientificFunction = (func: string) => {
    const value = parseFloat(display)
    let result: number

    switch (func) {
      case 'sin':
        result = angleUnit === 'deg' ? Math.sin(value * Math.PI / 180) : Math.sin(value)
        break
      case 'cos':
        result = angleUnit === 'deg' ? Math.cos(value * Math.PI / 180) : Math.cos(value)
        break
      case 'tan':
        result = angleUnit === 'deg' ? Math.tan(value * Math.PI / 180) : Math.tan(value)
        break
      case 'log':
        result = Math.log10(value)
        break
      case 'ln':
        result = Math.log(value)
        break
      case 'sqrt':
        result = Math.sqrt(value)
        break
      case 'square':
        result = Math.pow(value, 2)
        break
      case 'cube':
        result = Math.pow(value, 3)
        break
      case 'factorial':
        result = factorial(value)
        break
      case 'exp':
        result = Math.exp(value)
        break
      default:
        return
    }

    setDisplay(String(result))
    setWaitingForOperand(true)
  }

  const factorial = (n: number): number => {
    if (n < 0 || n !== Math.floor(n)) return NaN
    if (n === 0 || n === 1) return 1
    return n * factorial(n - 1)
  }

  const handleMemory = (action: string) => {
    const value = parseFloat(display)
    
    switch (action) {
      case 'MC':
        setMemory(0)
        break
      case 'MR':
        setDisplay(String(memory))
        setWaitingForOperand(true)
        break
      case 'M+':
        setMemory(memory + value)
        setWaitingForOperand(true)
        break
      case 'M-':
        setMemory(memory - value)
        setWaitingForOperand(true)
        break
    }
  }

  const buttonClass = (type: 'number' | 'operator' | 'function' | 'equals' | 'scientific' | 'memory') => {
    const baseClass = 'calculator-button w-16 h-16 rounded-full text-lg font-semibold shadow-lg'
    
    switch (type) {
      case 'number':
        return `${baseClass} bg-white hover:bg-gray-100 text-gray-800 dark:bg-gray-700 dark:hover:bg-gray-600 dark:text-white`
      case 'operator':
        return `${baseClass} bg-orange-500 hover:bg-orange-600 text-white`
      case 'function':
        return `${baseClass} bg-gray-300 hover:bg-gray-400 text-gray-800 dark:bg-gray-600 dark:hover:bg-gray-500 dark:text-white`
      case 'equals':
        return `${baseClass} bg-blue-600 hover:bg-blue-700 text-white`
      case 'scientific':
        return `${baseClass} bg-purple-500 hover:bg-purple-600 text-white`
      case 'memory':
        return `${baseClass} bg-green-500 hover:bg-green-600 text-white`
      default:
        return baseClass
    }
  }

  return (
    <div className="max-w-2xl mx-auto p-6">
      <div className="bg-white dark:bg-gray-800 rounded-3xl shadow-2xl p-6">
        {/* Display */}
        <div className="calculator-display rounded-2xl mb-6 min-h-[80px] flex items-center justify-end">
          <span className="text-3xl font-light">{display}</span>
        </div>

        {/* Mode Toggle */}
        <div className="flex justify-between items-center mb-4">
          <button
            onClick={() => setIsScientific(!isScientific)}
            className={`px-4 py-2 rounded-lg font-medium transition-colors ${
              isScientific 
                ? 'bg-purple-500 text-white' 
                : 'bg-gray-200 text-gray-700 dark:bg-gray-600 dark:text-white'
            }`}
          >
            {isScientific ? 'Bilimsel' : 'Standart'}
          </button>
          
          {isScientific && (
            <div className="flex gap-2">
              <button
                onClick={() => setAngleUnit('deg')}
                className={`px-3 py-1 rounded text-sm ${
                  angleUnit === 'deg' 
                    ? 'bg-blue-500 text-white' 
                    : 'bg-gray-200 text-gray-700 dark:bg-gray-600 dark:text-white'
                }`}
              >
                DEG
              </button>
              <button
                onClick={() => setAngleUnit('rad')}
                className={`px-3 py-1 rounded text-sm ${
                  angleUnit === 'rad' 
                    ? 'bg-blue-500 text-white' 
                    : 'bg-gray-200 text-gray-700 dark:bg-gray-600 dark:text-white'
                }`}
              >
                RAD
              </button>
            </div>
          )}
        </div>

        {/* Scientific Functions */}
        {isScientific && (
          <div className="grid grid-cols-6 gap-2 mb-4">
            <button onClick={() => handleScientificFunction('sin')} className={buttonClass('scientific')}>sin</button>
            <button onClick={() => handleScientificFunction('cos')} className={buttonClass('scientific')}>cos</button>
            <button onClick={() => handleScientificFunction('tan')} className={buttonClass('scientific')}>tan</button>
            <button onClick={() => handleScientificFunction('log')} className={buttonClass('scientific')}>log</button>
            <button onClick={() => handleScientificFunction('ln')} className={buttonClass('scientific')}>ln</button>
            <button onClick={() => handleScientificFunction('exp')} className={buttonClass('scientific')}>exp</button>
            
            <button onClick={() => handleScientificFunction('sqrt')} className={buttonClass('scientific')}>√</button>
            <button onClick={() => handleScientificFunction('square')} className={buttonClass('scientific')}>x²</button>
            <button onClick={() => handleScientificFunction('cube')} className={buttonClass('scientific')}>x³</button>
            <button onClick={() => performOperation('^')} className={buttonClass('scientific')}>x^y</button>
            <button onClick={() => handleScientificFunction('factorial')} className={buttonClass('scientific')}>n!</button>
            <button onClick={() => inputConstant('π')} className={buttonClass('scientific')}>π</button>
          </div>
        )}

        {/* Memory Functions */}
        <div className="grid grid-cols-4 gap-2 mb-4">
          <button onClick={() => handleMemory('MC')} className={buttonClass('memory')}>MC</button>
          <button onClick={() => handleMemory('MR')} className={buttonClass('memory')}>MR</button>
          <button onClick={() => handleMemory('M+')} className={buttonClass('memory')}>M+</button>
          <button onClick={() => handleMemory('M-')} className={buttonClass('memory')}>M-</button>
        </div>

        {/* Main Buttons */}
        <div className="grid grid-cols-4 gap-4">
          {/* Row 1 */}
          <button onClick={clearAll} className={buttonClass('function')}>AC</button>
          <button onClick={handleBackspace} className={buttonClass('function')}>⌫</button>
          <button onClick={handlePlusMinus} className={buttonClass('function')}>±</button>
          <button onClick={() => performOperation('÷')} className={buttonClass('operator')}>÷</button>

          {/* Row 2 */}
          <button onClick={() => inputDigit('7')} className={buttonClass('number')}>7</button>
          <button onClick={() => inputDigit('8')} className={buttonClass('number')}>8</button>
          <button onClick={() => inputDigit('9')} className={buttonClass('number')}>9</button>
          <button onClick={() => performOperation('×')} className={buttonClass('operator')}>×</button>

          {/* Row 3 */}
          <button onClick={() => inputDigit('4')} className={buttonClass('number')}>4</button>
          <button onClick={() => inputDigit('5')} className={buttonClass('number')}>5</button>
          <button onClick={() => inputDigit('6')} className={buttonClass('number')}>6</button>
          <button onClick={() => performOperation('-')} className={buttonClass('operator')}>-</button>

          {/* Row 4 */}
          <button onClick={() => inputDigit('1')} className={buttonClass('number')}>1</button>
          <button onClick={() => inputDigit('2')} className={buttonClass('number')}>2</button>
          <button onClick={() => inputDigit('3')} className={buttonClass('number')}>3</button>
          <button onClick={() => performOperation('+')} className={buttonClass('operator')}>+</button>

          {/* Row 5 */}
          <button onClick={() => inputDigit('0')} className={`${buttonClass('number')} col-span-2 w-auto`}>0</button>
          <button onClick={inputDecimal} className={buttonClass('number')}>.</button>
          <button onClick={handleEquals} className={buttonClass('equals')}>=</button>
        </div>

        {/* Keyboard Shortcuts Info */}
        <div className="mt-6 p-4 bg-gray-100 dark:bg-gray-700 rounded-lg text-sm">
          <h3 className="font-semibold mb-2">Klavye Kısayolları:</h3>
          <div className="grid grid-cols-2 gap-2 text-xs">
            <div>Sayılar: 0-9</div>
            <div>İşlemler: +, -, *, /, x</div>
            <div>Enter/=: Hesapla</div>
            <div>Escape: Temizle</div>
            <div>Backspace: Sil</div>
            <div>Ctrl+S: Bilimsel Mod</div>
            <div>Ctrl+T: Sin</div>
            <div>Ctrl+C: Cos</div>
            <div>Ctrl+L: Log</div>
            <div>Ctrl+R: Karekök</div>
            <div>Ctrl+Q: Kare</div>
            <div>Ctrl+P: Pi (π)</div>
            <div>Ctrl+E: Euler (e)</div>
          </div>
        </div>
      </div>
    </div>
  )
}
