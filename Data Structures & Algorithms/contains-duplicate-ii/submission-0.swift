class Solution {
    func containsNearbyDuplicate(_ nums: [Int], _ k: Int) -> Bool {
        var windowSet = Set<Int>()

        for right in 0..<nums.count {
            let left = right - k - 1
            if left >= 0 {
                windowSet.remove(nums[left])
            }
            if windowSet.contains(nums[right]) {
                return true
            }
            windowSet.insert(nums[right])
        }
        return false
    }
}
