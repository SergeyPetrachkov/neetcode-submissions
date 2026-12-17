class Solution {
    func maxArea(_ heights: [Int]) -> Int {
        var left = 0
        var right = heights.count - 1
        var maxArea = 0

        while left < right {
            let leftH = heights[left]
            let rightH = heights[right]
            let currentArea = min(leftH, rightH) * (right - left)
            maxArea = max(maxArea, currentArea)
            if heights[left] < heights[right] {
                while left < right && heights[left] <= leftH {
                    left += 1
                }
            } else {
                while left < right && heights[right] <= rightH {
                    right -= 1
                }
            }
        }

        return maxArea
    }
}
