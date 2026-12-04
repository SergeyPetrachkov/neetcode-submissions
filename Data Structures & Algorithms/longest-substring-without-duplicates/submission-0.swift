class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var array = Array(s)
        var left = 0
        var windowSet = Set<String.Element>()
        var length = 0
        for right in 0..<array.count {
            while windowSet.contains(array[right]) {
                windowSet.remove(array[left])
                left += 1
            }
            windowSet.insert(array[right])
            length = max(length, windowSet.count)
        }
        return length
    }
}
