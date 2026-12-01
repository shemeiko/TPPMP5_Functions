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

for n in [0, 3, 5, 7, 10, 21] {
    if let f = factorial(n) { print("\(n)! = \(f)") }
    else { print("\(n)! — не можна обчислити (n < 0 або переповнення)") }
}
