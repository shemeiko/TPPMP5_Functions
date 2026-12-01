import Foundation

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

analyzeString("hello мама 2026")
