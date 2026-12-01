class Solution {
    func maxSubArray(_ nums: [Int]) -> Int {
        guard !nums.isEmpty else {
            return 0
        }

        var maxSum = nums[0]
        var curSum = maxSum

        for i in 1..<nums.count {
            curSum = max(curSum + nums[i], nums[i])
            maxSum = max(curSum, maxSum)
        }

        return maxSum
    }
}
