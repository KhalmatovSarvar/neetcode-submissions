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
    func goodNodes(_ root: TreeNode?) -> Int {
        guard let root else { return 0 }

        return dfs(root, root.val)
    }

    func dfs(_ node: TreeNode?, _ maxAncestor: Int) -> Int {
        guard let node else { return 0 }

        var currentMax = maxAncestor
        var count = 0

        if node.val >= maxAncestor {
            currentMax = node.val
            count += 1
        }

        let left = dfs(node.left, currentMax)
        let right = dfs(node.right, currentMax)

        return count + left + right
    }
}
