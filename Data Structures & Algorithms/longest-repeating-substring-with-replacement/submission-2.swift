class Solution {
    func characterReplacement(_ s: String, _ k: Int) -> Int {
        var freqMap = Array<Int>(repeating: 0, count: 128)
        var maxFreq = 0
        var left = 0
        var r = 0
        let utf8 = s.utf8
        for (right, byte) in utf8.enumerated() {
            let byteIdx = Int(byte)
            freqMap[byteIdx] += 1
            maxFreq = max(maxFreq, freqMap[byteIdx])
            if (right - left + 1) - maxFreq > k {
                let startIndex = utf8.startIndex
                let leftIndex = utf8.index(startIndex, offsetBy: left)
                let byte = utf8[leftIndex]
                freqMap[Int(byte)] -= 1
                left += 1
            }
            r = right 
        }

        return r - left + 1
    }
}
