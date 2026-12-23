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
    func isBalanced(_ root: TreeNode?) -> Bool {
        guard let root else { return true }

        let left = depth(root.left)
        let right = depth(root.right)

        let condition = abs(left-right) <= 1
        return isBalanced(root.left) && isBalanced(root.right) && condition
    }

    func depth(_ node: TreeNode?) -> Int {
        guard let node else { return 0 }

        let left = depth(node.left)
        let right = depth(node.right)

        return 1 + max(left,right)
    }
}
