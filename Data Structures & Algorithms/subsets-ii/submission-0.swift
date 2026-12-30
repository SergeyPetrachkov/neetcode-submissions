class Solution {
    func subsetsWithDup(_ nums: [Int]) -> [[Int]] {
        var result: [[Int]] = []
        var subset: [Int] = []

        var nums = nums.sorted()

        func backtrack(_ i: Int) {
            var i = i
            if i == nums.count {
                return result.append(subset)
            }
            subset.append(nums[i])
            backtrack(i + 1)

            _ = subset.popLast()
            while i + 1 < nums.count && nums[i] == nums[i + 1] {
                i += 1
            }
            backtrack(i + 1)
        }

        backtrack(0)
        return result
    }
}
