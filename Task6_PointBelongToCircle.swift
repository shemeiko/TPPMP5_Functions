import Foundation


typealias Circle = (x: Double, y: Double, r: Double)
typealias Point = (x: Double, y: Double)

/// Повертає коло найбільшого радіуса, що містить точку (включно з межею), або nil.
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

let circles: [Circle] = [(0, 0, 5), (1, 1, 2), (10, 10, 3), (0, 0, 8)]
let p: Point = (1, 1)
if let c = largestCircle(containing: p, in: circles) {
    print("Найбільше коло, що містить точку \(p): центр (\(c.x), \(c.y)), радіус \(c.r)")
} else {
    print("Жодне коло не містить точку \(p)")
}
