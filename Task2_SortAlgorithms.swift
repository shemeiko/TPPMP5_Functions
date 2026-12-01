import Foundation

// Завдання 2. Сортування масиву (бульбашка за замовчуванням, або вибором)

enum SortAlgorithm {
    case bubble
    case selection
}

/// Сортує масив за зростанням. Без sort/swap — обмін робиться вручну.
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

let numbers = [5, 2, 9, 1, 5, 6, -3, 0]
print("Вхідний масив:        \(numbers)")
print("Бульбашка (default):  \(sortArray(numbers))")
print("Бульбашка:            \(sortArray(numbers, using: .bubble))")
print("Вибором:              \(sortArray(numbers, using: .selection))")
