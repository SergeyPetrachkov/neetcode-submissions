class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        // Number: Count
        var freqMap = [Int: Int]()
        for num in nums {
            freqMap[num, default: 0] += 1
        }

        var buckets = Array<Array<Int>>(repeating: [], count: nums.count + 1)

        for (key, value) in freqMap {
            buckets[value].append(key)
        }

        var result: [Int] = []
        var pointer = buckets.count - 1
        while pointer > 0 {
            for bucketValue in buckets[pointer] {
                if result.count < k {
                    result.append(bucketValue)
                } else {
                    return result
                }
            }
            pointer -= 1
        }

        return result
    }
}
