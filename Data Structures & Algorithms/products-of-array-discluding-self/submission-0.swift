class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        var leftToRightProducts: [Int] = Array(repeating: 1, count: nums.count)
        var rightToLeftProducts: [Int] = Array(repeating: 1, count: nums.count)

        for i in nums.indices {
            leftToRightProducts[i] = i > 0 ? leftToRightProducts[i - 1] * nums[i] : nums[i]
            let revI = nums.count - 1 - i
            rightToLeftProducts[revI] = revI < nums.count - 1 ? rightToLeftProducts[revI + 1] * nums[revI] : nums[revI]
        }

        var result: [Int] = []
        for i in nums.indices {
            let leftSide = i > 0 ? leftToRightProducts[i - 1] : 1
            let rightSide = i < nums.count - 1 ? rightToLeftProducts[i + 1] : 1
            result.append(leftSide * rightSide)
        }
        return result
    }
}
