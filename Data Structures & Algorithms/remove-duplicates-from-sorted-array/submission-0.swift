class Solution {
    func removeDuplicates(_ nums: inout [Int]) -> Int {
        var writeCursor = 1
        for readCursor in 1..<nums.count {
            if nums[readCursor] != nums[writeCursor - 1] { // writeCursor-1 is the last unique number
                nums[writeCursor] = nums[readCursor]
                writeCursor += 1
            } 
        }
        return writeCursor
    }
}
