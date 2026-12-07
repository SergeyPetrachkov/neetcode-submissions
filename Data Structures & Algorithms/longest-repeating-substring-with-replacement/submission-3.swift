class Solution {
    func characterReplacement(_ s: String, _ k: Int) -> Int {
        var freqMap = Array<Int>(repeating: 0, count: 128)
        var maxFreq = 0
        var length = 0
        
        let utf8 = s.utf8
        var left = utf8.startIndex
        for byte in utf8 {
            let byteIdx = Int(byte)
            freqMap[byteIdx] += 1
            maxFreq = max(maxFreq, freqMap[byteIdx])
            if (length + 1) - maxFreq > k {
                freqMap[Int(utf8[left])] -= 1
                utf8.formIndex(after: &left)
            } else {
                length += 1
            }
        }

        return length
    }
}
