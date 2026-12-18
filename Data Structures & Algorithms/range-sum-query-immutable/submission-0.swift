class NumArray {

    private var prefixSum: [Int]

    init(_ nums: [Int]) {
        var total = 0
        prefixSum = []
        for num in nums {
            total += num
            prefixSum.append(total)
        }
    }
    
    func sumRange(_ left: Int, _ right: Int) -> Int {
        let leftSum = left == 0 ? 0 : prefixSum[left - 1]
        let rightSum = prefixSum[right]
        return rightSum - leftSum
    }
}

/**
 * Your NumArray object will be instantiated and called as such:
 * let obj = NumArray(nums)
 * let ret_1: Int = obj.sumRange(left, right)
 */