class Solution {
    func findDuplicate(_ nums: [Int]) -> Int {
        var slow = 0
        var fast = 0

        while fast <= nums.count {
            slow = nums[slow]
            fast = nums[nums[fast]]
            if slow == fast {
                break
            }
        }

        var secondSlow = 0
        while slow != secondSlow {
            slow = nums[slow]
            secondSlow = nums[secondSlow]
        }
        return secondSlow
    }
}
