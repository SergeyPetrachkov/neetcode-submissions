class Solution {
    func maxTurbulenceSize(_ arr: [Int]) -> Int {
        if arr.isEmpty {
            return 0
        }
        if arr.count < 2 {
            return 1
        }
        var maxLength = 1
        var left = 0
        var prevDiff = 0
        for right in 1..<arr.count {
            var diff = arr[right] - arr[right - 1]
            let product = diff * prevDiff
            if product < 0 { // valid turbulence
                
            } else {
                if diff == 0 {
                    left = right
                } else {
                    left = right - 1
                }
            }
            maxLength = max(maxLength, right - left + 1)
            prevDiff = diff
        }

        return maxLength
    }
}
