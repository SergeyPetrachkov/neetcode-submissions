class NumMatrix {

    private var prefixMatrix: [[Int]]
    init(_ matrix: [[Int]]) {
        prefixMatrix = Array<Array<Int>>(
            repeating: Array<Int>(
                repeating: 0,
                count: matrix[0].count
            ),
            count: matrix.count
        )
        for row in matrix.indices {
            var prefixSum = 0
            for column in matrix[row].indices {
                prefixSum += matrix[row][column]
                let above = row > 0 ? prefixMatrix[row - 1][column] : 0
                prefixMatrix[row][column] = prefixSum + above
            }
        }
    }

    func sumRegion(_ row1: Int, _ col1: Int, _ row2: Int, _ col2: Int) -> Int {
        let bottomRight = prefixMatrix[row2][col2]
        let above = row1 > 0 ? prefixMatrix[row1 - 1][col2] : 0

        let topLeft = row1 > 0 && col1 > 0 ? prefixMatrix[row1 - 1][col1 - 1] : 0
        let left = col1 > 0 ? prefixMatrix[row2][col1 - 1] : 0

        return bottomRight - above - left + topLeft
    }
}

/**
 * Your NumMatrix object will be instantiated and called as such:
 * let obj = NumMatrix(matrix)
 * let ret_1: Int = obj.sumRegion(row1, col1, row2, col2)
 */
