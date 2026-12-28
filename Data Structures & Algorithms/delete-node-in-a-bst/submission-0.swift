class Solution {
    func deleteNode(_ root: TreeNode?, _ key: Int) -> TreeNode? {
        guard let root else { return nil }

        if key < root.val {
            root.left = deleteNode(root.left, key)
        } else if key > root.val {
            root.right = deleteNode(root.right, key)
        } else {
            // Case 1: No left child
            if root.left == nil {
                return root.right
            }

            // Case 2: No right child
            if root.right == nil {
                return root.left
            }

            // Case 3: Two children
            var successor = root.right!

            while successor.left != nil {
                successor = successor.left!
            }

            root.val = successor.val
            root.right = deleteNode(root.right, successor.val)
        }

        return root
    }
}