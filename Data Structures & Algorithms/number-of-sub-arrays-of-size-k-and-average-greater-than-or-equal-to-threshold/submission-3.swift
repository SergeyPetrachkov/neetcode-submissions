class Solution {
    func numOfSubarrays(_ arr: [Int], _ k: Int, _ threshold: Int) -> Int {
        var curSum = 0
        var resultCount = 0
        var target = threshold * k // to avoid Double conversion and division

        for right in 0..<arr.count {
            curSum += arr[right]
            var elementToEvict = right - k
            // we've filled the sliding window, we're sliding and need to evict
            if elementToEvict >= 0 { 
                curSum -= arr[elementToEvict]
            }

            if elementToEvict >= -1 && curSum >= target {
                resultCount += 1
            }
        }

        return resultCount
    }
}
