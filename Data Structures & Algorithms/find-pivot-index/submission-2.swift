class Solution {
    func pivotIndex(_ nums: [Int]) -> Int {
        if nums.count == 0 {
            return -1
        }
        var prefixSum = 0
        let totalSum = nums.reduce(0, +)

        for i in 0..<nums.count {
            let rightSum = totalSum - prefixSum - nums[i]
            if rightSum == prefixSum {
                return i
            }
            prefixSum += nums[i]            
        }

        return -1
    }
}
