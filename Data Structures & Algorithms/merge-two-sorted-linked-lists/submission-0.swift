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
    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {

        var current1 = list1
        var current2 = list2

        let temp = ListNode(-1)
        var tail: ListNode? = temp
// -1 -> 1 -> 1 -> 2
        while current1 != nil && current2 != nil {
            if current1!.val < current2!.val {
                tail?.next = current1
                current1 = current1?.next
            } else {
                tail?.next = current2
                current2 = current2?.next
            }

            tail = tail?.next
        }

        if current1 != nil {
           tail?.next = current1
        }

        if current2 != nil {
          tail?.next = current2
        }

        return temp.next
    }
}
