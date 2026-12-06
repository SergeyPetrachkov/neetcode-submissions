class Solution {
    func pivotIndex(_ nums: [Int]) -> Int {
        var prefixSum = Array<Int>(repeating: 0, count: nums.count)
        var postfixSum = Array<Int>(repeating: 0, count: nums.count)
        var totalSum = 0

        for i in nums.indices {
            if i > 0 {
                prefixSum[i] = nums[i] + prefixSum[i - 1]
            } else {
                prefixSum[i] = nums[i]
            }
            totalSum += nums[i]
        }

        for i in nums.indices.reversed() {
            if i < nums.count - 1 {
                postfixSum[i] = nums[i] + postfixSum[i + 1]
            } else {
                postfixSum[i] = nums[i]
            }
        }

        for i in nums.indices {
            if prefixSum[i] - postfixSum[i] == 0 {
                return i
            }
        }

        return -1
    }
}
