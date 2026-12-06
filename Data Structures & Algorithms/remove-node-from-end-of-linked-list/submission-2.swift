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
    func removeNthFromEnd(_ head: ListNode?, _ n: Int) -> ListNode? {
        var length = 0
        var current = head

        while current != nil {
            length += 1
            current = current?.next
        }

        if length == n {
            return head?.next
        }

        var result = head
        var count = 0

        while count < length - n - 1 {
            result = result?.next
            count += 1
        }
        
        result?.next = result?.next?.next

        return head
    }
}
