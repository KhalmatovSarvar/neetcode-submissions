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
    func isSubtree(_ root: TreeNode?, _ subRoot: TreeNode?) -> Bool {
        guard let root else { return false }
        guard let subRoot else { return true }

        if isSameNode(root, subRoot) { return true }

        let isLeftSideSame = isSubtree(root.left, subRoot)
        let isRightSideSame = isSubtree(root.right, subRoot)

        return isLeftSideSame || isRightSideSame
    }

    private func isSameNode(_ r1: TreeNode?, _ r2: TreeNode?) -> Bool {
        if r1 == nil && r2 == nil  { return true }

        guard let r1, let r2 else { return false }

        let condition = r1.val == r2.val
        let isLeftSideSame = isSameNode(r1.left, r2.left)
        let isRightSideSame = isSameNode(r1.right, r2.right)

        return condition && isLeftSideSame && isRightSideSame
    }
}
