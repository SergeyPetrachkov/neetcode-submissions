class Solution {
    func minSubArrayLen(_ target: Int, _ nums: [Int]) -> Int {
        var length = Int.max
        var left = 0
        var right = 0
        var curSum = 0

        for right in 0..<nums.count {
            curSum += nums[right]
            if curSum >= target {
                length = min(length, right - left + 1)
                while left <= right && curSum >= target {
                    length = min(length, right - left + 1)
                    curSum -= nums[left]
                    left += 1                 
                }
            }
        }
        return length == Int.max ? 0 : length
    }
}
