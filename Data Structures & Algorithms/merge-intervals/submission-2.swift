class Solution {
    func merge(_ intervals: [[Int]]) -> [[Int]] {
        // we sort by start 
        let sorted = intervals.sorted { $0[0] < $1[0] }

        var result: [[Int]] = []
        for i in sorted.indices {
            if let lastResult = result.last {
                if lastResult[1] >= sorted[i][0] {
                    let newInterval = [lastResult[0], max(lastResult[1], sorted[i][1])]
                    result[result.count - 1] = newInterval
                } else {
                    result.append(sorted[i])
                }
            } else {
                result.append(sorted[i])
            }
        }
        return result
    }

    private func overlapping(_ lhs: [Int], _ rhs: [Int]) -> Bool {
        rhs[0] <= lhs[1] // right start < left end
    }
}
