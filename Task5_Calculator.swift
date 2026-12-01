import Foundation

var useMenu = false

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

func show(_ title: String, _ result: Int?) {
    if let r = result { print("\(title) = \(r)") }
    else { print("\(title) = помилка (ділення на нуль, від'ємний степінь або переповнення)") }
}

if useMenu {
    while let operation = chooseOperation() {
        let a = readInt("Перший операнд: ")
        let b = readInt("Другий операнд: ")
        show("Результат", calculate(a, b, operation: operation))
    }
} else {
    let a = readInt("Перший операнд: ")
    let b = readInt("Другий операнд: ")
    show("\(a) + \(b)", calculate(a, b, operation: add))
    show("\(a) - \(b)", calculate(a, b, operation: subtract))
    show("\(a) * \(b)", calculate(a, b, operation: multiply))
    show("\(a) % \(b)", calculate(a, b, operation: remainder))
    show("\(a) ^ \(b)", calculate(a, b, operation: power))
}
