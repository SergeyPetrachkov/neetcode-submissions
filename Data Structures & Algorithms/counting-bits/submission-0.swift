class Solution {
    func countBits(_ n: Int) -> [Int] {
        var cache: [Int: Int] = [0: 0, 1: 1]

        @discardableResult
        func countOnes(_ n: Int) -> Int {
            if let count = cache[n] {
                return count
            }
            var n = n
            var count = 0
            while n > 0 {
                if n & 1 == 1 {
                    count += 1
                }
                n >>= 1
                cache[n] = count
            }
            
            return count
        }
        var result: [Int] = []
        for i in 0...n {
            result.append(countOnes(i))
        }
        return result
    }
}
