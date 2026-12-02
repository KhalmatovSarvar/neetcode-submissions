/**
 * Definition for singly-linked list.
 * class ListNode {
 *     var val: Int
 *     var next: ListNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */

class Solution {
    func reverseList(_ head: ListNode?) -> ListNode? {
        var current = head
        var arr = [Int]()

        while current != nil {
            arr.append(current!.val)
            current = current?.next
        }

        guard let last = arr.popLast() else { return nil }

        let result = ListNode(last)
        var node = result


        while !arr.isEmpty {
            var newNode = ListNode(arr.removeLast())
            node.next = newNode
            node = newNode
        }

        return result
    }
}
