class Solution {
    func pivotIndex(_ nums: [Int]) -> Int {
        var prefixSum = 0
        let totalSum = nums.reduce(0, +)

        for i in nums.indices {
            let rightSum = totalSum - prefixSum - nums[i]
            if rightSum == prefixSum {
                return i
            }
            prefixSum += nums[i]
        }

        return -1
    }
}
