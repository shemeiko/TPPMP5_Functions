import Foundation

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

for ch in ["a", "Z", "ж", "Ї", "7", "#"] as [Character] {
    analyzeCharacter(ch)
}
