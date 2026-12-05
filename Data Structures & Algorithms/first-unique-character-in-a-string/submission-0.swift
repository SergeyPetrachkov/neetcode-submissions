class Solution {
    func firstUniqChar(_ s: String) -> Int {
        var dict: [Character: Int] = [:]

        for char in s {
            dict[char, default: 0] += 1
        }

        for (index, char) in s.enumerated() {
            if let count = dict[char], count == 1 {
                return index
            }
        }

        return -1
    }
}
