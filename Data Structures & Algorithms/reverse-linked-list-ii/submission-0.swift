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
    func reverseBetween(_ head: ListNode?, _ left: Int, _ right: Int) -> ListNode? {

        var dummy = ListNode(-1) // -1 -> nil
        dummy.next = head // dummy = -1 - > [1,2,3,4,5]
        // left = 2, right = 4
         var prev: ListNode? = dummy

        for _ in 1 ..< left {
            prev = prev?.next 
        }

        var current = prev?.next // 2

        for _ in 0 ..< (right - left) {
            var next = current?.next // 3

            current?.next = next?.next //2->4
            next?.next = prev?.next //3->2
            prev?.next = next
        }

        return dummy.next
    }
}
