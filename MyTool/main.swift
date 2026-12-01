import Foundation

func factorial(_ n: Int) -> UInt64? {
    if n < 0 || n > 20 { return nil }
    var result: UInt64 = 1
    var i = 2
    while i <= n {
        result *= UInt64(i)
        i += 1
    }
    return result
}

enum SortAlgorithm {
    case bubble
    case selection
}

func sortArray(_ array: [Int], using algorithm: SortAlgorithm = .bubble) -> [Int] {
    var a = array
    let n = a.count
    if n < 2 { return a }

    switch algorithm {
    case .bubble:
        for i in 0..<(n - 1) {
            var swapped = false
            for j in 0..<(n - 1 - i) where a[j] > a[j + 1] {
                let tmp = a[j]
                a[j] = a[j + 1]
                a[j + 1] = tmp
                swapped = true
            }
            if !swapped { break }
        }
    case .selection:
        for i in 0..<(n - 1) {
            var minIndex = i
            for j in (i + 1)..<n where a[j] < a[minIndex] {
                minIndex = j
            }
            if minIndex != i {
                let tmp = a[i]
                a[i] = a[minIndex]
                a[minIndex] = tmp
            }
        }
    }
    return a
}

struct CharacterAnalysis {
    let isLetter: Bool
    let isDigit: Bool
    let alphabet: String?
    let caseName: String?
}

@discardableResult
func analyzeCharacter(_ ch: Character) -> CharacterAnalysis {
    let enLower = "abcdefghijklmnopqrstuvwxyz"
    let enUpper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    let uaLower = "абвгґдеєжзиіїйклмнопрстуфхцчшщьюя"
    let uaUpper = "АБВГҐДЕЄЖЗИІЇЙКЛМНОПРСТУФХЦЧШЩЬЮЯ"
    let digits = "0123456789"

    var alphabet: String? = nil
    var caseName: String? = nil

    if enLower.contains(ch) { alphabet = "англійська"; caseName = "малий" }
    else if enUpper.contains(ch) { alphabet = "англійська"; caseName = "великий" }
    else if uaLower.contains(ch) { alphabet = "українська"; caseName = "малий" }
    else if uaUpper.contains(ch) { alphabet = "українська"; caseName = "великий" }

    let isLetter = alphabet != nil
    let isDigit = digits.contains(ch)

    print("Символ '\(ch)':")
    if isLetter {
        print("  • Це літера")
        print("  • Абетка: \(alphabet!)")
        print("  • Регістр: \(caseName!)")
    } else if isDigit {
        print("  • Це цифра")
    } else {
        print("  • Це не літера (англ./укр.) і не цифра")
    }

    return CharacterAnalysis(isLetter: isLetter, isDigit: isDigit, alphabet: alphabet, caseName: caseName)
}

@discardableResult
func analyzeString(_ text: String) -> [(character: Character, count: Int)] {
    var table: [(character: Character, count: Int)] = []

    for ch in text {
        var found = false
        for i in 0..<table.count where table[i].character == ch {
            table[i].count += 1
            found = true
            break
        }
        if !found { table.append((ch, 1)) }
    }

    print("Символ | Кількість")
    print("-------+----------")
    for row in table {
        let shown = row.character == " " ? "' '" : "\(row.character)"
        print("  \(shown)    | \(row.count)")
    }
    return table
}

typealias Operation = (Int, Int) -> Int?

func add(_ a: Int, _ b: Int) -> Int? {
    let r = a.addingReportingOverflow(b)
    return r.overflow ? nil : r.partialValue
}

func subtract(_ a: Int, _ b: Int) -> Int? {
    let r = a.subtractingReportingOverflow(b)
    return r.overflow ? nil : r.partialValue
}

func multiply(_ a: Int, _ b: Int) -> Int? {
    let r = a.multipliedReportingOverflow(by: b)
    return r.overflow ? nil : r.partialValue
}

func remainder(_ a: Int, _ b: Int) -> Int? {
    return b == 0 ? nil : a % b
}

func power(_ base: Int, _ exponent: Int) -> Int? {
    if exponent < 0 { return nil }
    var result = 1
    var i = 0
    while i < exponent {
        guard let next = multiply(result, base) else { return nil }
        result = next
        i += 1
    }
    return result
}

func calculate(_ a: Int, _ b: Int, operation: Operation) -> Int? {
    return operation(a, b)
}

func chooseOperation() -> Operation? {
    while true {
        print("""

        Оберіть операцію:
        1 — додавання
        2 — віднімання
        3 — множення
        4 — остача від ділення
        5 — піднесення до степеня
        0 — вихід
        """)
        print("Ваш вибір: ", terminator: "")
        guard let line = readLine(), let choice = Int(line.trimmingCharacters(in: .whitespaces)) else {
            print("Невірний ввід.")
            continue
        }
        switch choice {
        case 1: return add
        case 2: return subtract
        case 3: return multiply
        case 4: return remainder
        case 5: return power
        case 0: return nil
        default: print("Невідомий пункт меню.")
        }
    }
}

func readInt(_ prompt: String) -> Int {
    while true {
        print(prompt, terminator: "")
        if let line = readLine(), let value = Int(line.trimmingCharacters(in: .whitespaces)) {
            return value
        }
        print("Введіть ціле число.")
    }
}

func runCalculator() {
    while let operation = chooseOperation() {
        let a = readInt("Перший операнд: ")
        let b = readInt("Другий операнд: ")
        if let result = calculate(a, b, operation: operation) {
            print("Результат: \(result)")
        } else {
            print("Помилка: ділення на нуль, від'ємний степінь або переповнення.")
        }
    }
}

typealias Circle = (x: Double, y: Double, r: Double)
typealias Point = (x: Double, y: Double)

func largestCircle(containing point: Point, in circles: [Circle]) -> Circle? {
    var best: Circle? = nil
    for c in circles {
        let dx = point.x - c.x
        let dy = point.y - c.y
        if dx * dx + dy * dy <= c.r * c.r {
            if best == nil || c.r > best!.r {
                best = c
            }
        }
    }
    return best
}

print("=== Завдання 1: факторіал ===")
for n in [0, 5, 10, 20, 21, -3] {
    if let f = factorial(n) { print("\(n)! = \(f)") }
    else { print("\(n)! — не можна обчислити (n < 0 або переповнення)") }
}

print("\n=== Завдання 2: сортування ===")
let numbers = [5, 2, 9, 1, 5, 6, -3, 0]
print("Вхідний масив:        \(numbers)")
print("Бульбашка (default):  \(sortArray(numbers))")
print("Бульбашка:            \(sortArray(numbers, using: .bubble))")
print("Вибором:              \(sortArray(numbers, using: .selection))")

print("\n=== Завдання 3: аналіз символа ===")
for ch in ["a", "Z", "ж", "Ї", "7", "#"] as [Character] {
    analyzeCharacter(ch)
}

print("\n=== Завдання 4: аналіз рядка ===")
analyzeString("hello мама 2026")

print("\n=== Завдання 6: точка в колі ===")
let circles: [Circle] = [(0, 0, 5), (1, 1, 2), (10, 10, 3), (0, 0, 8)]
let p: Point = (1, 1)
if let c = largestCircle(containing: p, in: circles) {
    print("Найбільше коло, що містить точку \(p): центр (\(c.x), \(c.y)), радіус \(c.r)")
} else {
    print("Жодне коло не містить точку \(p)")
}

print("\n=== Завдання 5: калькулятор ===")
runCalculator()
print("Роботу завершено.")
