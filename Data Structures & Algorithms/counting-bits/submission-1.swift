class Solution {
    func countBits(_ n: Int) -> [Int] {
        var result: [Int] = Array<Int>(repeating: 0, count: n + 1)
        for i in 0...n {
            let precalculated = result[i >> 1]
            let lostSetBits = i & 1 
            result[i] = precalculated + lostSetBits
        }
        return result
    }
}
