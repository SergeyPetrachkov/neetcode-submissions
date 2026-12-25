/**
 * Definition of Interval:
 * class Interval {
 *     var start: Int
 *     var end: Int
 *     init(_ start: Int, _ end: Int) {
 *         self.start = start
 *         self.end = end
 *     }
 * }
 */

class Solution {
    func canAttendMeetings(_ intervals: [Interval]) -> Bool {
        let sorted = intervals.sorted { $0.start < $1.start }

        return zip(sorted, sorted.dropFirst())
            .allSatisfy { pair in
                pair.1.start >= pair.0.end
            }
    }
}
