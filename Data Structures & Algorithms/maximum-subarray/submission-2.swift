class Solution {
    func maxSubArray(_ nums: [Int]) -> Int {
        guard !nums.isEmpty else {
            return 0
        }

        var maxSum = nums[0]
        var curSum = maxSum

        for num in nums.dropFirst() {
            curSum = max(curSum + num, num)
            maxSum = max(curSum, maxSum)
        }

        return maxSum
    }
}
