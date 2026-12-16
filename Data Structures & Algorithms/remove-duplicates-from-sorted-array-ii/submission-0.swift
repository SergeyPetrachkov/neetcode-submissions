class Solution {
    func removeDuplicates(_ nums: inout [Int]) -> Int {
        var writeCursor = 0
        var readCursor = 0
        while readCursor < nums.count {
            if writeCursor < 2 {
                nums[writeCursor] = nums[readCursor]
                writeCursor += 1
            } else {
                if nums[readCursor] != nums[writeCursor - 2] {
                    nums[writeCursor] = nums[readCursor]
                    writeCursor += 1
                }
            }
            readCursor += 1
        }
        return writeCursor        
    }
}
