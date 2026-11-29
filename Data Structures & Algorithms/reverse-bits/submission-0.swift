class Solution {
    func reverseBits(_ n: Int) -> Int {
        var res = 0
        var n = n
        for i in 0..<32 {
            var ithBit = (n >> i) & 1
            ithBit <<= (31 - i)
            res |= ithBit
        }
        return res
    }
}
