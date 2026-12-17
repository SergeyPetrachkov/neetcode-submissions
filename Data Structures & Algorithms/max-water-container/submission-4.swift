class Solution {
    func maxArea(_ heights: [Int]) -> Int {
        var left = 0
        var right = heights.count - 1
        var maxArea = 0

        while left < right {
            let currentArea = min(heights[left], heights[right]) * (right - left)
            maxArea = max(maxArea, currentArea)
            if heights[left] < heights[right] {
                var ogLeft = heights[left]
                while heights[left] <= ogLeft {
                    left += 1
                }
            } else {
                right -= 1
            }
        }

        return maxArea
    }
}
