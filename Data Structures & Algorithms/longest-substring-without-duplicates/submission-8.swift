class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var lastSeen = Array(repeating: -1, count: 128)
        var left = 0
        var length = 0
        for (right, byte) in s.utf8.enumerated() {
            let intByte = Int(byte)
            left = max(left, lastSeen[intByte] + 1)
            lastSeen[intByte] = right
            length = max(length, right - left + 1)
        }
        return length
    }
}
