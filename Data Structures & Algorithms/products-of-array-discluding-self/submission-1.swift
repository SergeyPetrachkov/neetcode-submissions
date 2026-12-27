class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        var result = Array<Int>(repeating: 1, count: nums.count)

        var currentProduct = 1
        // input:  [1 2 4 6]
        // prefix: [1 1 2 8]
        for i in nums.indices {
            // fill in the prefix Product
            result[i] *= currentProduct
            currentProduct *= nums[i]
        }   
        // now we have a PrefixProduct in the `result`
        
        // and now we go from right to left
        // we init the r-2-l prefix product or rather a suffix product with 1
        var rightProduct = 1
        for i in nums.indices.reversed() {
            // update result[i] with the running suffixProduct
            result[i] *= rightProduct
            // update the running suffixProduct
            rightProduct *= nums[i]
        }

        return result
    }
}
