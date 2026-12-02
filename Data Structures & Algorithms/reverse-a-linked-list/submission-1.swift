/**
 * Definition for singly-linked list.
 * public class ListNode {
 *     public var val: Int
 *     public var next: ListNode?
 *     public init() { self.val = 0; self.next = nil; }
 *     public init(_ val: Int) { self.val = val; self.next = nil; }
 *     public init(_ val: Int, _ next: ListNode?) { self.val = val; self.next = next; }
 * }
 */
class Solution {
    func reverseList(_ head: ListNode?) -> ListNode? {
        var prev: ListNode?
        var current = head
        var next: ListNode?
    // prev:    nil
    //current:  1
    // next:    2
// [1,2,3,4,5,nil]
// next = 2 , 5 -> 4 -> 3 ->  2 -> 1 -> nil
        while current != nil {
            next = current?.next //3
            current?.next = prev

            prev = current // prev=2
            current = next // current =3
        }

        return prev
    }
}