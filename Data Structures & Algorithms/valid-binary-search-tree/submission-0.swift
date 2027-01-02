/**
 * Definition for a binary tree node.
 * public class TreeNode {
 *     public var val: Int
 *     public var left: TreeNode?
 *     public var right: TreeNode?
 *     public init() { self.val = 0; self.left = nil; self.right = nil; }
 *     public init(_ val: Int) { self.val = val; self.left = nil; self.right = nil; }
 *     public init(_ val: Int, _ left: TreeNode?, _ right: TreeNode?) {
 *         self.val = val
 *         self.left = left
 *         self.right = right
 *     }
 * }
 */
class Solution {
    func isValidBST(_ root: TreeNode?) -> Bool {
        guard let root else { return true }

        return dfs(root, nil, nil)
    }

    func dfs(_ node: TreeNode?, _ minValue: Int?, _ maxValue: Int?) -> Bool {
        guard let node else { return true }

        if let minValue = minValue {
            guard node.val > minValue else { return false }
        }

        if let maxValue = maxValue {
            guard node.val < maxValue else { return false }
        }   


        let left = dfs(node.left, minValue, node.val)
        let right = dfs(node.right, node.val, maxValue)

        return left && right
    }
}