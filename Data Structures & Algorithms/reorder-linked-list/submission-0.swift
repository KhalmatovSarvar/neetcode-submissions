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
    func reorderList(_ head: ListNode?) {
        var slow = head
        var fast = head

        while fast != nil && fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
        }

        var second = slow?.next
        slow?.next = nil

        var prev: ListNode? = nil
        var current = second

        while current != nil {
            let next = current?.next
            current?.next = prev
            prev = current
            current = next
        }

        var first = head
        var secondHalf = prev

        while secondHalf != nil {
            let temp1 = first?.next
            let temp2 = secondHalf?.next

            first?.next = secondHalf
            secondHalf?.next = temp1

            first = temp1
            secondHalf = temp2
        }

    }
}
