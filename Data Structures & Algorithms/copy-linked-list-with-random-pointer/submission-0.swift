/*
// Definition for a Node.
class Node {
    var val: Int
    var next: Node?
    var random: Node?
    init(_ val: Int) {
        self.val = val
        self.next = nil
        self.random = nil
    }
}
*/

class Solution {
    func copyRandomList(_ head: Node?) -> Node? {
       
       var current = head
       var dict = [ObjectIdentifier:Node]()


        while let node = current {
            let copy = Node(node.val)
            dict[ObjectIdentifier(node)] = copy

            current = node.next
         }

       current = head

        while let node = current {
            let copy = dict[ObjectIdentifier(node)]!


            if let next = node.next {
                copy.next = dict[ObjectIdentifier(next)]
            }

            if let random = node.random {
                copy.random = dict[ObjectIdentifier(random)]
            }

            current = node.next
        }

        return head == nil ? nil : dict[ObjectIdentifier(head!)]
    }
}
