
class Solution {
    func reverseKGroup(_ head: ListNode?, _ k: Int) -> ListNode? {
        guard let head = head, k > 1 else { return head }

        let dummy = ListNode(0)
        dummy.next = head

        var groupPrev = dummy

        while true {
            // 1. Find the kth node
            var kth: ListNode? = groupPrev

            for _ in 0..<k {
                kth = kth?.next
            }

            // Not enough nodes to reverse
            guard let kth = kth else { break }

            // 2. Save the node after this group
            let groupNext = kth.next

            // 3. Reverse the current group
            var prev = groupNext
            var current = groupPrev.next

            while current !== groupNext {
                let next = current?.next
                current?.next = prev
                prev = current
                current = next
            }

            // 4. Connect the reversed group
            let oldGroupHead = groupPrev.next
            groupPrev.next = kth
            groupPrev = oldGroupHead!
        }

        return dummy.next
    }
}
