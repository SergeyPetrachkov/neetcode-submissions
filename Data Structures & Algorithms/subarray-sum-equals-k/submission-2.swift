class Solution {
    func subarraySum(_ nums: [Int], _ k: Int) -> Int {
        var result: Int = 0
        // Key - PrefixSum, Value - how many times we encountered it
        var freq: [Int: Int] = [0: 1] // the starting case for the first prefixSum
        var prSum = 0 // running prefix sum
        for num in nums {
            prSum += num
            // to get the subrange we know that
            // prSum[r] - prSum[l - 1] = k
            // prSum[l-1] = prSum[r] - k
            // we need to see if there's such prSum[l-1] in our freq dict so that we can get `k` given our current prSum
            // lets say prSum[l-1] is target,
            // we increase our result by whatever value we have in the freq map,
            // then we update the freq map with the current running sum
            let target = prSum - k
            result += freq[target, default: 0]
            freq[prSum, default: 0] += 1
        }
        return result
    }
}
