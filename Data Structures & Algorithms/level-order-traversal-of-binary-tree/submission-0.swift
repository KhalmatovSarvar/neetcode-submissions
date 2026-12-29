class Solution {
    func levelOrder(_ root: TreeNode?) -> [[Int]] {
        guard let root else { return [] }

        var queue: [TreeNode] = [root]
        var result: [[Int]] = []

        while !queue.isEmpty {
            let levelSize = queue.count
            var currentLevel: [Int] = []

            for _ in 0..<levelSize {
                let node = queue.removeFirst()

                currentLevel.append(node.val)

                if let left = node.left {
                    queue.append(left)
                }

                if let right = node.right {
                    queue.append(right)
                }
            }

            result.append(currentLevel)
        }

        return result
    }
}