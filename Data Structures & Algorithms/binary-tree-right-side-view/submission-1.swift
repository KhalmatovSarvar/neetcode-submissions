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

        var queue: [TreeNode] = [root]//[4,5]
        var result = [Int]()//[1,3,5]

        while !queue.isEmpty {
            let levelSize = queue.count // 2

            for i in 0 ..< levelSize {
                let node = queue.removeFirst()//3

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
