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
        for bucket in buckets.reversed() where !bucket.isEmpty {
            for bucketValue in bucket {
                if result.count < k {
                    result.append(bucketValue)
                }
                if result.count == k {
                    return result
                }
            }
        }

        return result
    }
}
