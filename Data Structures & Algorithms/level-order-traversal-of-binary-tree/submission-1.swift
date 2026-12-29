class Solution {
    func levelOrder(_ root: TreeNode?) -> [[Int]] {
        guard let root else { return [] }

        var queue: [TreeNode] = [root]//[4,5,6,7]
        var result: [[Int]] = []//[1], [2,3], [4,5,6,7]

        while !queue.isEmpty {
            let levelSize = queue.count//2
            var currentLevel: [Int] = []//[2,3]

            for _ in 0..<levelSize {
                let node = queue.removeFirst()//3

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