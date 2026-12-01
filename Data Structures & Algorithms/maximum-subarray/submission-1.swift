class Solution {
    func maxSubArray(_ nums: [Int]) -> Int {
        guard !nums.isEmpty else {
            return 0
        }

        var maxSum = nums[0]
        var curSum = 0

        for num in nums {
            curSum = max(curSum, 0)
            curSum += num
            maxSum = max(curSum, maxSum)
        }

        return maxSum
    }
}
