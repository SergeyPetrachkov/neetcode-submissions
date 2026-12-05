class Solution {
    func firstUniqChar(_ s: String) -> Int {
        // -1 not seen
        // -2 duplicate
        // positive or 0 - index of unique symbol
        var seenMap = Array<Int>(repeating: -1, count: 128)
        for (index, byte) in s.utf8.enumerated() {
            let i = Int(byte)
            if seenMap[i] == -2 {
                continue
            }
            if seenMap[i] == -1 {
                seenMap[i] = index
            } else {
                seenMap[i] = -2
            }
        }
        return seenMap.lazy.filter { $0 >= 0 }.min() ?? -1
    }
}
