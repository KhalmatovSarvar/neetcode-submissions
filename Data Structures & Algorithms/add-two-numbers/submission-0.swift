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
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        var dummy = ListNode(-1)
        var tail = dummy
        // -1 -> nil
        var current1 = l1
        var current2 = l2

        var carry = 0


        while current1 != nil || current2 != nil || carry != 0 {
            let val1 = current1?.val ?? 0
            let val2 = current2?.val ?? 0

            var sum = val1 + val2 + carry

            carry = sum / 10 // 1
            sum = sum % 10 // 17 -> 7

            let newNode = ListNode(sum) // 7 -> nil

            tail.next = newNode // -1 -> 7 -> nil
            tail = newNode

            current1 = current1?.next
            current2 = current2?.next
        }

        return dummy.next
    }
}
