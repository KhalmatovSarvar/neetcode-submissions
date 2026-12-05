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
            let next = current?.next//10 -> nil
            current?.next = prev // 8 -> nil // 10 -> 8
            prev = current // prev = 8 // 10
            current = next // 10 // nil
        }

        var first = head // 2 -> 4 -> 6 -> 8 
        var secondHalf = prev // 10 -> 8

        while secondHalf != nil {
            let temp1 = first?.next // 6
            let temp2 = secondHalf?.next // nil

            first?.next = secondHalf // 2-> 10 -> 4
            secondHalf?.next = temp1

            first = temp1 // 4
            secondHalf = temp2 // 8
        }

    }
}
