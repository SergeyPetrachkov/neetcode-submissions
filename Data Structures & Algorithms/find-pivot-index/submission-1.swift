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
            let inversedIndex = nums.count - 1 - i
            if inversedIndex < nums.count - 1 {
                postfixSum[inversedIndex] = nums[inversedIndex] + postfixSum[inversedIndex + 1]
            } else {
                postfixSum[inversedIndex] = nums[inversedIndex]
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
