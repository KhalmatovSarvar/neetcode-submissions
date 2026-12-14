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
    func mergeKLists(_ lists: [ListNode?]) -> ListNode? {
        guard !lists.isEmpty else { return nil }

        return merge(lists, 0, lists.count - 1)
    }

    private func merge(_ lists: [ListNode?], _ left: Int, _ right: Int) ->  ListNode? {
        if left == right {
            return lists[left]
        }

        let mid = (left + right) / 2

        let first = merge(lists, left, mid)
        let second = merge(lists, mid + 1, right)

        return mergeTwoLists(first, second)
    }

    private func mergeTwoLists(_ node1: ListNode?, _ node2: ListNode?) -> ListNode? {
        let dummy = ListNode(-1)
        var tail = dummy

        var current1 = node1
        var current2 = node2

        while current1 != nil && current2 != nil {
         if current1!.val < current2!.val {
              tail.next = current1
              current1 = current1!.next
            } else {
             tail.next = current2
             current2 = current2!.next
         }

            tail = tail.next!
        }

        tail.next = current1 ?? current2

        return dummy.next
    }













}
