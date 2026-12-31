class Solution {
    func combine(_ n: Int, _ k: Int) -> [[Int]] {
        var combinations: [[Int]] = []
        var combination: [Int] = []
        
        func backtrack(_ start: Int) {
            if combination.count == k {
                return combinations.append(combination)
            }
            if start > n {
                return
            }
            for i in start...n {
                combination.append(i)
                backtrack(i + 1)
                _ = combination.popLast()
            }
        }

        backtrack(1)
        return combinations
    }
}
