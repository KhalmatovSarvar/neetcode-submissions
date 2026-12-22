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
    func diameterOfBinaryTree(_ root: TreeNode?) -> Int {
        var diameter = 0

        func depth(_ node: TreeNode?) -> Int {
            guard let node else { return 0 }

            let left = depth(node.left)//2
            let right = depth(node.right)//3

            diameter = max(diameter, left + right)

            return max(left, right) + 1
        }

        depth(root)

        return diameter
    }
}
