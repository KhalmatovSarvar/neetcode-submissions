/**
 * Definition for a binary tree node.
 * class TreeNode {
 *     var val: Int
 *     var left: TreeNode?
 *     var right: TreeNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */

class Solution {
    func rightSideView(_ root: TreeNode?) -> [Int] {
        guard let root else { return [] }

        var queue: [TreeNode] = [root]
        var result = [Int]()

        while !queue.isEmpty {
            let levelSize = queue.count

            for i in 0 ..< levelSize {
                let node = queue.removeFirst()

                if i == levelSize - 1 {
                    result.append(node.val)
                }

                if let left = node.left {
                    queue.append(left)
                }

                if let right = node.right {
                    queue.append(right)
                }
            }

        }
        return result
    }
}
