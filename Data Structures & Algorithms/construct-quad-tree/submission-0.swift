class Solution {
    func construct(_ grid: [[Int]]) -> Node? {
        func build(_ row: Int, _ col: Int, _ size: Int) -> Node {
            let value = grid[row][col]
            var isUniform = true

            for i in row..<(row + size) {
                for j in col..<(col + size) {
                    if grid[i][j] != value {
                        isUniform = false
                        break
                    }
                }
                if !isUniform { break }
            }

            if isUniform {
                return Node(value == 1, true)
            }

            let half = size / 2

            let topLeft = build(row, col, half)
            let topRight = build(row, col + half, half)
            let bottomLeft = build(row + half, col, half)
            let bottomRight = build(row + half, col + half, half)

            return Node(
                true,
                false,
                topLeft,
                topRight,
                bottomLeft,
                bottomRight
            )
        }

        return build(0, 0, grid.count)
    }
}