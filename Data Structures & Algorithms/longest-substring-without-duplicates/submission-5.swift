class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var dict: [Character: Int] = [:]
        var left = 0
        var length = 0
        for (right, char) in s.enumerated() {
            
            if let lastOccurence = dict[char], lastOccurence >= left {
                left = lastOccurence + 1
            }
            dict[char] = right

            length = max(length, right - left + 1)
        }
        return length
    }
}
